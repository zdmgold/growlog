import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:growlog/l10n/app_localizations.dart';
import 'package:growlog/l10n/l10n_ext.dart';
import 'package:growlog/services/ai/ai_client.dart';
import 'package:growlog/services/ai/ai_settings.dart';

const _langs = ['en', 'es', 'fr', 'de', 'pt', 'ar', 'hi', 'ja', 'ko', 'zh', 'he'];

Future<AiException> _errFor(int code, [String body = '{}']) async {
  try {
    await AiHttp.send(() async => http.Response(body, code));
  } on AiException catch (e) {
    return e;
  }
  throw StateError('expected an AiException for $code');
}

void main() {
  test('HTTP statuses map to error kinds', () async {
    expect((await _errFor(401)).kind, AiErrorKind.keyRejected);
    expect((await _errFor(403)).kind, AiErrorKind.keyRejected);
    expect((await _errFor(429)).kind, AiErrorKind.quota);
    expect((await _errFor(503)).kind, AiErrorKind.busy);
    expect((await _errFor(500)).kind, AiErrorKind.busy);
    final other = await _errFor(418);
    expect(other.kind, AiErrorKind.other);
    expect(other.status, 418);
  });

  test('the provider wording is kept for the log but never shown', () async {
    const raw = '{"error":{"message":"This model is currently experiencing high demand."}}';
    final e = await _errFor(503, raw);
    expect(e.detail, contains('high demand'));
    final l = await AppLocalizations.delegate.load(const Locale('de'));
    final shown = e.localized(l);
    expect(shown.contains('high demand'), isFalse);
    expect(shown, l.aiErrBusy);
  });

  test('every error kind has a non-empty message in every language', () async {
    for (final code in _langs) {
      final l = await AppLocalizations.delegate.load(Locale(code));
      for (final k in AiErrorKind.values) {
        final msg = AiException('x', status: 418, kind: k).localized(l);
        expect(msg.trim().isNotEmpty, isTrue, reason: '$code $k');
        expect(msg.contains('{'), isFalse, reason: '$code $k has an unfilled placeholder');
      }
      expect(AiException('x', status: 418).localized(l).contains('418'), isTrue, reason: code);
    }
  });

  test('Connect keeps the most useful error when several models fail', () {
    const quota = AiException('q', status: 429, kind: AiErrorKind.quota);
    const net = AiException('n', kind: AiErrorKind.network);
    const busy = AiException('b', status: 503, kind: AiErrorKind.busy);
    expect(AiSettings.moreUseful(null, net), net);
    expect(AiSettings.moreUseful(quota, net), quota);
    expect(AiSettings.moreUseful(net, quota), quota);
    expect(AiSettings.moreUseful(busy, net), busy);
    expect(AiSettings.moreUseful(net, busy), busy);
  });
}
