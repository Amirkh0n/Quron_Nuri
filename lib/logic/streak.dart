const freezesPerMonth = 2;

int _month(int epochDay) {
  final d = DateTime.fromMillisecondsSinceEpoch(
      epochDay * Duration.millisecondsPerDay,
      isUtc: true);
  return d.year * 12 + d.month;
}

/// Ketma-ket bajarilgan kunlar. Oyiga [freezesPerMonth] ta o'tkazilgan kun
/// zanjirni uzmaydi (lekin hisobga ham qo'shilmaydi). Bugun hali
/// bajarilmagan bo'lsa, zanjir uzilgan hisoblanmaydi.
int streak(Set<int> doneDays, int today) {
  if (doneDays.isEmpty) return 0;
  final first = doneDays.reduce((a, b) => a < b ? a : b);
  final used = <int, int>{};
  var count = doneDays.contains(today) ? 1 : 0;
  for (var day = today - 1; day >= first; day--) {
    if (doneDays.contains(day)) {
      count++;
      continue;
    }
    final month = _month(day);
    used[month] = (used[month] ?? 0) + 1;
    if (used[month]! > freezesPerMonth) break;
  }
  return count;
}
