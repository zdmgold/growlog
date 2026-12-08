import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/models/care_log_model.dart';
import 'package:growlog/models/plant_model.dart';
import 'package:growlog/models/scan_record.dart';
import 'package:growlog/services/scan_service.dart';

ScanRecord parse(String raw) =>
    ScanService.parse(raw, id: 'x', imagePath: '/tmp/x.jpg');

void main() {
  test('parses a well-formed answer', () {
    final r = parse('''
IS_PLANT: yes
SPECIES: Monstera
LATIN: Monstera deliciosa
CONFIDENCE: High
HEALTH: Needs attention
ISSUE: Spider mites
SEVERITY: Medium
SUMMARY: A large leafy plant. It has fine webbing on the leaves.
WATER_DAYS: 7
FERTILIZE_DAYS: 30
LIGHT: Bright indirect
TREATMENT:
1. Wipe the leaves
2. Use insecticidal soap
PREVENTION:
1. Raise humidity
''');
    expect(r.isPlant, isTrue);
    expect(r.commonName, 'Monstera');
    expect(r.latinName, 'Monstera deliciosa');
    expect(r.health, ScanHealth.attention);
    expect(r.issue, 'Spider mites');
    expect(r.waterDays, 7);
    expect(r.fertilizeDays, 30);
    expect(r.treatment, ['Wipe the leaves', 'Use insecticidal soap']);
    expect(r.prevention, ['Raise humidity']);
  });

  test('tolerates markdown bold and "None" issues', () {
    final r = parse('''
**IS_PLANT:** yes
**SPECIES:** Snake plant
**HEALTH:** Healthy
**ISSUE:** None
**WATER_DAYS:** about 14 days
''');
    expect(r.commonName, 'Snake plant');
    expect(r.health, ScanHealth.healthy);
    expect(r.hasIssue, isFalse);
    expect(r.waterDays, 14);
  });

  test('a non-plant photo is flagged', () {
    expect(parse('IS_PLANT: no').isPlant, isFalse);
  });

  test('clamps unrealistic watering intervals', () {
    expect(parse('WATER_DAYS: 400').waterDays, 60);
    expect(parse('WATER_DAYS: 0').waterDays, 1);
  });

  test('ScanRecord survives a database round trip', () {
    final r = parse('SPECIES: Fern\nHEALTH: Watch\nTREATMENT:\n1. Mist daily');
    final back = ScanRecord.fromMap(r.toMap());
    expect(back.commonName, 'Fern');
    expect(back.health, ScanHealth.watch);
    expect(back.treatment, ['Mist daily']);
  });

  test('care schedule starts from the day the plant was added', () {
    final added = DateTime(2026, 1, 1);
    final p = Plant(
      id: 'p',
      name: 'Fern',
      acquiredDate: added,
      createdAt: added,
      waterFrequencyDays: 7,
    );
    expect(p.nextWaterDate, DateTime(2026, 1, 8));
    final watered = p.copyWith(careLogs: [
      CareLog(
        id: 'l',
        plantId: 'p',
        type: CareType.water,
        date: DateTime(2026, 1, 5),
      ),
    ]);
    expect(watered.nextWaterDate, DateTime(2026, 1, 12));
  });

  test('a cut-off answer keeps what arrived and is flagged incomplete', () {
    const cut = 'IS_PLANT: yes\nSPECIES: Aloe vera\nLATIN: Aloe vera\nCONFIDENCE: High\n'
        'HEALTH: Healthy\nISSUE: None\nSEVERITY: None\n'
        'SUMMARY: A healthy succulent in full sun. The tips show a bronze';
    final kept = ScanService.dropUnfinishedLine(cut);
    expect(kept.contains('bronze'), isFalse);
    expect(kept.contains('SEVERITY: None'), isTrue);
    final r = ScanService.parse(kept, id: 'x', imagePath: '/tmp/x.jpg', incomplete: true);
    expect(r.incomplete, isTrue);
    expect(r.commonName, 'Aloe vera');
    expect(r.latinName, 'Aloe vera');
    expect(r.health, ScanHealth.healthy);
    expect(r.waterDays, isNull);
    expect(r.prevention, isEmpty);
  });

  test('dropUnfinishedLine leaves a single line alone and a complete parse is not incomplete', () {
    expect(ScanService.dropUnfinishedLine('SPECIES: Aloe'), 'SPECIES: Aloe');
    expect(parse('IS_PLANT: yes\nSPECIES: Aloe\nHEALTH: Healthy').incomplete, isFalse);
  });

  test('Latin name keeps only the scientific name', () {
    expect(ScanService.latinOnly("Ficus elastica 'Decora' or similar ornamental variety"), "Ficus elastica 'Decora'");
    expect(ScanService.latinOnly('Aloe vera (Aloe barbadensis)'), 'Aloe vera');
    expect(ScanService.latinOnly('Monstera deliciosa'), 'Monstera deliciosa');
    expect(parse('IS_PLANT: yes\nSPECIES: Rubber plant\nLATIN: Ficus elastica or Ficus robusta\nHEALTH: Healthy').latinName,
        'Ficus elastica');
  });

  test('the Doctor prompt names the saved plant; a plain scan prompt does not', () {
    final doctor = ScanService.promptFor('English', plantName: 'Kitchen aloe', plantSpecies: 'Aloe vera');
    expect(doctor.contains('"Kitchen aloe"'), isTrue);
    expect(doctor.contains('species: Aloe vera'), isTrue);
    expect(doctor.contains('health check'), isTrue);
    expect(ScanService.promptFor('English').contains('health check'), isFalse);
    expect(ScanService.promptFor('English', plantName: '  ').contains('health check'), isFalse);
  });

  test('a translated prompt asks for one language only', () {
    final p = ScanService.promptFor('Korean');
    expect(p.contains('Write only in Korean'), isTrue);
    expect(p.contains('do not mix in words from other languages'), isTrue);
    expect(ScanService.promptFor('English').contains('do not mix'), isFalse);
  });

  test('a health check keeps the saved plant\'s own name and species, whatever the AI called the photo', () {
    final r = parse('IS_PLANT: yes\nSPECIES: Aloe\nLATIN: Aloe vera\nHEALTH: Healthy\nSUMMARY: A succulent.');
    final k = ScanService.applyKnownPlant(r, '  Kitchen banana ', 'Musa acuminata');
    expect(k.commonName, 'Kitchen banana');
    expect(k.latinName, 'Musa acuminata');
    expect(k.health, ScanHealth.healthy);
    expect(k.summary, r.summary);
    // No species saved: keep the AI's Latin name, still use the saved name.
    expect(ScanService.applyKnownPlant(r, 'Kitchen banana', null).latinName, 'Aloe vera');
    // Not a Doctor scan, or the photo is not a plant: unchanged.
    expect(ScanService.applyKnownPlant(r, null, 'Musa'), same(r));
    expect(ScanService.applyKnownPlant(r, '  ', 'Musa'), same(r));
    final notPlant = parse('IS_PLANT: no');
    expect(ScanService.applyKnownPlant(notPlant, 'Kitchen banana', 'Musa'), same(notPlant));
  });
}
