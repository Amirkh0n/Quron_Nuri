import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/logic/surah_search.dart';
import 'package:quron_nuri/models/surah.dart';

Surah surah(int id, String name) =>
    Surah(id: id, nameArabic: '', nameLatin: name, ayahCount: 1);

void main() {
  test("o'zbekcha yozilgan nom bazadagi nomni topadi", () {
    final cases = {
      'Fotiha': 'Al-Faatiha',
      'baqara': 'Al-Baqara',
      'Oli Imron': 'Aal-i-Imraan',
      'Niso': 'An-Nisaa',
      'Yosin': 'Yaseen',
      'Toha': 'Taa-Haa',
      "Mo'minun": 'Al-Muminoon',
      'Nur': 'An-Noor',
      'Rahmon': 'Ar-Rahmaan',
      'Ixlos': 'Al-Ikhlaas',
      "G'ofir": 'Ghafir',
    };
    cases.forEach((query, name) {
      expect(matchesSurah(surah(1, name), query), isTrue, reason: query);
    });
  });

  test("raqam bo'yicha faqat o'sha sura topiladi", () {
    expect(matchesSurah(surah(11, 'Hud'), '11'), isTrue);
    expect(matchesSurah(surah(111, 'Al-Masad'), '11'), isFalse);
  });

  test("bo'sh so'rov hammasini, begona yozuv hech narsani topmaydi", () {
    expect(matchesSurah(surah(1, 'Al-Faatiha'), '  '), isTrue);
    expect(matchesSurah(surah(1, 'Al-Faatiha'), 'Фотиҳа'), isFalse);
  });
}
