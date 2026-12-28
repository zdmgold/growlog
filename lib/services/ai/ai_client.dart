import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'ai_providers.dart';

/// What went wrong, so screens can show a message in the app language.
enum AiErrorKind {
  noKey,
  noVision,
  pasteKey,
  noModels,
  keyRejected,
  quota,
  busy,
  timeout,
  network,
  empty,
  cutOff,
  other,
}

class AiException implements Exception {
  /// English text for logs and tests. Screens show a localized message for [kind].
  final String message;
  final int? status;
  final AiErrorKind kind;

  /// The provider's own wording, kept for the log only.
  final String? detail;
  const AiException(this.message, {this.status, this.kind = AiErrorKind.other, this.detail});

  bool get isAuth => status == 401 || status == 403;

  @override
  String toString() => message;
}

class AiMessage {
  /// 'user' or 'assistant'.
  final String role;
  final String text;
  const AiMessage(this.role, this.text);
}

/// A model the provider offers, with an optional hint about image input.
class AiModel {
  final String id;
  final DateTime? created;
  final bool? imageInput;
  const AiModel(this.id, {this.created, this.imageInput});
}

const _timeout = Duration(seconds: 60);

/// Talks to one provider with one key. Never logs or returns the key.
class AiClient {
  final AiProvider provider;
  final String apiKey;
  final String model;

