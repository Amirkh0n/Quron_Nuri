/// Audio hali yuklanmaganda ishlatiladigan taxminiy qiymat (128 kbit/s).
const defaultBytesPerWord = 18 * 1024;

/// Yuklab olinadigan hajm taxmini. Saqlangan fayllar bo'lsa, ulardagi
/// o'rtacha "bayt / so'z" nisbati ishlatiladi.
int estimateBytes(int words, {int knownBytes = 0, int knownWords = 0}) =>
    knownWords > 0
        ? (words * knownBytes / knownWords).round()
        : words * defaultBytesPerWord;

String formatBytes(int bytes) {
  final mb = bytes / (1024 * 1024);
  return mb >= 1024
      ? '${(mb / 1024).toStringAsFixed(1)} GB'
      : '${mb.toStringAsFixed(1)} MB';
}
