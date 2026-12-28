import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'ai_client.dart';
import 'ai_providers.dart';

class ConnectResult {
  final List<String> candidates;
  final String model;
  final bool vision;
  const ConnectResult({
    required this.candidates,
    required this.model,
    required this.vision,
  });
}

/// Where API keys are kept. The real store is the phone's encrypted storage.
abstract class AiKeyStore {
  Future<String?> read(String providerId);
  Future<void> write(String providerId, String key);
  Future<void> delete(String providerId);
}

class SecureAiKeyStore implements AiKeyStore {
  static const _secure = FlutterSecureStorage();
  @override
  Future<String?> read(String id) => _secure.read(key: 'ai_key_$id');
  @override
  Future<void> write(String id, String key) => _secure.write(key: 'ai_key_$id', value: key);
  @override
  Future<void> delete(String id) => _secure.delete(key: 'ai_key_$id');
}

@visibleForTesting
class MemoryAiKeyStore implements AiKeyStore {
  final Map<String, String> data = {};
  @override
  Future<String?> read(String id) async => data[id];
  @override
  Future<void> write(String id, String key) async => data[id] = key;
  @override
  Future<void> delete(String id) async => data.remove(id);
}

/// One saved provider: its key and what the connect test found for it.
class _SavedProvider {
  final String key;
  String? model;
  bool vision;
  List<String> candidates;
  _SavedProvider(this.key, {this.model, this.vision = false, this.candidates = const []});
}

/// The user's providers and keys. Every connected provider stays saved, with its own key,
/// model, vision flag and model list; one of them is active. Keys live in encrypted storage
/// on the phone and are only ever sent to the provider they belong to.
class AiSettings extends ChangeNotifier {
  AiSettings._(this._store);
  static final AiSettings instance = AiSettings._(SecureAiKeyStore());

  @visibleForTesting
  AiSettings.test(AiKeyStore store) : _store = store;

  final AiKeyStore _store;

  static const _kProvider = 'ai_provider';
  // Older versions kept a single model and vision flag for the active provider.
  static const _kLegacyModel = 'ai_model';
  static const _kLegacyVision = 'ai_vision';
  static String _kModel(String id) => 'ai_model_$id';
  static String _kVision(String id) => 'ai_vision_$id';
  static String _kCandidates(String id) => 'ai_cands_$id';

  final Map<String, _SavedProvider> _saved = {};
  String? _providerId;

  _SavedProvider? get _active => _providerId == null ? null : _saved[_providerId];

  AiProvider? get provider => providerById(_providerId);
  String? get model => _active?.model;
  bool get supportsVision => _active?.vision ?? false;
  List<String> get candidates => _active?.candidates ?? const [];
  bool get isConfigured {
    final a = _active;
    return provider != null && a != null && a.key.isNotEmpty && (a.model?.isNotEmpty ?? false);
  }

  /// A key is stored for this provider, active or not.
  bool hasSavedKey(String id) => _saved.containsKey(id);

  /// This provider is the one in use.
  bool isActive(String id) => _providerId == id && isConfigured;