  AiClient({
    required this.provider,
    required this.apiKey,
    required this.model,
  });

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
    _callTimeout = timeout ?? _timeout;
    final wanted = _temperatureRejected ? null : temperature;
    try {
      return await sendRequest(system, messages, image, imageMime, maxTokens, wanted);
    } on AiException catch (e) {
      final cap = replyCapFrom(e);
      if (provider.format == ApiFormat.openai && cap != null && _replyCaps[_capKey] != cap) {
        // The key allows fewer reply tokens a minute than the provider assumes when no
        // limit is sent. Ask again with one, and keep sending it for this model.
        debugPrint('Provider ${provider.id} needs a reply limit of $cap.');
        _replyCaps[_capKey] = cap;
        return sendRequest(system, messages, image, imageMime, maxTokens, wanted);
      }
      final text = '${e.detail ?? ''} ${e.message}'.toLowerCase();
      if (wanted != null && e.status == 400 && text.contains('temperature')) {
        // Some models refuse a temperature. Ask again without it, and remember that.
        debugPrint('Provider ${provider.id} rejected temperature; asking again without it.');
        _temperatureRejected = true;
        return sendRequest(system, messages, image, imageMime, maxTokens, null);
      }
      rethrow;
    }
  }

  bool _temperatureRejected = false;

  static final Map<String, int> _replyCaps = {};
  String get _capKey => '${provider.id}/$model';

  /// The reply limit sent for this model, once a provider has asked for one.
  int? get replyCap => _replyCaps[_capKey];

  /// Reads "output tokens per minute (OTPM): Limit 1000, Requested 2048" and returns a
  /// limit safely under it, or null when the error is about something else.
  @visibleForTesting
  static int? replyCapFrom(AiException e) {
    if (e.status != 429 && e.status != 413) return null;
    final m = RegExp(r'output tokens per minute[^:]*:\s*limit\s+(\d+),\s*requested\s+\d+',
            caseSensitive: false)
        .firstMatch(e.detail ?? e.message);
    return m == null ? null : int.parse(m.group(1)!) * 3 ~/ 4;
  }

  /// How long the request in progress may take. Scans allow longer than the Connect test.
  Duration _callTimeout = _timeout;

  /// Sends one request in the provider's own format. Tests replace this.
  @visibleForTesting
  Future<String> sendRequest(
    String? system,
    List<AiMessage> messages,
    Uint8List? image,
    String imageMime,
    int maxTokens,
    double? temperature,
  ) {
    switch (provider.format) {
      case ApiFormat.anthropic:
        return _anthropic(system, messages, image, imageMime, maxTokens,
            temperatureFor(provider, temperature));
      case ApiFormat.gemini:
        return _gemini(system, messages, image, imageMime, maxTokens,
            temperatureFor(provider, temperature));
      case ApiFormat.openai:
        return _openai(system, messages, image, imageMime, temperatureFor(provider, temperature));
    }
  }

  /// The temperature a provider may be sent. Anthropic's newer models and OpenAI's reasoning
  /// models refuse a custom temperature, so those two never get one. Everyone else gets the
  /// value, and a provider that still refuses it is handled by the retry in [complete].
  @visibleForTesting
  static double? temperatureFor(AiProvider provider, double? wanted) {
    if (provider.id == 'anthropic' || provider.id == 'openai') return null;
    return wanted;
  }

  /// One line per call so cap sizing comes from measurement. Never includes the key.
  /// True when the last answer stopped because the output cap was reached, so the text
  /// may end mid-sentence. Callers decide what to do with the partial text.
  bool lastWasTruncated = false;

  void _logUsage(String finish, Object? output, Object? thoughts, int? cap) {
    debugPrint('AI usage provider=${provider.id} model=$model finish=$finish '
        'output=${output ?? '?'} thoughts=${thoughts ?? '?'} cap=${cap ?? 'none'}');
  }

  // ---- Anthropic ----------------------------------------------------------

  Future<String> _anthropic(
    String? system,
    List<AiMessage> messages,
    Uint8List? image,
    String mime,
    int maxTokens,
    double? temperature,
  ) async {
    final msgs = <Map<String, dynamic>>[];
    for (var i = 0; i < messages.length; i++) {
      final m = messages[i];
      final isLastUser = i == messages.length - 1 && m.role == 'user';
      if (isLastUser && image != null) {
        msgs.add({
          'role': 'user',
          'content': [
            {
              'type': 'image',
              'source': {
                'type': 'base64',
                'media_type': mime,
                'data': base64Encode(image),
              },
            },
            {'type': 'text', 'text': m.text},
          ],
        });
      } else {
        msgs.add({'role': m.role, 'content': m.text});
      }
    }
    final body = {
      'model': model,
      'max_tokens': maxTokens,
      if (temperature != null) 'temperature': temperature,
      if (system != null && system.isNotEmpty) 'system': system,
      'messages': msgs,
    };
    final json = await _post(
      Uri.parse('${provider.baseUrl}/v1/messages'),
      {
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
        'content-type': 'application/json',
      },
      body,
    );
    final usage = json['usage'];
    final stop = json['stop_reason']?.toString() ?? '';
    _logUsage(stop, usage is Map ? usage['output_tokens'] : null, 0, maxTokens);
    lastWasTruncated = stop == 'max_tokens';
    final content = json['content'];
    if (content is List) {
      final text = content
          .whereType<Map>()
          .where((b) => b['type'] == 'text')
          .map((b) => b['text']?.toString() ?? '')
          .join('\n')
          .trim();
      if (text.isNotEmpty) return text;
    }
    throw const AiException('The AI returned an empty answer.', kind: AiErrorKind.empty);
  }

  // ---- Gemini -------------------------------------------------------------

  Future<String> _gemini(
    String? system,
    List<AiMessage> messages,
    Uint8List? image,
    String mime,
    int maxTokens,
    double? temperature,
  ) async {
    final contents = <Map<String, dynamic>>[];
    for (var i = 0; i < messages.length; i++) {
      final m = messages[i];
      final isLastUser = i == messages.length - 1 && m.role == 'user';
      final parts = <Map<String, dynamic>>[
        {'text': m.text},
        if (isLastUser && image != null)
          {
            'inlineData': {'mimeType': mime, 'data': base64Encode(image)},
          },
      ];
      contents.add({
        'role': m.role == 'assistant' ? 'model' : 'user',
        'parts': parts,
      });
    }
    final body = {
      if (system != null && system.isNotEmpty)
        'systemInstruction': {
          'parts': [
            {'text': system},
          ],
        },
      'contents': contents,
      'generationConfig': {
        'maxOutputTokens': maxTokens,
        if (temperature != null) 'temperature': temperature,
      },
    };
    final json = await _post(
      Uri.parse('${provider.baseUrl}/v1beta/models/$model:generateContent'),
      {'x-goog-api-key': apiKey, 'content-type': 'application/json'},
      body,
    );
    final candidates = json['candidates'];
    final um = json['usageMetadata'];
    final finish = (candidates is List && candidates.isNotEmpty)
        ? ((candidates.first as Map)['finishReason']?.toString() ?? '')
        : '';
    _logUsage(finish, um is Map ? um['candidatesTokenCount'] : null,
        um is Map ? um['thoughtsTokenCount'] : null, maxTokens);
    lastWasTruncated = finish == 'MAX_TOKENS';
    if (candidates is List && candidates.isNotEmpty) {
      final parts = (candidates.first as Map)['content']?['parts'];
      if (parts is List) {
        final text = parts
            .whereType<Map>()
            .map((p) => p['text']?.toString() ?? '')
            .join('')
            .trim();
        if (text.isNotEmpty) return text;
      }
    }
    String why = '';
    if (candidates is List && candidates.isNotEmpty) {
      why = (candidates.first as Map)['finishReason']?.toString() ?? '';
    } else {
      final fb = json['promptFeedback'];
      if (fb is Map) why = fb['blockReason']?.toString() ?? '';
    }
    throw AiException(
        why.isEmpty ? 'The AI returned an empty answer.' : 'The AI returned an empty answer ($why).',
        kind: AiErrorKind.empty,
        detail: why);
  }

  // ---- OpenAI-style (OpenAI, xAI, Mistral, Groq, OpenRouter, Cerebras) -----

  Future<String> _openai(
    String? system,
    List<AiMessage> messages,
    Uint8List? image,
    String mime,
    double? temperature,
  ) async {
    final msgs = <Map<String, dynamic>>[];
    if (system != null && system.isNotEmpty) {
      msgs.add({'role': 'system', 'content': system});
    }
    for (var i = 0; i < messages.length; i++) {
      final m = messages[i];
      final isLastUser = i == messages.length - 1 && m.role == 'user';
      if (isLastUser && image != null) {
        msgs.add({
          'role': 'user',
          'content': [
            {'type': 'text', 'text': m.text},
            {
              'type': 'image_url',
              'image_url': {'url': 'data:$mime;base64,${base64Encode(image)}'},
            },
          ],
        });
      } else {
        msgs.add({'role': m.role, 'content': m.text});
      }
    }
    final json = await _post(
      Uri.parse('${provider.baseUrl}/chat/completions'),
      {
        'Authorization': 'Bearer $apiKey',
        'content-type': 'application/json',
      },
      {
        'model': model,
        'messages': msgs,
        if (replyCap != null) 'max_completion_tokens': replyCap,
        // OpenAI's newer reasoning models reject a temperature, so it is not sent there.
        if (temperature != null && provider.id != 'openai') 'temperature': temperature,
      },
    );
    final choices = json['choices'];
    final u = json['usage'];
    final fin = (choices is List && choices.isNotEmpty)
        ? ((choices.first as Map)['finish_reason']?.toString() ?? '')
        : '';
    final det = u is Map ? u['completion_tokens_details'] : null;
    _logUsage(fin, u is Map ? u['completion_tokens'] : null,
        det is Map ? det['reasoning_tokens'] : null, null);
    lastWasTruncated = fin == 'length';
    if (choices is List && choices.isNotEmpty) {
      final content = (choices.first as Map)['message']?['content'];
      if (content is String && content.trim().isNotEmpty) return content.trim();
      if (content is List) {
        final text = content
            .whereType<Map>()
            .map((p) => p['text']?.toString() ?? '')
            .join('')
            .trim();
        if (text.isNotEmpty) return text;
      }
    }
    throw const AiException('The AI returned an empty answer.', kind: AiErrorKind.empty);
  }

  // ---- Shared HTTP ----------------------------------------------------------

  Future<Map<String, dynamic>> _post(
    Uri url,
    Map<String, String> headers,
    Map<String, dynamic> body,
  ) async {
    return AiHttp.send(
      () => http.post(url, headers: headers, body: jsonEncode(body)),
      timeout: _callTimeout,
    );
  }

  // ---- Model discovery --------------------------------------------------------

  static Future<List<AiModel>> listModels(AiProvider p, String key) async {
    switch (p.format) {
      case ApiFormat.anthropic:
        final json = await AiHttp.send(
          () => http.get(
            Uri.parse('${p.baseUrl}/v1/models?limit=100'),
            headers: {'x-api-key': key, 'anthropic-version': '2023-06-01'},
          ),
        );
        return _readModels(json['data'], idKey: 'id');
      case ApiFormat.gemini:
        final json = await AiHttp.send(
          () => http.get(
            Uri.parse('${p.baseUrl}/v1beta/models?pageSize=200'),
            headers: {'x-goog-api-key': key},
          ),
        );
        final raw = json['models'];
        final out = <AiModel>[];
        if (raw is List) {
          for (final m in raw.whereType<Map>()) {
            final methods = m['supportedGenerationMethods'];
            final name = m['name']?.toString() ?? '';
            if (methods is List && methods.contains('generateContent')) {
              out.add(AiModel(name.replaceFirst('models/', '')));
            }
          }
        }
        return out;
      case ApiFormat.openai:
        final json = await AiHttp.send(
          () => http.get(
            Uri.parse('${p.baseUrl}/models'),
            headers: {'Authorization': 'Bearer $key'},
          ),
        );
        return _readModels(json['data'], idKey: 'id');
    }
  }

  static List<AiModel> _readModels(dynamic raw, {required String idKey}) {
    final out = <AiModel>[];
    if (raw is! List) return out;
    for (final m in raw.whereType<Map>()) {
      final id = m[idKey]?.toString();
      if (id == null || id.isEmpty) continue;
      DateTime? created;
      final c = m['created'] ?? m['created_at'];
      if (c is int) {
        created = DateTime.fromMillisecondsSinceEpoch(c * 1000, isUtc: true);
      } else if (c is String) {
        created = DateTime.tryParse(c);
      }
      bool? image;
      final modalities = m['architecture'] is Map
          ? (m['architecture'] as Map)['input_modalities']
          : null;
      if (modalities is List) image = modalities.contains('image');
      out.add(AiModel(id, created: created, imageInput: image));
    }
    return out;
  }
}

