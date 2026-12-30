/// Bazada Fotiha va Tavbadan boshqa suralarning 1-oyati Bismilloh bilan
/// boshlanadi; u to'rt so'zdan iborat.
const _bismillahWordCount = 4;

/// Faqat to'xtash belgisidan iborat bo'laklar so'z hisoblanmaydi.
final _arabicLetter = RegExp(r'[\u0621-\u064A\u0671]');

class Ayah {
  final int id;
  final int surahId;
  final int number;

  /// Bazadagi matn (Bismilloh ajratilmagan).
  final String rawArabic;
  final String translit;
  final String uzbek;
  final String audioUrl;
  final int juz;

  const Ayah({
    required this.id,
    required this.surahId,
    required this.number,
    required this.rawArabic,
    required this.translit,
    required this.uzbek,
    required this.audioUrl,
    this.juz = 1,
  });

  factory Ayah.fromMap(Map<String, Object?> map) => Ayah(
        id: map['id'] as int,
        surahId: map['surah_id'] as int,
        number: map['number_in_surah'] as int,
        rawArabic: (map['arabic'] as String).replaceAll('\uFEFF', ''),
        translit: map['translit'] as String,
        uzbek: map['uzbek'] as String,
        audioUrl: map['audio'] as String,
        juz: map['juz'] as int? ?? 1,
      );

  bool get _startsWithBismillahHeader =>
      number == 1 && surahId != 1 && surahId != 9;

  /// Oyatdan alohida ko'rsatiladigan Bismilloh, bo'lmasa null.
  String? get bismillah => _startsWithBismillahHeader
      ? rawArabic.split(' ').take(_bismillahWordCount).join(' ')
      : null;

  /// Oyatning o'z matni.
  String get arabic => _startsWithBismillahHeader
      ? rawArabic.split(' ').skip(_bismillahWordCount).join(' ')
      : rawArabic;

  int get wordCount => arabic.split(' ').where(_arabicLetter.hasMatch).length;
}
