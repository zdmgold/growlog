import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum CareLight { brightIndirect, medium, low, direct }

/// General starting points for one species. They are guidance for typical indoor
/// conditions, not exact rules: the plant page lets the person change them.
class CareEntry {
  final String species;
  final String common;

  /// Common names by language code (es, fr, ...). Missing languages fall back
  /// to the English [common] name.
  final Map<String, String> names;
  final CareLight light;
  final int waterDays;

  /// Null when the plant should not be fed on a schedule.
  final int? feedDays;

  const CareEntry({
    required this.species,
    required this.common,
    this.names = const {},
    required this.light,
    required this.waterDays,
    required this.feedDays,
  });

  /// The common name in [lang], or the English one when none is known.
  String commonIn(String lang) {
    final n = names[lang];
    return (n == null || n.isEmpty) ? common : n;
  }

  factory CareEntry.fromJson(Map<String, dynamic> j,
      {Map<String, String> names = const {}}) {
    final feed = (j['feedDays'] as num).toInt();
    return CareEntry(
      species: j['species'] as String,
      common: j['common'] as String,
      names: names,
      light: lightFromKey(j['light'] as String),
      waterDays: (j['waterDays'] as num).toInt(),
      feedDays: feed > 0 ? feed : null,
    );
  }
}

CareLight lightFromKey(String k) {
  switch (k) {
    case 'bright_indirect':
      return CareLight.brightIndirect;
    case 'medium':
      return CareLight.medium;
    case 'low':
      return CareLight.low;
    case 'direct':
      return CareLight.direct;
  }
  throw FormatException('Unknown light level: $k');
}

/// Bundled care guide for the species the offline model can identify.
class CareGuide {
  CareGuide._();
  static final CareGuide instance = CareGuide._();

  Map<String, CareEntry>? _byName;

  Future<void> load() async {
    if (_byName != null) return;
    try {
      final raw = await rootBundle.loadString('assets/care/care_guide.json');
      String? namesRaw;
      try {
        namesRaw = await rootBundle.loadString('assets/care/common_names.json');
      } catch (e) {
        debugPrint('CareGuide common names not loaded: $e');
      }
      _byName = parse(raw, namesRaw: namesRaw);
    } catch (e) {
      debugPrint('CareGuide.load failed: $e');
      _byName = {};
    }
  }

  /// [namesRaw] is the per-language common names file; without it every entry
  /// only has its English name.
  static Map<String, CareEntry> parse(String raw, {String? namesRaw}) {
    final j = jsonDecode(raw) as Map<String, dynamic>;
    final byLang = <String, Map<String, dynamic>>{};
    if (namesRaw != null) {
      final n = (jsonDecode(namesRaw) as Map<String, dynamic>)['names'] as Map<String, dynamic>;
      for (final e in n.entries) {
        byLang[e.key] = Map<String, dynamic>.from(e.value as Map);
      }
    }
    return {
      for (final p in (j['plants'] as List))
        (p as Map<String, dynamic>)['species'] as String: CareEntry.fromJson(p,
            names: {
              for (final l in byLang.entries)
                if (l.value[p['species']] is String)
                  l.key: l.value[p['species']] as String,
            }),
    };
  }

  CareEntry? lookup(String species) => _byName?[species];

  Iterable<CareEntry> get entries => _byName?.values ?? const [];

  /// Test hook: use these entries instead of loading the asset.
  @visibleForTesting
  void setEntriesForTest(Map<String, CareEntry>? entries) => _byName = entries;

  /// Finds the entry for a scientific name an AI returned: the full name, then genus and species
  /// without a cultivar ("Ficus lyrata 'Bambino'"), then a genus-only entry ("Adiantum").
  CareEntry? lookupLatin(String? latin) {
    final map = _byName;
    if (map == null || latin == null) return null;
    final words = latin
        .replaceAll(RegExp('[\'\u2018\u2019\u201C\u201D"]'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return null;
    final full = words.join(' ');
    if (map.containsKey(full)) return map[full];
    if (words.length >= 2) {
      final two = '${words[0]} ${words[1]}';
      if (map.containsKey(two)) return map[two];
    }
    return map[words[0]];
  }

  /// Species whose common or Latin name matches the typed text, best first.
  List<CareEntry> search(String query, {int limit = 5, String lang = 'en'}) =>
      searchIn(_byName?.values ?? const [], query, limit: limit, lang: lang);

  /// Names that start with the text rank above names that merely contain it.
  /// Needs at least two characters so one stray letter does not list everything.
  static List<CareEntry> searchIn(Iterable<CareEntry> entries, String query,
      {int limit = 5, String lang = 'en'}) {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return const [];
    final starts = <CareEntry>[];
    final contains = <CareEntry>[];
    for (final e in entries) {
      final names = {
        e.common.toLowerCase(),
        e.commonIn(lang).toLowerCase(),
        e.species.toLowerCase(),
      };
      if (names.any((n) => n.startsWith(q) || n.split(' ').any((w) => w.startsWith(q)))) {
        starts.add(e);
      } else if (names.any((n) => n.contains(q))) {
        contains.add(e);
      }
    }
    return [...starts, ...contains].take(limit).toList();
  }
}
