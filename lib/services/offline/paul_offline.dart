import 'care_guide.dart';

/// The questions Paul answers with no AI key, from the bundled care guide and Symptom Checker.
enum PaulQuestion { water, feed, light, yellow, repot, problem }

enum PaulAnswerKind { water, feed, feedNone, light, yellow, repot, problem, needPlant, noData }

/// A button under an answer.
enum PaulAction {
  problemTooLittleLight,
  problemTooMuchLight,
  problemRootBound,
  symptomChecker,
}

class PaulAnswer {
  final PaulAnswerKind kind;
  final int? days;
  final CareLight? light;
  final List<PaulAction> actions;
  const PaulAnswer(this.kind, {this.days, this.light, this.actions = const []});
}

class PaulOffline {
  PaulOffline._();

  /// The Symptom Checker option ticked when Paul opens it for "yellow leaves".
  static const String yellowingOptionId = 'yellowing';

  /// The Symptom Checker problem each button opens.
  static const Map<PaulAction, String> problemIds = {
    PaulAction.problemTooLittleLight: 'too_little_light',
    PaulAction.problemTooMuchLight: 'too_much_light',
    PaulAction.problemRootBound: 'rootbound',
  };

  /// [entry] is the care guide entry of the chosen plant, if any. [hasPlant] is true when a plant
  /// was chosen at all (it may not be in the guide).
  static PaulAnswer answer(PaulQuestion q, {CareEntry? entry, required bool hasPlant}) {
    switch (q) {
      case PaulQuestion.yellow:
        return const PaulAnswer(PaulAnswerKind.yellow, actions: [PaulAction.symptomChecker]);
      case PaulQuestion.problem:
        return const PaulAnswer(PaulAnswerKind.problem, actions: [PaulAction.symptomChecker]);
      case PaulQuestion.repot:
        return const PaulAnswer(PaulAnswerKind.repot, actions: [PaulAction.problemRootBound]);
      case PaulQuestion.water:
      case PaulQuestion.feed:
      case PaulQuestion.light:
        if (entry == null) {
          return PaulAnswer(hasPlant ? PaulAnswerKind.noData : PaulAnswerKind.needPlant);
        }
        if (q == PaulQuestion.water) {
          return PaulAnswer(PaulAnswerKind.water, days: entry.waterDays);
        }
        if (q == PaulQuestion.feed) {
          final days = entry.feedDays;
          // The guide stores "no regular feeding" (Lithops) as no interval.
          if (days == null) return const PaulAnswer(PaulAnswerKind.feedNone);
          return PaulAnswer(PaulAnswerKind.feed, days: days);
        }
        return PaulAnswer(PaulAnswerKind.light, light: entry.light, actions: const [
          PaulAction.problemTooLittleLight,
          PaulAction.problemTooMuchLight,
        ]);
    }
  }

  /// Words that mark each topic, in the app's 11 languages. Checked in this order, so
  /// "yellow leaves after watering" is about the yellow leaves.
  static const Map<PaulQuestion, List<String>> _words = {
    PaulQuestion.yellow: [
      'yellow', 'amarill', 'jaun', 'gelb', 'amarel', 'اصفر', 'أصفر', 'تصفر', 'صفراء', 'पील',
      '黄色', '黄ば', '노랗', '노란', '黄叶', '变黄', '发黄', 'צהוב', 'מצהיב',
    ],
    PaulQuestion.repot: [
      'repot', 're-pot', 'bigger pot', 'trasplant', 'maceta', 'rempot', 'umtopf', 'topf', 'trocar de vaso', 'trocar o vaso',
      'vaso maior', 'أصيص', 'اصيص', 'زراعتها', 'गमला', 'गमले', '植え替え', '鉢', '분갈이', '换盆', '花盆', 'עציץ',
    ],
    PaulQuestion.problem: [
      'brown', 'spot', 'wilt', 'droop', 'dying', 'pest', 'bug', 'insect', 'mold', 'mould', 'rot', 'sick',
      'marron', 'mancha', 'plaga', 'marchit', 'tache', 'flétri', 'nuisible', 'braun', 'flecken', 'welk',
      'schädling', 'praga', 'murch', 'بقع', 'ذبول', 'آفات', 'حشرات', 'धब्ब', 'कीड़', 'मुरझा', '茶色', '斑点',
      '虫', '枯れ', '갈색', '반점', '벌레', '시들', '褐', '枯', '蔫', 'כתמים', 'מזיקים', 'נובל',
    ],
    PaulQuestion.feed: [
      'feed', 'fertil', 'abon', 'engrais', 'dünge', 'aduba', 'adubá', 'adubo', 'سماد', 'أسمد', 'اسمد', 'تسميد',
      'खाद', '肥料', '追肥', '비료', '施肥', '肥', 'לדשן', 'דשן', 'דישון',
    ],
    PaulQuestion.water: [
      'water', 'thirst', 'regar', 'regá', 'riego', 'riega', 'agua', 'arros', 'gieß', 'giess', 'wasser', 'rega',
      'água', 'سقي', 'أسقي', 'اسقي', 'أسقيها', 'ماء', 'الري', 'पानी', '水やり', '水を', '水は', '물을', '물주',
      '물은', '물 ', '浇水', '浇', 'להשקות', 'השקיה', 'השקי', 'מים',
    ],
    PaulQuestion.light: [
      'light', 'sun', 'shade', 'window', 'luz', 'lumi', 'soleil', 'licht', 'sonne', 'sol ', 'ضوء', 'الضوء',
      'شمس', 'إضاءة', 'रोशनी', 'धूप', 'प्रकाश', '光', '日当たり', '햇빛', '햇볕', '빛', 'אור', 'שמש',
    ],
  };

  /// The topic of a typed question, or null when Paul can't answer it offline.
  static PaulQuestion? classify(String text) {
    // Arabic vowel marks are optional in typing, so they are ignored.
    final t = ' ${text.toLowerCase().replaceAll(RegExp('[\u064B-\u0652]'), '')} ';
    for (final topic in _words.entries) {
      for (final word in topic.value) {
        // Short Latin words must start a word, so "rot" is not found inside "carrot".
        final latin = word.codeUnitAt(0) < 0x250;
        final found = latin
            ? RegExp('(^|[^a-zà-ÿ])${RegExp.escape(word)}').hasMatch(t)
            : t.contains(word);
        if (found) return topic.key;
      }
    }
    return null;
  }

  /// The care-guide plant a typed question names, in the app's language, English or Latin.
  /// The longest name wins; a first Latin word ("aloe") counts when only one plant has it.
  static CareEntry? plantIn(String text, Iterable<CareEntry> entries, String lang) {
    final t = text.toLowerCase();
    bool has(String name) {
      final n = name.toLowerCase();
      if (n.isEmpty) return false;
      return n.codeUnitAt(0) < 0x250
          ? RegExp('(^|[^a-zà-ÿ])${RegExp.escape(n)}(s|es)?(\$|[^a-zà-ÿ])').hasMatch(t)
          : t.contains(n);
    }

    CareEntry? best;
    var length = 0;
    for (final e in entries) {
      for (final n in [e.commonIn(lang), e.common, e.species]) {
        if (n.length > length && has(n)) {
          best = e;
          length = n.length;
        }
      }
    }
    if (best != null) return best;
    final genus = <String, List<CareEntry>>{};
    for (final e in entries) {
      (genus[e.species.split(' ').first.toLowerCase()] ??= []).add(e);
    }
    for (final g in genus.entries) {
      if (g.value.length == 1 && has(g.key)) return g.value.first;
    }
    return null;
  }
}
