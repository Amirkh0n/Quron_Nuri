import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Qur'on matni bazasi (faqat o'qiladi).
class DatabaseHelper {
  /// assets/database/db.sqlite3 o'zgarsa, shu raqamni oshiring:
  /// o'rnatilgan ilovalar yangi bazani ko'chirib oladi.
  static const contentVersion = 1;

  static Future<Database>? _db;

  static Future<Database> get database => _db ??= _open();

  static Future<Database> _open() async {
    try {
      final dir = await getDatabasesPath();
      final path = join(dir, 'content_v$contentVersion.sqlite3');

      if (!await databaseExists(path)) {
        // Yangi o'rnatilgan ilovada bu papka hali bo'lmasligi mumkin.
        await Directory(dir).create(recursive: true);

        final data = await rootBundle.load('assets/database/db.sqlite3');
        final bytes =
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

        // Chala ko'chirilgan fayl qolib ketmasligi uchun avval vaqtinchalik fayl.
        final tmp = File('$path.tmp');
        await tmp.writeAsBytes(bytes, flush: true);
        await tmp.rename(path);
      }

      await _deleteOldCopies(dir);
      return await openDatabase(path, readOnly: true);
    } catch (_) {
      _db = null; // keyingi chaqiruvda qayta urinish uchun
      rethrow;
    }
  }

  static Future<void> _deleteOldCopies(String dir) async {
    final oldNames = [
      'db.sqlite3',
      for (var v = 1; v < contentVersion; v++) 'content_v$v.sqlite3',
    ];
    for (final name in oldNames) {
      final path = join(dir, name);
      if (await databaseExists(path)) await deleteDatabase(path);
    }
  }
}
