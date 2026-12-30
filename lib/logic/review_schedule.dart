/// Takrorlash oraliqlari (kun).
const reviewIntervals = [1, 3, 7, 14, 30, 60, 120];

/// Oldindan biladigan suralar shu bosqichdan (30 kun) boshlanadi.
const knownSurahStage = 4;

const maxReviewsPerDay = 30;
const maxSurahReviewsPerDay = 2;

enum Rating { easy, hard, forgot }

class Schedule {
  final int stage;

  /// Keyingi takrorlash kuni (1970-01-01 dan beri kunlar).
  final int due;

  const Schedule(this.stage, this.due);

  /// Yangi yodlangan oyat ertaga takrorlanadi.
  factory Schedule.learned(int today) => Schedule(0, today + reviewIntervals[0]);

  Schedule rate(Rating rating, int today) {
    final next = switch (rating) {
      Rating.easy =>
        stage + 1 < reviewIntervals.length ? stage + 1 : reviewIntervals.length - 1,
      Rating.hard => stage,
      Rating.forgot => 0,
    };
    return Schedule(next, today + reviewIntervals[next]);
  }
}

/// Mahalliy sananing kun raqami (yozgi vaqtga bog'liq emas).
int epochDay(DateTime date) =>
    DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

/// Vaqti kelganlar: avval qiyinlari (past bosqich), keyin eng kechikkanlari.
List<T> dueItems<T>(
  Iterable<T> items,
  Schedule Function(T) scheduleOf,
  int today, {
  required int limit,
}) {
  final due = items.where((i) => scheduleOf(i).due <= today).toList()
    ..sort((a, b) {
      final x = scheduleOf(a), y = scheduleOf(b);
      return x.stage != y.stage ? x.stage - y.stage : x.due - y.due;
    });
  return due.take(limit).toList();
}
