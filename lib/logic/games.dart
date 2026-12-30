import 'dart:math';

import '../models/ayah.dart';

const orderSize = 4;

List<String> wordsOf(Ayah a) =>
    a.translit.split(' ').where((w) => w.isNotEmpty).toList();

/// So'zlarni taqqoslashda tinish belgilari hisobga olinmaydi.
String _key(String word) =>
    word.toLowerCase().replaceAll(RegExp(r'[;,.!?]'), '');

/// Bitta suraning ketma-ket yodlangan 3–4 oyati; bunday joy bo'lmasa null.
List<Ayah>? orderRound(List<Ayah> memorized, Random random) {
  final runs = <List<Ayah>>[];
  var run = <Ayah>[];
  void close() {
    if (run.length >= 3) runs.add(run);
  }

  for (final a in memorized) {
    final continues = run.isNotEmpty &&
        run.last.surahId == a.surahId &&
        run.last.number + 1 == a.number;
    if (!continues) {
      close();
      run = [];
    }
    run.add(a);
  }
  close();
  if (runs.isEmpty) return null;

  final chosen = runs[random.nextInt(runs.length)];
  final size = min(orderSize, chosen.length);
  final start = random.nextInt(chosen.length - size + 1);
  return chosen.sublist(start, start + size);
}

class MissingWordRound {
  final Ayah ayah;

  /// Yashirilgan so'z o'rnida "_____".
  final String text;
  final String answer;
  final List<String> options;

  const MissingWordRound(this.ayah, this.text, this.answer, this.options);
}

/// Yodlangan oyatdan bitta so'z yashiriladi. Variant yetmasa null.
MissingWordRound? missingWordRound(List<Ayah> memorized, Random random) {
  final candidates = memorized.where((a) => wordsOf(a).length >= 2).toList();
  if (candidates.isEmpty) return null;
  final ayah = candidates[random.nextInt(candidates.length)];

  final words = wordsOf(ayah);
  final index = random.nextInt(words.length);
  final answer = words[index];

  // Shu oyatda bor so'z noto'g'ri variant bo'lolmaydi.
  final used = words.map(_key).toSet();
  final others = <String, String>{
    for (final a in memorized)
      for (final w in wordsOf(a))
        if (!used.contains(_key(w))) _key(w): w,
  }.values.toList()
    ..shuffle(random);
  if (others.isEmpty) return null;

  words[index] = '_____';
  return MissingWordRound(ayah, words.join(' '), answer,
      [answer, ...others.take(3)]..shuffle(random));
}
