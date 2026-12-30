import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../logic/review_schedule.dart';

class AyahProgress {
  final Schedule schedule;
  final int learnedOn;
  const AyahProgress(this.schedule, this.learnedOn);
}

class ProgressData {
  final Map<int, AyahProgress> ayahs;
  final Map<int, Schedule> knownSurahs;
  final bool onboarded;

  /// Vazifasi to'liq bajarilgan kunlar.
  final Set<int> days;

  /// Sozlamalar va kunlik hisoblagichlar.
  final Map<String, int> prefs;

  ProgressData({
    Map<int, AyahProgress>? ayahs,
    Map<int, Schedule>? knownSurahs,
    this.onboarded = false,
    Set<int>? days,
    Map<String, int>? prefs,
  })  : ayahs = ayahs ?? {},
        knownSurahs = knownSurahs ?? {},
        days = days ?? {},
        prefs = prefs ?? {};
}

/// Foydalanuvchi natijalari. Matn bazasidan alohida: yangilanishda o'chmaydi.
abstract class ProgressStore {
  Future<ProgressData> load();
  Future<void> saveAyahs(Map<int, AyahProgress> ayahs);

  /// Biladigan suralar ro'yxatini to'liq almashtiradi va tanishuvni yopadi.
  Future<void> saveKnownSurahs(Map<int, Schedule> surahs);

  Future<void> saveDay(int day);
  Future<void> savePref(String key, int value);
}

class SqfliteProgressStore implements ProgressStore {
  Database? _database;

  Future<Database> get _db async => _database ??= await openDatabase(
        join(await getDatabasesPath(), 'progress.db'),
        version: 2,
        onUpgrade: (db, _, __) => _createVersion2(db),
        onCreate: (db, _) async {
          await db.execute('CREATE TABLE ayahs (id INTEGER PRIMARY KEY, '
              'stage INTEGER NOT NULL, due INTEGER NOT NULL, '
              'learned_on INTEGER NOT NULL)');
          await db.execute('CREATE TABLE known_surahs (id INTEGER PRIMARY KEY, '
              'stage INTEGER NOT NULL, due INTEGER NOT NULL)');
          await db.execute('CREATE TABLE settings (key TEXT PRIMARY KEY)');
          await _createVersion2(db);
        },
      );

  static Future<void> _createVersion2(Database db) async {
    await db.execute('CREATE TABLE days (day INTEGER PRIMARY KEY)');
    await db.execute(
        'CREATE TABLE prefs (key TEXT PRIMARY KEY, value INTEGER NOT NULL)');
  }

  @override
  Future<void> saveDay(int day) async => (await _db).insert(
      'days', {'day': day},
      conflictAlgorithm: ConflictAlgorithm.ignore);

  @override
  Future<void> savePref(String key, int value) async => (await _db).insert(
      'prefs', {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace);

  @override
  Future<ProgressData> load() async {
    final db = await _db;
    Schedule schedule(Map<String, Object?> r) =>
        Schedule(r['stage'] as int, r['due'] as int);
    return ProgressData(
      ayahs: {
        for (final r in await db.query('ayahs'))
          r['id'] as int: AyahProgress(schedule(r), r['learned_on'] as int),
      },
      knownSurahs: {
        for (final r in await db.query('known_surahs'))
          r['id'] as int: schedule(r),
      },
      onboarded: (await db.query('settings', where: "key = 'onboarded'"))
          .isNotEmpty,
      days: {for (final r in await db.query('days')) r['day'] as int},
      prefs: {
        for (final r in await db.query('prefs'))
          r['key'] as String: r['value'] as int,
      },
    );
  }

  @override
  Future<void> saveAyahs(Map<int, AyahProgress> ayahs) async {
    final batch = (await _db).batch();
    ayahs.forEach((id, p) {
      batch.insert(
        'ayahs',
        {
          'id': id,
          'stage': p.schedule.stage,
          'due': p.schedule.due,
          'learned_on': p.learnedOn,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
    await batch.commit(noResult: true);
  }

  @override
  Future<void> saveKnownSurahs(Map<int, Schedule> surahs) async {
    await (await _db).transaction((txn) async {
      await txn.delete('known_surahs');
      for (final e in surahs.entries) {
        await txn.insert('known_surahs',
            {'id': e.key, 'stage': e.value.stage, 'due': e.value.due});
      }
      await txn.insert('settings', {'key': 'onboarded'},
          conflictAlgorithm: ConflictAlgorithm.ignore);
    });
  }
}
