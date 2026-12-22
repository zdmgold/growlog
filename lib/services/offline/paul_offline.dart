import 'care_guide.dart';

/// The questions Paul answers with no AI key, from the bundled care guide and Symptom Checker.
enum PaulQuestion { water, feed, light, yellow, repot }

enum PaulAnswerKind { water, feed, feedNone, light, yellow, repot, needPlant, noData }

/// A button under an answer.
enum PaulAction {
  problemTooLittleLight,
  problemTooMuchLight,
  problemRootBound,
  symptomChecker,
  choosePlant,
  searchPlants,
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
      case PaulQuestion.repot:
        return const PaulAnswer(PaulAnswerKind.repot, actions: [PaulAction.problemRootBound]);
      case PaulQuestion.water:
      case PaulQuestion.feed:
      case PaulQuestion.light:
        if (entry == null) {
          return hasPlant
              ? const PaulAnswer(PaulAnswerKind.noData, actions: [PaulAction.searchPlants])
              : const PaulAnswer(PaulAnswerKind.needPlant, actions: [PaulAction.choosePlant]);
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
}
