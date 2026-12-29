/// Kunlik yangi yodlash me'yori.
const maxAyahsPerDay = 5;

/// Shundan uzun bo'lsa, o'sha kuni kamroq oyat beriladi.
const maxWordsPerDay = 50;

/// [queue] yodlanishi kerak oyatlar (biladigan suralarsiz), tartib bilan.
///
/// Oyat bo'linmaydi. Kamida bitta oyat beriladi, so'ng oyatlar soni
/// [maxAyahs] dan va so'zlar yig'indisi [maxWords] dan oshmaguncha qo'shiladi.
List<T> dailyPortion<T>(
  Iterable<T> queue, {
  required int Function(T) wordCount,
  int maxAyahs = maxAyahsPerDay,
  int maxWords = maxWordsPerDay,
}) {
  final portion = <T>[];
  var words = 0;
  for (final ayah in queue) {
    final count = wordCount(ayah);
    if (portion.isNotEmpty &&
        (portion.length >= maxAyahs || words + count > maxWords)) {
      break;
    }
    portion.add(ayah);
    words += count;
  }
  return portion;
}
