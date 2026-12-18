import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:growlog/models/scan_record.dart';
import 'package:growlog/services/ai/ai_client.dart';
import 'package:growlog/services/ai/ai_providers.dart';
import 'package:growlog/services/offline/care_guide.dart';
import 'package:growlog/services/scan_cache.dart';
import 'package:growlog/services/scan_service.dart';

/// Answers a scan with scripted text and counts the calls. A call that is scripted as `null` throws.
class FakeClient extends AiClient {
  final List<String?> replies;
  int calls = 0;
  FakeClient(this.replies)
      : super(provider: providerById('groq')!, apiKey: 'test', model: 'test-model');

  @override
  Future<String> complete({
    String? system,
    required List<AiMessage> messages,
    Uint8List? image,
    String imageMime = 'image/jpeg',
    int maxTokens = 1000,
    double? temperature,
    Duration? timeout,
  }) async {
    lastWasTruncated = false;
    final i = calls < replies.length ? calls : replies.length - 1;
    calls++;
    final r = replies[i];
    if (r == null) throw const AiException('boom', kind: AiErrorKind.other);
    return r;
  }
}

String answer({
  String species = 'Aloe vera',
  String latin = 'Aloe vera',
  String confidence = 'High',
  String water = '1',
}) =>
    '''
IS_PLANT: yes
SPECIES: $species
LATIN: $latin
CONFIDENCE: $confidence
HEALTH: Healthy
ISSUE: None
SEVERITY: None
SUMMARY: A fine plant.
WATER_DAYS: $water
FERTILIZE_DAYS: 30
LIGHT: Low
TREATMENT:
1. No treatment needed
PREVENTION:
1. Keep it bright
''';

final photo = Uint8List.fromList(List.generate(64, (i) => i));

