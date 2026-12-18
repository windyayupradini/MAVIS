import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'conditions.dart';
import 'classifier.dart';

class Store {
  Store._();
  static final instance = Store._();
  late Database db;
  late Directory directory;
  Future<void> init() async {
    directory = await getApplicationDocumentsDirectory();
    db = await openDatabase(
      p.join(await getDatabasesPath(), 'mavis.db'),
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE pengguna (id_pengguna INTEGER PRIMARY KEY, nama TEXT NOT NULL, foto_profil TEXT, tanggal_dibuat TEXT NOT NULL)',
        );
        await db.execute(
          'CREATE TABLE kondisi_daun (id_kondisi INTEGER PRIMARY KEY, nama_kelas TEXT NOT NULL, deskripsi TEXT NOT NULL, penyebab TEXT NOT NULL, gejala TEXT NOT NULL, pencegahan TEXT NOT NULL, penanganan TEXT NOT NULL)',
        );
        await db.execute(
          'CREATE TABLE riwayat_identifikasi (id_riwayat INTEGER PRIMARY KEY AUTOINCREMENT, id_pengguna INTEGER NOT NULL REFERENCES pengguna(id_pengguna), id_kondisi INTEGER NOT NULL REFERENCES kondisi_daun(id_kondisi), path_citra TEXT NOT NULL, confidence_score REAL NOT NULL, waktu_identifikasi TEXT NOT NULL, inferensi_ms INTEGER NOT NULL)',
        );
        for (int i = 0; i < conditions.length; i++) {
          final c = conditions[i];
          await db.insert('kondisi_daun', {
            'id_kondisi': i,
            'nama_kelas': c.name,
            'deskripsi': c.description,
            'penyebab': c.cause,
            'gejala': c.symptoms,
            'pencegahan': c.prevention,
            'penanganan': c.treatment,
          });
        }
      },
    );
  }

  Future<Map<String, Object?>?> profile() async {
    final rows = await db.query(
      'pengguna',
      where: 'id_pengguna = ?',
      whereArgs: [1],
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<String> _copy(String source, String prefix) async {
    final folder = Directory(p.join(directory.path, 'mavis_images'));
    await folder.create(recursive: true);
    final path = p.join(
      folder.path,
      '${prefix}_${DateTime.now().microsecondsSinceEpoch}${p.extension(source)}',
    );
    return (await File(source).copy(path)).path;
  }

  Future<void> saveProfile(String name, String? photo) async {
    final saved = photo == null ? null : await _copy(photo, 'profil');
    try {
      await db.insert('pengguna', {
        'id_pengguna': 1,
        'nama': name,
        'foto_profil': saved,
        'tanggal_dibuat': DateTime.now().toIso8601String(),
      });
    } catch (_) {
      if (saved != null) await File(saved).delete();
      rethrow;
    }
  }

  Future<void> saveResult(String path, Prediction pred, DateTime time) async {
    final saved = await _copy(path, 'daun');
    try {
      await db.insert('riwayat_identifikasi', {
        'id_pengguna': 1,
        'id_kondisi': pred.index,
        'path_citra': saved,
        'confidence_score': pred.confidence,
        'waktu_identifikasi': time.toIso8601String(),
        'inferensi_ms': pred.ms,
      });
    } catch (_) {
      await File(saved).delete();
      rethrow;
    }
  }

  Future<List<Map<String, Object?>>> history() => db.query(
    'riwayat_identifikasi',
    where: 'id_pengguna = ?',
    whereArgs: [1],
    orderBy: 'waktu_identifikasi DESC, id_riwayat DESC',
  );
  Future<void> remove(Map<String, Object?> row) async {
    await db.delete(
      'riwayat_identifikasi',
      where: 'id_riwayat = ? AND id_pengguna = ?',
      whereArgs: [row['id_riwayat'], 1],
    );
    final file = File(row['path_citra'] as String);
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {
      /* DB remains authoritative. */
    }
  }
}
