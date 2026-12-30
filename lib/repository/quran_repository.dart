import '../database/db_helper.dart';
import '../models/ayah.dart';
import '../models/surah.dart';

class QuranRepository {
  Future<List<Surah>> getSurahs() async {
    final db = await DatabaseHelper.database;
    final rows = await db.query('surahs', orderBy: 'id ASC');
    return rows.map(Surah.fromMap).toList();
  }

  Future<List<Ayah>> getAyahsBySurah(int surahId) async {
    final db = await DatabaseHelper.database;
    final rows = await db.query(
      'ayahs',
      where: 'surah_id = ?',
      whereArgs: [surahId],
      orderBy: 'number_in_surah ASC',
    );
    return rows.map(Ayah.fromMap).toList();
  }

  Future<List<Ayah>> getAllAyahs() async {
    final db = await DatabaseHelper.database;
    final rows = await db.query('ayahs', orderBy: 'surah_id, number_in_surah');
    return rows.map(Ayah.fromMap).toList();
  }
}
