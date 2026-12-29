import '../models/surah.dart';

/// Bazadagi inglizcha yozuv ("Yaseen", "Al-Ikhlaas") va o'zbekcha yozilgan
/// so'rov ("Yosin", "Ixlos") bir ko'rinishga keltiriladi.
String normalizeSurahName(String name) {
  final simplified = name
      .toLowerCase()
      .replaceAll(RegExp("o['ʻʼ‘’`]"), 'u') // Mo'minun -> muminun
      .replaceAll(RegExp('[^a-z0-9]'), '')
      .replaceAll('oo', 'u')
      .replaceAll('ee', 'i')
      .replaceAll('kh', 'x')
      .replaceAll('gh', 'g')
      .replaceAll('w', 'v')
      .replaceAll('o', 'a');
  // Qo'sh harflar bitta: "Baqqara" va "Baqara" bir xil.
  return simplified.replaceAllMapped(RegExp(r'([a-z])\1+'), (m) => m[1]!);
}

/// So'rov sura raqami yoki nomining bir qismi bo'lishi mumkin.
bool matchesSurah(Surah surah, String query) {
  final trimmed = query.trim();
  if (trimmed.isEmpty) return true;

  final number = int.tryParse(trimmed);
  if (number != null) return surah.id == number;

  final wanted = normalizeSurahName(trimmed);
  return wanted.isNotEmpty &&
      normalizeSurahName(surah.nameLatin).contains(wanted);
}
