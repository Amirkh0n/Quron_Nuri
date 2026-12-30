import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/logic/games.dart';
import 'package:quron_nuri/models/ayah.dart';

Ayah ayah(int surah, int n, String translit) => Ayah(
    id: surah * 100 + n,
    surahId: surah,
    number: n,
    rawArabic: '',
    translit: translit,
    uzbek: '',
    audioUrl: '');

void main() {
  test('tartiblash faqat bitta suraning ketma-ket oyatlaridan', () {
    final list = [
      ayah(1, 1, 'a'),
      ayah(1, 2, 'b'),
      ayah(2, 3, 'c'),
      for (var n = 5; n <= 10; n++) ayah(2, n, 'x$n'),
    ];
    for (var seed = 0; seed < 20; seed++) {
      final round = orderRound(list, Random(seed))!;
      expect(round, hasLength(4));
      expect(round.every((a) => a.surahId == 2), isTrue);
      expect(round.last.number - round.first.number, 3);
    }
    expect(orderRound(list.take(3).toList(), Random(1)), isNull);
  });

  test("tushib qolgan so'z: javob bitta, variantlar oyatda yo'q", () {
    final list = [ayah(1, 1, 'bir ikki'), ayah(1, 2, 'uch; to\'rt besh Bir')];
    for (var seed = 0; seed < 20; seed++) {
      final r = missingWordRound(list, Random(seed))!;
      expect(r.options.where((o) => o == r.answer), hasLength(1));
      expect(r.text, contains('_____'));
      final words = wordsOf(r.ayah).map((w) => w.toLowerCase());
      for (final o in r.options.where((o) => o != r.answer)) {
        expect(words, isNot(contains(o.toLowerCase())));
      }
    }
    expect(missingWordRound([ayah(1, 1, 'bir ikki')], Random(1)), isNull);
  });
}
