/// Detects text that mixes in characters or words from the wrong language, such as a Chinese
/// phrase inside a Korean answer. Used to decide whether an AI answer should be asked for again.
class ScriptCheck {
  static final _han = RegExp(r'[\u4E00-\u9FFF\u3400-\u4DBF]');
  static final _kana = RegExp(r'[\u3040-\u30FF\u31F0-\u31FF]');
  static final _hangul = RegExp(r'[\uAC00-\uD7AF\u1100-\u11FF\u3130-\u318F]');
  static final _arabic = RegExp(r'[\u0600-\u06FF\u0750-\u077F]');
  static final _hebrew = RegExp(r'[\u0590-\u05FF]');
  static final _devanagari = RegExp(r'[\u0900-\u097F]');
  static final _cyrillic = RegExp(r'[\u0400-\u04FF]');

  /// Characters only Simplified Chinese uses. Japanese shares many Han characters with Chinese,
  /// so only ones Japanese writes differently count as a Chinese leak there.
  static const _simplifiedOnly = '处关间为过现这么说没对时们个发种药叶观视级护烂统';

  // Latin names (capitalized genus, optional lowercase species) are fine anywhere.
  static final _latinName = RegExp(r'\b[A-Z][a-z]{2,}(?:\s+(?:x\s+)?[a-z]{3,})?');
  static final _englishWord = RegExp(r'[a-z]{4,}');

  /// Lines whose values are fixed English by design.
  static final _fixedLine =
      RegExp(r'^\s*(IS_PLANT|LATIN|CONFIDENCE|HEALTH|SEVERITY|WATER_DAYS|FERTILIZE_DAYS|LIGHT)\s*:', caseSensitive: false);
  static final _speciesLine = RegExp(r'^\s*SPECIES\s*:', caseSensitive: false);

  static const _latinScriptLanguages = {'English', 'Spanish', 'French', 'German', 'Portuguese'};

  static int _count(RegExp r, String s) => r.allMatches(s).length;

  /// How many characters or words in [raw] do not belong in an answer written in [languageName].
  /// 0 means clean. [ignoreSpecies] skips the SPECIES line (a name the person typed themselves).
  static int foreignScore(String raw, String languageName, {bool ignoreSpecies = false}) {
    final body = raw
        .split('\n')
        .where((l) => !_fixedLine.hasMatch(l) && !(ignoreSpecies && _speciesLine.hasMatch(l)))
        .join('\n');

    var score = 0;
    final allowed = <RegExp>{};
    switch (languageName) {
      case 'Arabic':
        allowed.add(_arabic);
      case 'Hebrew':
        allowed.add(_hebrew);
      case 'Hindi':
        allowed.add(_devanagari);
      case 'Japanese':
        allowed..add(_han)..add(_kana);
      case 'Korean':
        allowed.add(_hangul);
      case 'Chinese':
        allowed.add(_han);
    }
    for (final r in [_han, _kana, _hangul, _arabic, _hebrew, _devanagari, _cyrillic]) {
      if (!allowed.contains(r)) score += _count(r, body);
    }
    if (languageName == 'Japanese') {
      for (final ch in body.split('')) {
        if (_simplifiedOnly.contains(ch)) score++;
      }
    }
    if (!_latinScriptLanguages.contains(languageName)) {
      // English words inside a non-Latin-script answer, after removing Latin plant names.
      score += _count(_englishWord, body.replaceAll(_latinName, ' '));
    }
    return score;
  }

  /// Whether the second answer should replace the first. A cleaner one wins; an equally clean
  /// complete one wins over a cut-off one.
  static bool preferSecond({
    required int firstScore,
    required bool firstCut,
    required int secondScore,
    required bool secondCut,
  }) {
    if (secondScore < firstScore) return true;
    return secondScore == firstScore && firstCut && !secondCut;
  }
}
