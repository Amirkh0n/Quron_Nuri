import 'package:quron_nuri/database/db_helper.dart';

class QuranRepository {

  Future<List<Map<String, dynamic>>> getSurahs() async {
    final db = await DatabaseHelper.database;

    final result = await db.query(
      'surahs',
      orderBy: 'id ASC',
    );

    return result;
  }

  Future<List<Map<String, dynamic>>> getAyahsBySurah(int surahId) async {
    final db = await DatabaseHelper.database;

    return await db.query(
      'ayahs',
      where: 'surah_id = ?',
      whereArgs: [surahId],
      orderBy: 'number_in_surah ASC',
    );
  }

}

// import "package:quron_nuri/database/db_helper.dart";
//
// Future<List<Map<String, dynamic>>> getSurahs() async {
//   final db = await DatabaseHelper.database;
//
//   return await db.query(
//     "surahs",
//     orderBy: "id ASC",
//   );
// }
//
// Future<List<Map<String, dynamic>>> getAyahsBySurah(int surahId) async {
//   final db = await DatabaseHelper.database;
//
//   return await db.query(
//     "ayahs",
//     where: "surah_id = ?",
//     whereArgs: [surahId],
//     orderBy: "number_in_surah ASC",
//   );
// }