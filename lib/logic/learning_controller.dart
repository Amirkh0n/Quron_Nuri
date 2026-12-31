import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/progress_store.dart';
import '../models/ayah.dart';
import '../models/surah.dart';
import 'daily_portion.dart';
import 'review_schedule.dart';
import 'streak.dart';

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

  List<Ayah> get allAyahs => _ayahs;
  bool isMemorized(Ayah a) =>
      _data.knownSurahs.containsKey(a.surahId) ||
      _data.ayahs.containsKey(a.id);

  int get streakDays => streak(_data.days, today);
  bool get doneToday => _data.days.contains(today);

  int get repeatCount => _data.prefs['repeat'] ?? 3;
  bool get showTranslation => (_data.prefs['translation'] ?? 1) == 1;
  bool get showArabic => (_data.prefs['arabic'] ?? 1) == 1;
  int get fontPercent => _data.prefs['font'] ?? 100;

  /// Eslatma vaqti (yarim tundan beri daqiqa), o'chiq bo'lsa -1.
  int get reminderMinutes => _data.prefs['reminder'] ?? -1;

  bool get onlineOnly => _data.prefs['online_only'] == 1;
  bool get wifiOnly => _data.prefs['wifi_only'] == 1;

  Future<void> setPref(String key, int value) async {
    _data.prefs[key] = value;
    notifyListeners();
    await store.savePref(key, value);
  }

  int _todayCount(String key) =>
      _data.prefs['count_day'] == today ? _data.prefs[key] ?? 0 : 0;

  Future<void> _countReview(ReviewItem item) async {
    final all = _todayCount('reviews_done') + 1;
    final surahs = _todayCount('surahs_done') + (item.wholeSurah ? 1 : 0);
    await setPref('count_day', today);
    await setPref('reviews_done', all);
    await setPref('surahs_done', surahs);
  }

  Future<void> _markDayIfDone() async {
    if (reviews.isEmpty && (learnedToday || newPortion.isEmpty)) {
      await store.saveDay(today);
      _data.days.add(today);
    }
  }

  /// Keyingi [days] kunda kerak bo'ladigan oyatlar (audioni oldindan yuklash).
  List<Ayah> upcoming({int days = 3}) {
    var queue = _ayahs.where((a) => !isMemorized(a));
    final result = <Ayah>[for (final r in reviews) ...r.ayahs];
    for (var i = 0; i < days; i++) {
      final portion = dailyPortion(queue, wordCount: (a) => a.wordCount);
      result.addAll(portion);
      queue = queue.skip(portion.length).toList();
    }
    return result;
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
      limit: max(0, maxSurahReviewsPerDay - _todayCount('surahs_done')),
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
      limit: max(0, maxReviewsPerDay - _todayCount('reviews_done')),
    );
  }

  Future<void> finishLesson(List<Ayah> lesson) async {
    final learned = {
      for (final a in lesson)
        a.id: AyahProgress(Schedule.learned(today), today),
    };
    await store.saveAyahs(learned);
    _data.ayahs.addAll(learned);
    await _markDayIfDone();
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
    await _countReview(item);
    await _markDayIfDone();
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
      ayahs: _data.ayahs,
      knownSurahs: known,
      onboarded: true,
      days: _data.days,
      prefs: _data.prefs,
    );
    notifyListeners();
  }
}
