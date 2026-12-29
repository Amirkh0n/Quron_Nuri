/// Madinada nozil bo'lgan suralar (Misr mus'hafidagi tasnif). Qolganlari Makkiy.
const medinanSurahIds = <int>{
  2, 3, 4, 5, 8, 9, 13, 22, 24, 33, 47, 48, 49, 55, //
  57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 76, 98, 99, 110,
};

class Surah {
  final int id;
  final String nameArabic;
  final String nameLatin;
  final int ayahCount;

  const Surah({
    required this.id,
    required this.nameArabic,
    required this.nameLatin,
    required this.ayahCount,
  });

  factory Surah.fromMap(Map<String, Object?> map) => Surah(
        id: map['id'] as int,
        nameArabic: map['name_arabic'] as String,
        nameLatin: map['name_latin'] as String,
        ayahCount: map['number_ayahs'] as int,
      );

  bool get isMedinan => medinanSurahIds.contains(id);
}
