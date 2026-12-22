import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/offline/care_guide.dart';
import 'package:growlog/services/offline/paul_offline.dart';

void main() {
  final guide = CareGuide.parse(File('assets/care/care_guide.json').readAsStringSync());
  final aloe = guide['Aloe vera']!;

  group('Paul answers with no AI key', () {
    test('watering and feeding come straight from the care guide', () {
      final w = PaulOffline.answer(PaulQuestion.water, entry: aloe, hasPlant: true);
      expect(w.kind, PaulAnswerKind.water);
      expect(w.days, aloe.waterDays);
      final f = PaulOffline.answer(PaulQuestion.feed, entry: aloe, hasPlant: true);
      expect(f.kind, PaulAnswerKind.feed);
      expect(f.days, aloe.feedDays);
    });

    test('light answers carry the light level and the two light problem cards', () {
      final a = PaulOffline.answer(PaulQuestion.light, entry: aloe, hasPlant: true);
      expect(a.kind, PaulAnswerKind.light);
      expect(a.light, aloe.light);
      expect(a.actions, [PaulAction.problemTooLittleLight, PaulAction.problemTooMuchLight]);
    });

    test('yellow leaves open the symptom checker, repotting opens the root-bound card', () {
      final y = PaulOffline.answer(PaulQuestion.yellow, hasPlant: false);
      expect(y.kind, PaulAnswerKind.yellow);
      expect(y.actions, [PaulAction.symptomChecker]);
      final r = PaulOffline.answer(PaulQuestion.repot, hasPlant: false);
      expect(r.kind, PaulAnswerKind.repot);
      expect(r.actions, [PaulAction.problemRootBound]);
    });

    test('with no plant chosen, care questions ask for one', () {
      for (final q in [PaulQuestion.water, PaulQuestion.feed, PaulQuestion.light]) {
        final a = PaulOffline.answer(q, hasPlant: false);
        expect(a.kind, PaulAnswerKind.needPlant, reason: '$q');
        expect(a.actions, [PaulAction.choosePlant]);
      }
    });

    test('a plant that is not in the guide says so and offers the search', () {
      for (final q in [PaulQuestion.water, PaulQuestion.feed, PaulQuestion.light]) {
        final a = PaulOffline.answer(q, hasPlant: true);
        expect(a.kind, PaulAnswerKind.noData, reason: '$q');
        expect(a.actions, [PaulAction.searchPlants]);
      }
    });

    test('every species in the guide gets a numeric water and feed answer', () {
      for (final e in guide.values) {
        final w = PaulOffline.answer(PaulQuestion.water, entry: e, hasPlant: true);
        final f = PaulOffline.answer(PaulQuestion.feed, entry: e, hasPlant: true);
        expect(w.days, greaterThan(0), reason: e.species);
        if (e.feedDays == null) {
          expect(f.kind, PaulAnswerKind.feedNone, reason: e.species);
        } else {
          expect(f.days, greaterThan(0), reason: e.species);
        }
      }
    });

    test('a plant that needs no regular feeding says so (Lithops)', () {
      final lithops = guide['Lithops']!;
      expect(lithops.feedDays, isNull);
      final a = PaulOffline.answer(PaulQuestion.feed, entry: lithops, hasPlant: true);
      expect(a.kind, PaulAnswerKind.feedNone);
      expect(a.actions, isEmpty);
    });
  });

  group('what the buttons open exists in the Symptom Checker data', () {
    final data = jsonDecode(File('assets/care/symptoms.json').readAsStringSync()) as Map<String, dynamic>;
    final problemIds = [for (final p in data['problems'] as List) (p as Map)['id'] as String];

    test('every problem card Paul links to exists', () {
      for (final id in PaulOffline.problemIds.values) {
        expect(problemIds, contains(id));
      }
    });

    test('the yellowing option Paul ticks exists', () {
      expect(File('assets/care/symptoms.json').readAsStringSync(),
          contains('"${PaulOffline.yellowingOptionId}"'));
    });
  });

  group('no size typed into the strings', () {
    test('no language file spells out the model size', () {
      for (final f in Directory('lib/l10n').listSync().whereType<File>().where((f) => f.path.endsWith('.arb'))) {
        final d = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
        for (final e in d.entries) {
          if (e.key.startsWith('@')) continue;
          expect(e.value.toString().contains('309'), isFalse, reason: '${f.path} ${e.key}');
        }
      }
    });
  });
}
