import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/offline/care_guide.dart';

void main() {
  final entries = CareGuide.parse(
      File('assets/care/care_guide.json').readAsStringSync());

  test('the care guide covers every species the offline model knows', () {
    expect(entries.length, 107);
  });

  test('every entry has a name and sensible intervals', () {
    for (final e in entries.values) {
      expect(e.common.trim().isNotEmpty, isTrue, reason: e.species);
      expect(e.waterDays, inInclusiveRange(2, 60), reason: e.species);
      if (e.feedDays != null) {
        expect(e.feedDays!, inInclusiveRange(7, 120), reason: e.species);
      }
    }
  });

  test('desert plants are watered less often than ferns', () {
    expect(entries['Opuntia microdasys']!.waterDays,
        greaterThan(entries['Nephrolepis exaltata']!.waterDays));
  });

  test('lithops are not fed on a schedule', () {
    expect(entries['Lithops']!.feedDays, isNull);
  });

  test('species search finds common and Latin names, best matches first', () {
    final all = entries.values;
    expect(CareGuide.searchIn(all, 'monstera').first.species,
        startsWith('Monstera'));
    expect(CareGuide.searchIn(all, 'aloe').map((e) => e.species),
        contains('Aloe vera'));
    expect(CareGuide.searchIn(all, 'a'), isEmpty);
    expect(CareGuide.searchIn(all, 'zzzzqq'), isEmpty);
    expect(CareGuide.searchIn(all, 'e').length, 0);
    expect(CareGuide.searchIn(all, 'ficus', limit: 3).length, 3);
  });

  group('per-language common names', () {
    const langs = ['es', 'fr', 'de', 'pt', 'ar', 'hi', 'ja', 'ko', 'zh', 'he'];
    final namesRaw = File('assets/care/common_names.json').readAsStringSync();
    final withNames = CareGuide.parse(
        File('assets/care/care_guide.json').readAsStringSync(),
        namesRaw: namesRaw);
    final file = jsonDecode(namesRaw)['names'] as Map<String, dynamic>;

    test('the file covers exactly the ten translated languages', () {
      expect(file.keys.toSet(), langs.toSet());
    });

    test('every name belongs to a species in the guide and is not blank', () {
      for (final l in langs) {
        for (final e in (file[l] as Map<String, dynamic>).entries) {
          expect(withNames.containsKey(e.key), isTrue, reason: '$l ${e.key}');
          expect((e.value as String).trim().isNotEmpty, isTrue,
              reason: '$l ${e.key}');
        }
      }
    });

    test('the well-served languages cover most species', () {
      for (final l in ['es', 'fr', 'de', 'pt', 'ja', 'ko', 'zh']) {
        expect((file[l] as Map).length, greaterThanOrEqualTo(80), reason: l);
      }
    });

    test('a missing name falls back to English', () {
      final e = withNames['Philodendron erubescens']!;
      expect(e.commonIn('fr'), e.common);
      expect(withNames['Mentha spicata']!.commonIn('ko'), '스피어민트');
      expect(withNames['Mentha spicata']!.commonIn('en'), 'Spearmint');
    });

    test('search finds a species by its name in the app language', () {
      final all = withNames.values;
      expect(CareGuide.searchIn(all, 'hortelã', lang: 'pt').map((e) => e.species),
          contains('Mentha spicata'));
      expect(CareGuide.searchIn(all, 'lengua de suegra', lang: 'es').first.species,
          'Dracaena trifasciata');
      expect(CareGuide.searchIn(all, 'basil', lang: 'de').map((e) => e.species),
          contains('Ocimum basilicum'));
    });
  });
}
