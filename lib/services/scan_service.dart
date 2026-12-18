import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import '../models/scan_record.dart';
import 'ai/ai_client.dart';
import 'ai/ai_providers.dart';
import 'ai/ai_settings.dart';
import 'offline/care_guide.dart';
import 'scan_cache.dart';
import 'script_check.dart';

/// Identifies a plant and checks its health from one photo.
class ScanService {
  static const _prompt = '''
You are Paul, a plant expert. Look at this photo.
If it does not show a plant, answer IS_PLANT: no and nothing else.
Otherwise identify the plant and judge its health from what is visible.

Respond in this EXACT format, one item per line:

IS_PLANT: yes
SPECIES: [common name]
LATIN: [scientific name only, in Latin, no other words]
CONFIDENCE: [High / Medium / Low]
HEALTH: [Healthy / Watch / Needs attention]
ISSUE: [the main problem, or None]
SEVERITY: [None / Low / Medium / High / Critical]
SUMMARY: [2 sentences about the plant and its condition]
WATER_DAYS: [typical days between waterings, a number]
FERTILIZE_DAYS: [typical days between feedings, a number]
LIGHT: [Low / Medium / Bright indirect / Direct sun]
TREATMENT:
1. [step, or "No treatment needed"]
2. [step]
PREVENTION:
1. [tip]
2. [tip]
''';

  /// The base prompt plus a language rule. Field names and the fixed-choice
  /// values stay English so the answer can be parsed.
  ///
  /// For a health check on a saved plant, [plantName] and [plantSpecies] tell the AI which
  /// plant it is, so it judges that plant's health instead of guessing a species again.
  @visibleForTesting
  static String promptFor(String languageName, {String? plantName, String? plantSpecies}) {
    final b = StringBuffer(_prompt);
    if (languageName != 'English') {
      b.write('\nWrite the values of SPECIES, SUMMARY, ISSUE and every '
          'TREATMENT and PREVENTION item in $languageName. Write only in '
          '$languageName and do not mix in words from other languages or scripts. '
          'Keep the field names and the values of IS_PLANT, CONFIDENCE, HEALTH, '
          'SEVERITY and LIGHT exactly as shown above, in English.');
    }
    final name = plantName?.trim() ?? '';
    if (name.isNotEmpty) {
      final sp = plantSpecies?.trim() ?? '';
      b.write('\nThis is a health check of the person\'s own plant, saved as "$name"'
          '${sp.isEmpty ? '' : ' (species: $sp)'}. Use exactly that name for SPECIES'
          '${sp.isEmpty ? '' : ' and that species for LATIN'}, and judge only how healthy '
          'it looks. If the photo clearly shows a different kind of plant, say so in SUMMARY.');
    }
    return b.toString();
  }