  AiClient? get client {
    final p = provider;
    final a = _active;
    if (!isConfigured || p == null || a == null) return null;
    return AiClient(provider: p, apiKey: a.key, model: a.model!);
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final activeId = prefs.getString(_kProvider);
      _saved.clear();
      for (final p in aiProviders) {
        final key = await _store.read(p.id);
        if (key == null || key.isEmpty) continue;
        final legacy = p.id == activeId;
        _saved[p.id] = _SavedProvider(
          key,
          model: prefs.getString(_kModel(p.id)) ?? (legacy ? prefs.getString(_kLegacyModel) : null),
          vision: prefs.getBool(_kVision(p.id)) ??
              (legacy ? (prefs.getBool(_kLegacyVision) ?? false) : false),
          candidates: prefs.getStringList(_kCandidates(p.id)) ?? const [],
        );
      }
      _providerId = (activeId != null && _saved.containsKey(activeId)) ? activeId : null;
    } catch (e) {
      debugPrint('AiSettings.load error: $e');
    }
    notifyListeners();
  }

  /// Validates the key, finds a model that works, and saves everything.
  Future<ConnectResult> connect(
    AiProvider p,
    String rawKey, {
    void Function(String status)? onStatus,
  }) async {
    final key = rawKey.trim();
    if (key.isEmpty) throw const AiException('Paste your key first.', kind: AiErrorKind.pasteKey);

    onStatus?.call('Checking your key…');
    final models = await AiClient.listModels(p, key);
    final ranked = rankModels(p, models);
    if (ranked.isEmpty) {
      throw const AiException('This key has no usable models.', kind: AiErrorKind.noModels);
    }

    final testImage = _testJpeg();
    String? working;
    var vision = false;
    AiException? lastError;

    for (final id in ranked) {
      onStatus?.call('Testing $id…');
      try {
        await AiClient(provider: p, apiKey: key, model: id).complete(
          messages: const [AiMessage('user', 'Reply with the single word OK.')],
          image: testImage,
          maxTokens: 512, // thinking models spend output tokens on reasoning; 20 left an empty answer
        );
        working = id;
        vision = true;
        break;
      } on AiException catch (e) {
        if (e.isAuth) rethrow;
        lastError = moreUseful(lastError, e);
      }
    }

    if (working == null) {
      onStatus?.call('Checking text-only access…');
      try {
        await AiClient(provider: p, apiKey: key, model: ranked.first).complete(
          messages: const [AiMessage('user', 'Reply with the single word OK.')],
          maxTokens: 512, // thinking models spend output tokens on reasoning; 20 left an empty answer
        );
        working = ranked.first;
      } on AiException catch (e) {
        throw moreUseful(lastError, e);
      }
    }

    await _save(p, key, working, vision, ranked);
    return ConnectResult(candidates: ranked, model: working, vision: vision);
  }

  /// When several models fail, keep the error that tells the person the most. A timeout after
  /// a quota answer must not turn into "check your internet connection".
  static AiException moreUseful(AiException? current, AiException next) {
    int rank(AiException e) {
      switch (e.kind) {
        case AiErrorKind.keyRejected:
          return 0;
        case AiErrorKind.quota:
          return 1;
        case AiErrorKind.busy:
        case AiErrorKind.timeout:
          return 2;
        case AiErrorKind.empty:
          return 3;
        case AiErrorKind.network:
          return 5;
        default:
          return 4;
      }
    }

    return current == null || rank(next) < rank(current) ? next : current;
  }

  Future<void> _save(
    AiProvider p,
    String key,
    String model,
    bool vision,
    List<String> candidates,
  ) async {
    _saved[p.id] = _SavedProvider(key, model: model, vision: vision, candidates: candidates);
    _providerId = p.id;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kProvider, p.id);
      await prefs.setString(_kModel(p.id), model);
      await prefs.setBool(_kVision(p.id), vision);
      await prefs.setStringList(_kCandidates(p.id), candidates);
      await _store.write(p.id, key);
    } catch (e) {
      debugPrint('AiSettings._save error: $e');
    }
    notifyListeners();
  }

  @visibleForTesting
  Future<void> saveForTest(
          AiProvider p, String key, String model, bool vision, List<String> candidates) =>
      _save(p, key, model, vision, candidates);

  /// Makes a saved provider the active one with its stored model. No test call is made, so no
  /// requests are spent. Returns false when the key is saved but its model was never recorded
  /// (kept by an older version); use [connectSaved] for that.
  Future<bool> useProvider(String id) async {
    final s = _saved[id];
    if (s == null || (s.model?.isEmpty ?? true)) return false;
    _providerId = id;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kProvider, id);
    } catch (e) {
      debugPrint('AiSettings.useProvider error: $e');
    }
    notifyListeners();
    return true;
  }

  /// Runs the key test with an already saved key, so it need not be pasted again.
  Future<ConnectResult> connectSaved(
    AiProvider p, {
    void Function(String status)? onStatus,
  }) {
    final s = _saved[p.id];
    if (s == null) {
      throw const AiException('Paste your key first.', kind: AiErrorKind.pasteKey);
    }
    return connect(p, s.key, onStatus: onStatus);
  }

  Future<void> selectModel(String model) async {
    final id = _providerId;
    final s = id == null ? null : _saved[id];
    if (id == null || s == null) return;
    s.model = model;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kModel(id), model);
    } catch (e) {
      debugPrint('AiSettings.selectModel error: $e');
    }
    // Another model may or may not read photos, so ask it.
    final p = provider;
    if (p == null) return;
    final sees = await visionCheck(p, s.key, model);
    if (sees == null || s.model != model) return;
    s.vision = sees;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kVision(id), sees);
    } catch (e) {
      debugPrint('AiSettings.selectModel error: $e');
    }
  }

  /// True or false when the model did or did not accept a picture; null when the answer
  /// says nothing about that (no connection, quota).
  @visibleForTesting
  Future<bool?> Function(AiProvider, String key, String model) visionCheck = _checkVision;

  static Future<bool?> _checkVision(AiProvider p, String key, String model) async {
    try {
      await AiClient(provider: p, apiKey: key, model: model).complete(
        messages: const [AiMessage('user', 'Reply with the single word OK.')],
        image: _testJpeg(),
        maxTokens: 512,
      );
      return true;
    } on AiException catch (e) {
      return e.status == 400 ? false : null;
    }
  }

  /// Deletes one provider's key and what was stored for it. If it was the active one, no
  /// provider is active afterwards; the app never switches to another on its own.
  Future<void> removeKey(String id) async {
    final wasActive = _providerId == id;
    _saved.remove(id);
    if (wasActive) _providerId = null;
    notifyListeners(); // the screen updates at once; storage is cleaned up below
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_kModel(id));
      await prefs.remove(_kVision(id));
      await prefs.remove(_kCandidates(id));
      if (wasActive) {
        await prefs.remove(_kProvider);
        await prefs.remove(_kLegacyModel);
        await prefs.remove(_kLegacyVision);
      }
      await _store.delete(id);
    } catch (e) {
      debugPrint('AiSettings.removeKey error: $e');
    }
    notifyListeners();
  }

  /// Removes the active provider's key.
  Future<void> disconnect() async {
    final id = _providerId;
    if (id != null) await removeKey(id);
  }

  static Uint8List _testJpeg() {
    final image = img.Image(width: 64, height: 64);
    img.fill(image, color: img.ColorRgb8(46, 125, 79));
    return Uint8List.fromList(img.encodeJpg(image, quality: 80));
  }
}

