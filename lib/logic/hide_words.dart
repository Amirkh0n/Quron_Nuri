enum HideLevel { none, some, firstLetters, all }

/// Yodlash bosqichiga qarab matndagi so'zlarni yashiradi.
String hideWords(String text, HideLevel level) {
  final words = text.split(' ').where((w) => w.isNotEmpty).toList();
  return [
    for (var i = 0; i < words.length; i++)
      switch (level) {
        HideLevel.none => words[i],
        HideLevel.some => i.isOdd ? '•••' : words[i],
        HideLevel.firstLetters => '${String.fromCharCode(words[i].runes.first)}…',
        HideLevel.all => '•••',
      },
  ].join(' ');
}
