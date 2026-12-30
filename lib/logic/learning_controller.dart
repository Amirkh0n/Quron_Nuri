import 'package:flutter/foundation.dart';

import '../data/progress_store.dart';
import '../models/ayah.dart';
import '../models/surah.dart';
import 'daily_portion.dart';
import 'review_schedule.dart';

/// Takrorlanadigan narsa: bitta oyat yoki butun (oldindan biladigan) sura.
class ReviewItem {
  final Surah surah;
  final List<Ayah> ayahs;
  final bool wholeSurah;
  final Schedule schedule;

  const ReviewItem(this.surah, this.ayahs, this.schedule,
      {required this.wholeSurah});
}

class LearningController extends ChangeNotifier {
  final ProgressStore store;
  final Future<List<Surah>> Function() loadSurahs;
  final Future<List<Ayah>> Function() loadAyahs;
  final DateTime Function() now;

  LearningController({
    required this.store,
    required this.loadSurahs,
    required this.loadAyahs,
    this.now = DateTime.now,
  });

  List<Surah> surahs = const [];
  List<Ayah> _ayahs = const [];
  ProgressData _data = ProgressData();

  bool get onboarded => _data.onboarded;
  Set<int> get knownSurahIds => _data.knownSurahs.keys.toSet();
  int get learnedCount => _data.ayahs.length;
  int get today => epochDay(now());

  Surah surah(int id) => surahs.firstWhere((s) => s.id == id);

  Future<void> load() async {
    surahs = await loadSurahs();
    _ayahs = await loadAyahs();
    _data = await store.load();
    notifyListeners();
  }

  bool get learnedToday => _data.ayahs.values.any((p) => p.learnedOn == today);

  /// Bugungi yangi oyatlar; bugun yodlangan bo'lsa bo'sh.
  List<Ayah> get newPortion {
    if (learnedToday) return const [];
    final queue = _ayahs.where((a) =>
        !_data.knownSurahs.containsKey(a.surahId) &&
        !_data.ayahs.containsKey(a.id));
    return dailyPortion(queue, wordCount: (a) => a.wordCount);
  }

  List<ReviewItem> get reviews {
    final surahItems = dueItems(
      _data.knownSurahs.entries,
      (e) => e.value,
      today,
      limit: maxSurahReviewsPerDay,
    ).map((e) => ReviewItem(
          surah(e.key),
          _ayahs.where((a) => a.surahId == e.key).toList(),
          e.value,
          wholeSurah: true,
        ));
    final ayahItems = _ayahs
        .where((a) =>
            _data.ayahs.containsKey(a.id) &&
            !_data.knownSurahs.containsKey(a.surahId))
        .map((a) => ReviewItem(
              surah(a.surahId),
              [a],
              _data.ayahs[a.id]!.schedule,
              wholeSurah: false,
            ));
    return dueItems(
      [...surahItems, ...ayahItems],
      (i) => i.schedule,
      today,
      limit: maxReviewsPerDay,
    );
  }

  Future<void> finishLesson(List<Ayah> lesson) async {
    final learned = {
      for (final a in lesson)
        a.id: AyahProgress(Schedule.learned(today), today),
    };
    await store.saveAyahs(learned);
    _data.ayahs.addAll(learned);
    notifyListeners();
  }

  Future<void> rate(ReviewItem item, Rating rating) async {
    final next = item.schedule.rate(rating, today);
    if (item.wholeSurah) {
      final known = {..._data.knownSurahs, item.surah.id: next};
      await store.saveKnownSurahs(known);
      _data.knownSurahs[item.surah.id] = next;
    } else {
      final id = item.ayahs.single.id;
      final progress = AyahProgress(next, _data.ayahs[id]!.learnedOn);
      await store.saveAyahs({id: progress});
      _data.ayahs[id] = progress;
    }
    notifyListeners();
  }

  /// Yangi belgilangan suralar kuniga bittadan tekshirishga beriladi.
  Future<void> setKnownSurahs(Set<int> ids) async {
    var delay = 0;
    final known = {
      for (final id in ids.toList()..sort())
        id: _data.knownSurahs[id] ?? Schedule(knownSurahStage, today + delay++),
    };
    await store.saveKnownSurahs(known);
    _data = ProgressData(
        ayahs: _data.ayahs, knownSurahs: known, onboarded: true);
    notifyListeners();
  }
}
