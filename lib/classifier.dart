import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:onnxruntime/onnxruntime.dart';

const imageSize = 224;
const mean = [0.485, 0.456, 0.406];
const std = [0.229, 0.224, 0.225];

// Bilinear antialias: separable triangle filter, matching the evaluation
// resize convention of PIL/torchvision as closely as possible.
List<List<(int, double)>> _weights(int source, int target) {
  final scale = source / target;
  final support = math.max(1.0, scale);
  return List.generate(target, (i) {
    final center = (i + 0.5) * scale;
    final start = math.max(0, (center - support + 0.5).floor());
    final end = math.min(source, (center + support + 0.5).floor());
    final values = <(int, double)>[];
    double sum = 0;
    for (int j = start; j < end; j++) {
      final w = math.max(0.0, 1 - ((j + 0.5 - center) / support).abs());
      values.add((j, w));
      sum += w;
    }
    return values.map((v) => (v.$1, v.$2 / sum)).toList();
  });
}

Float32List preprocess(Uint8List bytes) {
  final img.Image? decoded;

  try {
    decoded = img.decodeImage(bytes);
  } on RangeError {
    throw const FormatException('File bukan citra yang didukung.');
  }

  if (decoded == null) {
    throw const FormatException('File bukan citra yang didukung.');
  }
  final source = img
      .bakeOrientation(decoded)
      .convert(numChannels: 3, format: img.Format.uint8);
  const n = imageSize;
  final wx = _weights(source.width, n), wy = _weights(source.height, n);
  final tmp = Uint8List(source.height * n * 3);
  for (int y = 0; y < source.height; y++) {
    for (int x = 0; x < n; x++) {
      double r = 0, g = 0, b = 0;
      for (final (sx, w) in wx[x]) {
        final p = source.getPixel(sx, y);
        r += p.r * w;
        g += p.g * w;
        b += p.b * w;
      }
      final j = (y * n + x) * 3;
      tmp[j] = r.round().clamp(0, 255).toInt();
      tmp[j + 1] = g.round().clamp(0, 255).toInt();
      tmp[j + 2] = b.round().clamp(0, 255).toInt();
    }
  }
  final input = Float32List(3 * n * n);
  for (int y = 0; y < n; y++) {
    for (int x = 0; x < n; x++) {
      for (int c = 0; c < 3; c++) {
        double v = 0;
        for (final (sy, w) in wy[y]) {
          v += tmp[(sy * n + x) * 3 + c] * w;
        }
        input[c * n * n + y * n + x] =
            (v.round().clamp(0, 255) / 255.0 - mean[c]) / std[c];
      }
    }
  }
  return input;
}

const double calibrationTemperature = 1.7847428842;

List<double> softmax(
  List<double> logits, {
  double temperature = calibrationTemperature,
}) {
  if (logits.length != 8 || logits.any((x) => !x.isFinite)) {
    throw const FormatException('Keluaran model tidak valid.');
  }

  if (!temperature.isFinite || temperature <= 0) {
    throw const FormatException('Temperature tidak valid.');
  }

  final maxValue = logits.reduce(math.max);

  final exp =
      logits.map((v) => math.exp((v - maxValue) / temperature)).toList();

  final total = exp.reduce((a, b) => a + b);

  return exp.map((v) => v / total).toList();
}

class Prediction {
  const Prediction(this.index, this.confidence, this.ms);
  final int index, ms;
  final double confidence;
}

class Classifier {
  Classifier._();
  static final instance = Classifier._();
  OrtSession? _session;
  bool _initialized = false;
  Future<OrtSession> _load() async {
    if (_session != null) return _session!;
    if (!_initialized) {
      OrtEnv.instance.init();
      _initialized = true;
    }
    final asset = await rootBundle.load('assets/models/mobilenetv4.onnx');
    final opts = OrtSessionOptions();
    try {
      _session = OrtSession.fromBuffer(
        asset.buffer.asUint8List(asset.offsetInBytes, asset.lengthInBytes),
        opts,
      );
      return _session!;
    } finally {
      opts.release();
    }
  }

  Future<Prediction> predict(Uint8List bytes) async {
    final data = await compute(preprocess, bytes);
    final session = await _load();
    final tensor = OrtValueTensor.createTensorWithDataList(data, [
      1,
      3,
      224,
      224,
    ]);
    final opts = OrtRunOptions();
    List<OrtValue?>? outputs;
    try {
      final timer = Stopwatch()..start();
      outputs = await session.runAsync(opts, {'image': tensor}, ['logits']);
      timer.stop();
      final result = outputs?.firstOrNull?.value;
      if (result is! List || result.length != 1 || result.first is! List) {
        throw const FormatException('Model harus menghasilkan tensor [1,8].');
      }
      final probabilities = softmax(
        (result.first as List).map((x) => (x as num).toDouble()).toList(),
      );
      int best = 0;
      for (int i = 1; i < probabilities.length; i++) {
        if (probabilities[i] > probabilities[best]) best = i;
      }
      return Prediction(best, probabilities[best], timer.elapsedMilliseconds);
    } finally {
      outputs?.forEach((v) => v?.release());
      tensor.release();
      opts.release();
    }
  }
}
