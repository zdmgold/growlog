import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:growlog/services/ai/ai_client.dart';
import 'package:growlog/services/ai/ai_settings.dart';

void main() {
  group('request timeout', () {
    test('a request that never answers ends as a timeout, not as "no internet"', () async {
      final never = Completer<http.Response>();
      await expectLater(
        AiHttp.send(() => never.future, timeout: const Duration(milliseconds: 50)),
        throwsA(isA<AiException>().having((e) => e.kind, 'kind', AiErrorKind.timeout)),
      );
    });

    test('another failure is still reported as a network problem', () async {
      await expectLater(
        AiHttp.send(() => Future<http.Response>.error(Exception('socket'))),
        throwsA(isA<AiException>().having((e) => e.kind, 'kind', AiErrorKind.network)),
      );
    });

    test('a slow answer inside the allowed time is returned', () async {
      final res = await AiHttp.send(
        () async {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return http.Response('{"ok": true}', 200);
        },
        timeout: const Duration(seconds: 2),
      );
      expect(res['ok'], true);
    });

    test('when several models fail, a quota answer outranks a timeout, and a timeout outranks no internet', () {
      const quota = AiException('q', kind: AiErrorKind.quota, status: 429);
      const timeout = AiException('t', kind: AiErrorKind.timeout);
      const network = AiException('n', kind: AiErrorKind.network);
      expect(AiSettings.moreUseful(network, timeout).kind, AiErrorKind.timeout);
      expect(AiSettings.moreUseful(timeout, network).kind, AiErrorKind.timeout);
      expect(AiSettings.moreUseful(timeout, quota).kind, AiErrorKind.quota);
    });
  });
}
