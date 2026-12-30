import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/data/progress_store.dart';
import 'package:quron_nuri/logic/hide_words.dart';
import 'package:quron_nuri/logic/learning_controller.dart';
import 'package:quron_nuri/logic/review_schedule.dart';
import 'package:quron_nuri/logic/streak.dart';
import 'package:quron_nuri/models/ayah.dart';
import 'package:quron_nuri/models/surah.dart';

class MemoryStore implements ProgressStore {
  final data = ProgressData();

  @override
  Future<ProgressData> load() async => ProgressData(
        ayahs: {...data.ayahs},
        knownSurahs: {...data.knownSurahs},
        onboarded: data.onboarded,
        days: {...data.days},
        prefs: {...data.prefs},
      );

  @override
  Future<void> saveDay(int day) async => data.days.add(day);

  @override
  Future<void> savePref(String key, int value) async => data.prefs[key] = value;

  @override
  Future<void> saveAyahs(Map<int, AyahProgress> ayahs) async =>
      data.ayahs.addAll(ayahs);

  @override
  Future<void> saveKnownSurahs(Map<int, Schedule> surahs) async {
    data.knownSurahs
      ..clear()
      ..addAll(surahs);
  }
}

// Ikkita sura, har birida 7 tadan qisqa sinov oyati.
final surahs = [
  for (var s = 1; s <= 2; s++)
    Surah(id: s, nameArabic: '', nameLatin: 'S$s', ayahCount: 7),
];
final ayahs = [
  for (var s = 1; s <= 2; s++)
    for (var n = 1; n <= 7; n++)
      Ayah(
          id: s * 100 + n,
          surahId: s,
          number: n,
          rawArabic: 'ا ب ت ث ج ح',
          translit: 'a b',
          uzbek: '',
          audioUrl: ''),
];

void main() {
  test('baholash bosqichni va sanani o\'zgartiradi', () {
    const s = Schedule(2, 100);
    expect([s.rate(Rating.easy, 100).stage, s.rate(Rating.easy, 100).due],
        [3, 114]);
    expect(s.rate(Rating.hard, 100).due, 107);
    expect([s.rate(Rating.forgot, 100).stage, s.rate(Rating.forgot, 100).due],
        [0, 101]);
    expect(const Schedule(6, 0).rate(Rating.easy, 0).stage, 6);
  });

  test("so'zlar bosqichma-bosqich yashiriladi", () {
    expect(hideWords('bir ikki uch', HideLevel.some), 'bir ••• uch');
    expect(hideWords('bir ikki', HideLevel.firstLetters), 'b… i…');
    expect(hideWords('bir ikki', HideLevel.all), '••• •••');
  });

  test('ketma-ket kunlar: oyiga 2 ta dam olish', () {
    final today = epochDay(DateTime(2027, 3, 20));
    expect(streak({}, today), 0);
    expect(streak({today - 1, today - 2}, today), 2);
    expect(streak({today, today - 3}, today), 2);
    expect(streak({today, today - 4}, today), 1);
  });

  test('dars, takrorlash va biladigan sura', () async {
    var date = DateTime(2027, 1, 1, 23);
    final controller = LearningController(
      store: MemoryStore(),
      loadSurahs: () async => surahs,
      loadAyahs: () async => ayahs,
      now: () => date,
    );
    await controller.load();
    await controller.setKnownSurahs({1});

    // Biladigan sura yangi dars bo'lib berilmaydi, lekin tekshiriladi.
    expect(controller.newPortion.map((a) => a.id), [201, 202, 203, 204, 205]);
    expect(controller.reviews.single.wholeSurah, isTrue);
    await controller.rate(controller.reviews.single, Rating.easy);
    expect(controller.reviews, isEmpty);

    await controller.finishLesson(controller.newPortion);
    expect(controller.newPortion, isEmpty);
    expect(controller.reviews, isEmpty);
    expect(controller.doneToday, isTrue);
    expect(controller.streakDays, 1);

    date = DateTime(2027, 1, 2, 1);
    expect(controller.reviews, hasLength(5));
    expect(controller.newPortion.map((a) => a.id), [206, 207]);
  });
}