  /// Keeps only the scientific name: drops "(...)" notes and anything after "or" / "and".
  static String latinOnly(String value) {
    var s = value.replaceAll(RegExp(r'\([^)]*\)'), ' ');
    s = s.split(RegExp(r'\s+(?:or|and|and/or)\s+', caseSensitive: false)).first;
    return s.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static Future<ScanRecord> analyze(
    Uint8List jpegBytes, {
    required String id,
    required String imagePath,
    String? plantId,
    String languageName = 'English',
    String? plantName,
    String? plantSpecies,
    bool useCache = true,
    @visibleForTesting AiClient? clientOverride,
  }) async {
    final settings = AiSettings.instance;
    final client = clientOverride ?? settings.client;
    if (client == null) {
      throw const AiException('Add your API key first to scan plants.', kind: AiErrorKind.noKey);
    }
    if (clientOverride == null && !settings.supportsVision) {
      throw const AiException(
        'The connected AI model cannot read photos. Connect a different provider or model.',
        kind: AiErrorKind.noVision,
      );
    }
    // Thinking models spend part of the cap on reasoning. If the answer is still cut off,
    // keep what arrived (without its last, possibly unfinished line) and flag it.
    Future<({String raw, bool cut})> ask(String note) async {
      final text = await client.complete(
        messages: [
          AiMessage(
            'user',
            promptFor(languageName, plantName: plantName, plantSpecies: plantSpecies) + note,
          ),
        ],
        image: jpegBytes,
        maxTokens: 3000,
        // Low randomness: the same photo should give the same species and care numbers.
        temperature: 0.2,
        // Thinking models can need well over a minute for a photo.
        timeout: const Duration(seconds: 120),
      );
      final wasCut = client.lastWasTruncated;
      return (raw: wasCut ? dropUnfinishedLine(text) : text, cut: wasCut);
    }

    // The same photo with the same provider, model and language gives the same answer without a
    // new request. "Try again" and "Get details" skip this.
    final cacheKey = ScanCache.keyFor(
      jpegBytes,
      provider: client.provider.id,
      model: client.model,
      language: languageName,
      plantName: plantName,
      plantSpecies: plantSpecies,
    );
    final cached = useCache ? await ScanCache.get(cacheKey) : null;
    if (cached != null) debugPrint('Scan answered from the saved answer (no request).');
    var answer = cached != null ? (raw: cached, cut: false) : await ask('');
    // Some models slip words or characters from another language into the answer. Ask once more,
    // keep the cleaner answer, and fall back to the first one if the second call fails.
    final ignoreSpecies = plantName != null && plantName.trim().isNotEmpty;
    final firstScore = ScriptCheck.foreignScore(answer.raw, languageName, ignoreSpecies: ignoreSpecies);
    if (cached == null && firstScore > 0) {
      debugPrint('Scan answer mixes languages (score $firstScore); asking again.');
      try {
        final again = await ask(
          '\nYour previous answer mixed in words or characters from other languages. '
          'Write every value only in $languageName.',
        );
        final secondScore =
            ScriptCheck.foreignScore(again.raw, languageName, ignoreSpecies: ignoreSpecies);
        debugPrint('Second answer mixed-language score: $secondScore');
        if (ScriptCheck.preferSecond(
          firstScore: firstScore,
          firstCut: answer.cut,
          secondScore: secondScore,
          secondCut: again.cut,
        )) {
          answer = again;
        }
      } on AiException catch (e) {
        debugPrint('Second scan call failed, keeping the first answer: ${e.message}');
      }
    }
    final cut = answer.cut;
    final raw = answer.raw;
    if (cached == null && !cut) await ScanCache.put(cacheKey, raw);
    await CareGuide.instance.load();
    final rec = parse(raw, id: id, imagePath: imagePath, plantId: plantId, incomplete: cut);
    if (cut &&
        (!rec.isPlant ||
            rec.commonName == ScanRecord.unknownName ||
            !RegExp(r'HEALTH\s*:', caseSensitive: false).hasMatch(raw))) {
      throw const AiException(
        'The AI answer was cut off before it named the plant and its health. Try again.',
        kind: AiErrorKind.cutOff,
      );
    }
    return applyCareGuide(applyKnownPlant(rec, plantName, plantSpecies));
  }

  /// A provider's own "High" confidence was wrong in about half of the measured scans, so it is
  /// only shown when the on-device model's top guess is the same species ([deviceTop], a Latin
  /// name, or null when the model is not installed or gave no answer). Otherwise High becomes
  /// Medium. Medium and Low are never raised.
  static ScanRecord finalConfidence(ScanRecord rec, String? deviceTop) {
    final high = rec.confidence.toLowerCase().startsWith('high');
    final agrees = sameSpecies(rec.latinName, deviceTop);
    debugPrint('Confidence check: provider=${rec.confidence} cloud=${rec.latinName} '
        'device=${deviceTop ?? 'none'} agrees=$agrees');
    if (!high || agrees) return rec;
    return rec.copyWith(confidence: 'Medium');
  }

  /// Same species by genus and species, ignoring cultivar names and quotes. An entry that is only
  /// a genus ("Adiantum") agrees with any species of that genus.
  static bool sameSpecies(String? a, String? b) {
    List<String> words(String? v) => (v ?? '')
        .toLowerCase()
        .replaceAll(RegExp('[\'\u2018\u2019\u201C\u201D"]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final x = words(a), y = words(b);
    if (x.isEmpty || y.isEmpty || x[0] != y[0]) return false;
    if (x.length == 1 || y.length == 1) return true;
    return x[1] == y[1];
  }

  /// When the species is in the bundled care guide, its watering, feeding and light replace the
  /// AI's numbers, which varied a lot between scans of the same plant.
  static ScanRecord applyCareGuide(ScanRecord rec) {
    if (!rec.isPlant) return rec;
    final e = CareGuide.instance.lookupLatin(rec.latinName);
    if (e == null) return rec;
    return rec.copyWith(
      waterDays: e.waterDays,
      fertilizeDays: e.feedDays ?? rec.fertilizeDays,
      light: switch (e.light) {
        CareLight.brightIndirect => 'Bright indirect',
        CareLight.medium => 'Medium',
        CareLight.low => 'Low',
        CareLight.direct => 'Direct sun',
      },
    );
  }

  /// In a health check on a saved plant the name and species are known, so they come from the
  /// plant itself, not from the AI (which in some languages named the plant in the photo instead).
  static ScanRecord applyKnownPlant(ScanRecord rec, String? plantName, String? plantSpecies) {
    final name = plantName?.trim() ?? '';
    if (name.isEmpty || !rec.isPlant) return rec;
    final sp = plantSpecies?.trim() ?? '';
    return rec.copyWith(commonName: name, latinName: sp.isEmpty ? null : sp);
  }

  /// Removes the last non-empty line, which is the one a cut-off answer ends in.
  static String dropUnfinishedLine(String text) {
    final lines = text.trimRight().split('\n');
    if (lines.length > 1) lines.removeLast();
    return lines.join('\n');
  }

  static int? _days(String v, int min, int max) {
    final m = RegExp(r'\d+').firstMatch(v);
    if (m == null) return null;
    final n = int.tryParse(m.group(0)!);
    if (n == null) return null;
    return n.clamp(min, max);
  }

  static ScanHealth _health(String v) {
    final s = v.toLowerCase();
    if (s.contains('healthy') && !s.contains('un')) return ScanHealth.healthy;
    if (s.contains('watch') || s.contains('minor') || s.contains('eye')) {
      return ScanHealth.watch;
    }
    return ScanHealth.attention;
  }

  static String _clean(String v) {
    final s = v.trim();
    final low = s.toLowerCase();
    if (low == 'none' || low == 'n/a' || low == 'unknown' || low == '-') return '';
    return s;
  }

  /// Turns the AI's formatted answer into a [ScanRecord]. Tolerates markdown
  /// bold, extra spaces and missing lines.
  static ScanRecord parse(
    String raw, {
    required String id,
    required String imagePath,
    String? plantId,
    bool incomplete = false,
  }) {
    final values = <String, String>{};
    final treatment = <String>[];
    final prevention = <String>[];
    String? section;

    final bullet = RegExp(r'^(-|\u2022|\d+[.)])\s*');
    final lines = raw
        .replaceAll('**', '')
        .replaceAll('#', '')
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty);

    for (final line in lines) {
      if (bullet.hasMatch(line)) {
        final item = line.replaceFirst(bullet, '').trim();
        if (item.isEmpty) continue;
        if (section == 'treatment') treatment.add(item);
        if (section == 'prevention') prevention.add(item);
        continue;
      }
      final idx = line.indexOf(':');
      if (idx <= 0) continue;
      final key = line.substring(0, idx).trim().toUpperCase().replaceAll(' ', '_');
      final value = line.substring(idx + 1).trim();
      if (key == 'TREATMENT') {
        section = 'treatment';
        if (value.isNotEmpty) treatment.add(value);
      } else if (key == 'PREVENTION') {
        section = 'prevention';
        if (value.isNotEmpty) prevention.add(value);
      } else {
        section = null;
        values[key] = value;
      }
    }

    final isPlant = !(values['IS_PLANT'] ?? 'yes').toLowerCase().startsWith('n');
    final name = _clean(values['SPECIES'] ?? '');
    final latin = latinOnly(_clean(values['LATIN'] ?? ''));
    final issue = _clean(values['ISSUE'] ?? '');
    final health = _health(values['HEALTH'] ?? 'healthy');

    return ScanRecord(
      id: id,
      plantId: plantId,
      imagePath: imagePath,
      createdAt: DateTime.now(),
      isPlant: isPlant,
      commonName: name.isEmpty ? ScanRecord.unknownName : name,
      latinName: latin.isEmpty ? null : latin,
      confidence: _clean(values['CONFIDENCE'] ?? '').isEmpty
          ? 'Medium'
          : _clean(values['CONFIDENCE'] ?? ''),
      health: health,
      issue: issue,
      severity: _clean(values['SEVERITY'] ?? '').isEmpty
          ? 'None'
          : _clean(values['SEVERITY'] ?? ''),
      summary: values['SUMMARY'] ?? '',
      treatment: treatment,
      prevention: prevention,
      waterDays: _days(values['WATER_DAYS'] ?? '', 1, 60),
      fertilizeDays: _days(values['FERTILIZE_DAYS'] ?? '', 7, 180),
      light: _clean(values['LIGHT'] ?? '').isEmpty
          ? null
          : _clean(values['LIGHT'] ?? ''),
      incomplete: incomplete,
    );
  }
}