Future<ScanRecord> run(FakeClient c,
        {String lang = 'English', bool useCache = true, Uint8List? bytes}) =>
    ScanService.analyze(bytes ?? photo,
        id: 'x', imagePath: '/tmp/x.jpg', languageName: lang, useCache: useCache, clientOverride: c);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    CareGuide.instance.setEntriesForTest({
      'Aloe vera': const CareEntry(
          species: 'Aloe vera', common: 'Aloe', light: CareLight.brightIndirect, waterDays: 14, feedDays: 60),
      'Ficus lyrata': const CareEntry(
          species: 'Ficus lyrata', common: 'Fiddle-leaf fig', light: CareLight.brightIndirect, waterDays: 7, feedDays: 30),
      'Adiantum': const CareEntry(
          species: 'Adiantum', common: 'Maidenhair fern', light: CareLight.medium, waterDays: 3, feedDays: 30),
    });
  });
  tearDown(() => CareGuide.instance.setEntriesForTest(null));

  group('mixed-language re-ask, end to end with a scripted client', () {
    const mixed = 'IS_PLANT: yes\nSPECIES: 알로에 베라 birch 不需要处理\nLATIN: Aloe vera\n'
        'CONFIDENCE: Medium\nHEALTH: Healthy\nISSUE: None\nSEVERITY: None\nSUMMARY: 건강합니다.\n'
        'WATER_DAYS: 14\nFERTILIZE_DAYS: 30\nLIGHT: Low\nTREATMENT:\n1. 필요 없음\nPREVENTION:\n1. 밝게\n';
    const clean = 'IS_PLANT: yes\nSPECIES: 알로에 베라\nLATIN: Aloe vera\nCONFIDENCE: Medium\n'
        'HEALTH: Healthy\nISSUE: None\nSEVERITY: None\nSUMMARY: 건강합니다.\nWATER_DAYS: 14\n'
        'FERTILIZE_DAYS: 30\nLIGHT: Low\nTREATMENT:\n1. 필요 없음\nPREVENTION:\n1. 밝게\n';

    test('a mixed first answer is asked again and the cleaner one is kept', () async {
      final c = FakeClient([mixed, clean]);
      final r = await run(c, lang: 'Korean');
      expect(c.calls, 2);
      expect(r.commonName, '알로에 베라');
    });

    test('a failing second call keeps the first answer', () async {
      final c = FakeClient([mixed, null]);
      final r = await run(c, lang: 'Korean');
      expect(c.calls, 2);
      expect(r.commonName, contains('birch'));
    });

    test('a clean first answer makes one call only', () async {
      final c = FakeClient([clean]);
      await run(c, lang: 'Korean');
      expect(c.calls, 1);
    });
  });

  group('answer cache', () {
    test('the same photo is answered from the cache with no new call', () async {
      final c = FakeClient([answer()]);
      final a = await run(c);
      final b = await run(c);
      expect(c.calls, 1);
      expect(b.commonName, a.commonName);
    });

    test('Try again / Get details skip the cache', () async {
      final c = FakeClient([answer(species: 'First'), answer(species: 'Second')]);
      await run(c);
      final r = await run(c, useCache: false);
      expect(c.calls, 2);
      expect(r.commonName, 'Second');
    });

    test('another photo, language or model is not served from the cache', () async {
      final c = FakeClient([answer()]);
      await run(c);
      await run(c, bytes: Uint8List.fromList(List.generate(64, (i) => 200 - i)));
      await run(c, lang: 'German');
      expect(c.calls, 3);
    });

    test('entries expire after 30 days and the cache keeps at most 40', () async {
      final t0 = DateTime(2026, 1, 1);
      await ScanCache.put('k', 'v', now: t0);
      expect(await ScanCache.get('k', now: t0.add(const Duration(days: 29))), 'v');
      expect(await ScanCache.get('k', now: t0.add(const Duration(days: 31))), isNull);
      for (var i = 0; i < 45; i++) {
        await ScanCache.put('key$i', 'v$i', now: t0);
      }
      expect(await ScanCache.get('key0', now: t0), isNull);
      expect(await ScanCache.get('key44', now: t0), 'v44');
    });

    test('clear empties it', () async {
      await ScanCache.put('k', 'v');
      await ScanCache.clear();
      expect(await ScanCache.get('k'), isNull);
    });
  });

  group('care numbers and confidence', () {
    test('a species in the care guide uses the guide numbers, not the AI numbers', () async {
      final r = await run(FakeClient([answer(water: '1')]));
      expect(r.waterDays, 14);
      expect(r.fertilizeDays, 60);
      expect(r.light, 'Bright indirect');
    });

    test('a cultivar name and a genus-only entry are found', () {
      final g = CareGuide.instance;
      expect(g.lookupLatin("Ficus lyrata 'Bambino'")?.species, 'Ficus lyrata');
      expect(g.lookupLatin('Adiantum raddianum')?.species, 'Adiantum');
      expect(g.lookupLatin('Quercus robur'), isNull);
      expect(g.lookupLatin(null), isNull);
      expect(g.lookupLatin(''), isNull);
    });

    test('a species outside the guide keeps the AI numbers', () async {
      final r = await run(FakeClient([answer(latin: 'Quercus robur', water: '9')]));
      expect(r.waterDays, 9);
    });

    test('analyze returns the provider confidence unchanged', () async {
      expect((await run(FakeClient([answer(confidence: 'High')]))).confidence, 'High');
    });

    test('High is kept only when the on-device model names the same species', () async {
      final high = (await run(FakeClient([answer(confidence: 'High')])));
      expect(ScanService.finalConfidence(high, 'Aloe vera').confidence, 'High');
      expect(ScanService.finalConfidence(high, 'Ficus lyrata').confidence, 'Medium');
      expect(ScanService.finalConfidence(high, null).confidence, 'Medium');
    });

    test('Medium and Low are never raised by the check', () async {
      final med = (await run(FakeClient([answer(confidence: 'Medium')]), useCache: false));
      final low = (await run(FakeClient([answer(confidence: 'Low')]), useCache: false));
      expect(ScanService.finalConfidence(med, 'Aloe vera').confidence, 'Medium');
      expect(ScanService.finalConfidence(low, 'Aloe vera').confidence, 'Low');
    });

    test('species comparison ignores cultivars and accepts a genus-only entry', () {
      expect(ScanService.sameSpecies("Ficus lyrata 'Bambino'", 'Ficus lyrata'), isTrue);
      expect(ScanService.sameSpecies('Adiantum raddianum', 'Adiantum'), isTrue);
      expect(ScanService.sameSpecies('Ficus lyrata', 'Ficus elastica'), isFalse);
      expect(ScanService.sameSpecies('Aloe vera', null), isFalse);
      expect(ScanService.sameSpecies(null, null), isFalse);
    });
  });
}
