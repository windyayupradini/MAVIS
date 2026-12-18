import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:mavis/classifier.dart';
import 'package:mavis/conditions.dart';

void main() {
  test('softmax menghasilkan delapan probabilitas yang berjumlah satu', () {
    final p = softmax([0, 1, 2, 3, 4, 5, 6, 7]);
    expect(p.length, 8);
    expect(p.reduce((a, b) => a + b), closeTo(1, 1e-10));
    expect(p.last, p.reduce((a, b) => a > b ? a : b));
    expect(conditions[5].name, 'Healthy');
  });
  test('preprocessing RGB NCHW dan normalisasi ImageNet', () {
    final im = img.Image(width: 3, height: 5, numChannels: 3);
    for (final pixel in im) {
      pixel.setRgb(255, 0, 128);
    }
    final values = preprocess(Uint8List.fromList(img.encodePng(im)));
    const plane = 224 * 224;
    expect(values.length, 3 * plane);
    expect(values[0], closeTo((1 - .485) / .229, 1e-6));
    expect(values[plane], closeTo((0 - .456) / .224, 1e-6));
    expect(values[2 * plane], closeTo((128 / 255 - .406) / .225, 1e-6));
  });
  test('menolak data bukan citra', () {
    expect(
      () => preprocess(Uint8List.fromList([1, 2, 3])),
      throwsA(isA<FormatException>()),
    );
  });
}