/// Sends a request and turns any failure into a plain-language [AiException].
class AiHttp {
  static Future<Map<String, dynamic>> send(
    Future<http.Response> Function() request, {
    Duration timeout = _timeout,
  }) async {
    http.Response res;
    try {
      res = await request().timeout(timeout);
    } on AiException {
      rethrow;
    } on TimeoutException {
      debugPrint('AI request timed out after ${timeout.inSeconds}s');
      throw const AiException(
        'The AI service took too long to answer.',
        kind: AiErrorKind.timeout,
      );
    } catch (e) {
      debugPrint('AI network error: ${e.runtimeType}: $e');
      throw const AiException(
        'Could not reach the AI service. Check your internet connection.',
        kind: AiErrorKind.network,
      );
    }
    Map<String, dynamic> json = {};
    try {
      final decoded = jsonDecode(utf8.decode(res.bodyBytes));
      if (decoded is Map<String, dynamic>) json = decoded;
    } catch (_) {}
    if (res.statusCode >= 200 && res.statusCode < 300) return json;

    final detail = _errorDetail(json);
    switch (res.statusCode) {
      case 401:
      case 403:
        debugPrint('AI error status=${res.statusCode} detail=$detail');
        throw AiException('That key was not accepted. $detail'.trim(),
            status: res.statusCode, kind: AiErrorKind.keyRejected, detail: detail);
      case 429:
        debugPrint('AI error status=429 detail=$detail');
        throw AiException(
            'Rate limit or quota reached for this key. $detail'.trim(),
            status: 429, kind: AiErrorKind.quota, detail: detail);
      default:
        debugPrint('AI error status=${res.statusCode} detail=$detail');
        const busy = {500, 502, 503, 504, 529};
        throw AiException(
          detail.isEmpty ? 'The AI service returned an error (${res.statusCode}).' : detail,
          status: res.statusCode,
          kind: busy.contains(res.statusCode) ? AiErrorKind.busy : AiErrorKind.other,
          detail: detail,
        );
    }
  }

  static String _errorDetail(Map<String, dynamic> json) {
    final e = json['error'];
    if (e is Map && e['message'] != null) return e['message'].toString();
    if (e is String) return e;
    if (json['message'] != null) return json['message'].toString();
    return '';
  }
}
