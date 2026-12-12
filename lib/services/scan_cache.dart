import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers the AI's raw answer for a photo, so scanning the same photo again with the same
/// provider, model and language costs no request and shows the same result.
///
/// Only the answer text is kept (parsed again on every use). At most [maxEntries] answers are
/// kept, each for at most [maxAge]. "Try again" and "Get details" skip the cache.
class ScanCache {
  static const _prefsKey = 'scan_cache_v1';
  static const _promptVersion = 'p1';
  static const maxEntries = 40;
  static const maxAge = Duration(days: 30);

  static String keyFor(
    Uint8List imageBytes, {
    required String provider,
    required String model,
    required String language,
    String? plantName,
    String? plantSpecies,
  }) {
    final hash = sha256.convert(imageBytes).toString();
    return [_promptVersion, hash, provider, model, language, plantName ?? '', plantSpecies ?? '']
        .join('|');
  }

  static Future<List<Map<String, dynamic>>> _read(SharedPreferences prefs) async {
    final s = prefs.getString(_prefsKey);
    if (s == null || s.isEmpty) return [];
    try {
      return (jsonDecode(s) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (_) {
      return [];
    }
  }

  static Future<String?> get(String key, {DateTime? now}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final t = (now ?? DateTime.now()).millisecondsSinceEpoch;
      for (final e in await _read(prefs)) {
        if (e['k'] == key && t - (e['t'] as int) <= maxAge.inMilliseconds) {
          return e['v'] as String;
        }
      }
    } catch (e) {
      debugPrint('ScanCache.get error: $e');
    }
    return null;
  }

  static Future<void> put(String key, String raw, {DateTime? now}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = await _read(prefs)..removeWhere((e) => e['k'] == key);
      list.add({'k': key, 'v': raw, 't': (now ?? DateTime.now()).millisecondsSinceEpoch});
      while (list.length > maxEntries) {
        list.removeAt(0);
      }
      await prefs.setString(_prefsKey, jsonEncode(list));
    } catch (e) {
      debugPrint('ScanCache.put error: $e');
    }
  }

  static Future<void> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_prefsKey);
    } catch (e) {
      debugPrint('ScanCache.clear error: $e');
    }
  }
}
