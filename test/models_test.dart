import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/models/ayah.dart';
import 'package:quron_nuri/models/surah.dart';

// Testda haqiqiy oyat matni shart emas: faqat so'zlar ajratilishi tekshiriladi.
Ayah ayah(int surahId, int number, String arabic) => Ayah.fromMap({
      'id': 1,
      'surah_id': surahId,
      'number_in_surah': number,
      'arabic': arabic,
      'translit': '',
      'uzbek': '',
      'audio': '',
    });

void main() {
  test("sura boshidagi Bismilloh to'rt so'z sifatida ajratiladi", () {
    final first = ayah(112, 1, 'ا ب ت ث ج ح');
    expect(first.bismillah, 'ا ب ت ث');
    expect(first.arabic, 'ج ح');
  });

  test('Fotiha, Tavba va boshqa oyatlar o\'zgarmaydi', () {
    for (final a in [
      ayah(1, 1, 'ا ب ت ث'),
      ayah(9, 1, 'ا ب ت ث ج'),
      ayah(2, 2, 'ا ب ت ث ج'),
    ]) {
      expect(a.bismillah, isNull);
      expect(a.arabic, a.rawArabic);
    }
  });

  test("to'xtash belgisi va BOM so'z hisoblanmaydi", () {
    expect(ayah(2, 2, '\uFEFFا ۚ ب').wordCount, 2);
  });

  test('86 ta Makkiy va 28 ta Madaniy sura', () {
    expect(medinanSurahIds, hasLength(28));
    expect(medinanSurahIds.contains(1), isFalse);
    expect(medinanSurahIds.contains(2), isTrue);
  });
}