/// Orders a provider's models so likely vision-capable, current ones come
/// first. This is a heuristic; the connect step tests each candidate for real.
@visibleForTesting
List<String> rankModels(AiProvider p, List<AiModel> models) {
  final bad = RegExp(
    r'embed|tts|whisper|transcribe|audio|realtime|moderation|imagen|veo|dall|guard|rerank|ocr|imagine|image-gen|search|gpt-3\.5-turbo-instruct|codex',
    caseSensitive: false,
  );
  final list = models.where((m) => !bad.hasMatch(m.id)).toList();

  int score(AiModel m) {
    final id = m.id.toLowerCase();
    var s = 0;
    if (m.imageInput == true) s += 50;
    if (m.imageInput == false) s -= 50;
    switch (p.id) {
      case 'anthropic':
        if (id.contains('sonnet')) s += 30;
        if (id.contains('haiku')) s += 20;
        if (id.contains('opus')) s += 10;
        break;
      case 'gemini':
        if (!id.contains('gemini')) s -= 40;
        if (id.contains('flash')) s += 30;
        if (id.contains('lite')) s -= 5;
        if (id.contains('pro')) s += 15;
        if (id.contains('preview') || id.contains('exp')) s -= 10;
        break;
      case 'openai':
        if (id.startsWith('gpt-')) s += 20;
        if (id.contains('mini')) s += 15;
        if (id.contains('nano')) s += 5;
        break;
      case 'xai':
        if (id.contains('grok')) s += 20;
        if (id.contains('grok-4')) s += 10;
        if (id.contains('vision')) s += 10;
        if (id.contains('fast')) s += 5;
        break;
      case 'mistral':
        if (id.contains('pixtral')) s += 30;
        if (id.contains('medium')) s += 20;
        if (id.contains('small')) s += 15;
        if (id.contains('large')) s += 10;
        break;
      case 'groq':
        if (id.contains('scout') || id.contains('maverick')) s += 30;
        if (id.contains('llama-4')) s += 25;
        if (id.contains('qwen3.8')) s += 60;
        if (id.contains('vision')) s += 20;
        break;
      case 'openrouter':
        if (id.endsWith(':free')) s += 10;
        break;
      case 'cerebras':
        if (id.contains('qwen-3.8') ||
            id.contains('qwen3.8') ||
            id.contains('gemma-4')) {
          s += 35;
        }
        break;
    }
    return s;
  }

  list.sort((a, b) {
    final c = score(b).compareTo(score(a));
    if (c != 0) return c;
    final ta = a.created?.millisecondsSinceEpoch ?? 0;
    final tb = b.created?.millisecondsSinceEpoch ?? 0;
    if (tb != ta) return tb.compareTo(ta);
    return b.id.compareTo(a.id);
  });
  return list.take(4).map((m) => m.id).toList();
}
