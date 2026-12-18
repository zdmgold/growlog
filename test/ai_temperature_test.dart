import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/ai/ai_client.dart';
import 'package:growlog/services/ai/ai_providers.dart';

/// Replaces the network: records the temperature of every request and can refuse it.
class ScriptedClient extends AiClient {
  final AiException? refuseTemperature;
  final List<double?> seen = [];
  ScriptedClient(String id, {this.refuseTemperature})
      : super(provider: providerById(id)!, apiKey: 'k', model: 'm');

  @override
  Future<String> sendRequest(String? system, List<AiMessage> messages, Uint8List? image,
      String imageMime, int maxTokens, double? temperature) async {
    seen.add(temperature);
    if (temperature != null && refuseTemperature != null) throw refuseTemperature!;
    return 'answer';
  }
}

Future<String> ask(ScriptedClient c) => c.complete(
      messages: [const AiMessage('user', 'hi')],
      temperature: 0.2,
    );

void main() {
  group('which providers get a temperature', () {
    test('Anthropic and OpenAI never do; the others do', () {
      for (final p in aiProviders) {
        final t = AiClient.temperatureFor(p, 0.2);
        if (p.id == 'anthropic' || p.id == 'openai') {
          expect(t, isNull, reason: p.id);
        } else {
          expect(t, 0.2, reason: p.id);
        }
      }
    });

    test('no temperature asked for means none sent', () {
      expect(AiClient.temperatureFor(providerById('groq')!, null), isNull);
    });
  });

  group('a provider that refuses the temperature', () {
    const refusal = AiException('Bad request',
        status: 400, detail: '`temperature` is deprecated for this model.');

    test('the request is repeated once without it, and the answer is returned', () async {
      final c = ScriptedClient('gemini', refuseTemperature: refusal);
      expect(await ask(c), 'answer');
      expect(c.seen, [0.2, null]);
    });

    test('the refusal is remembered, so later requests skip the first try', () async {
      final c = ScriptedClient('gemini', refuseTemperature: refusal);
      await ask(c);
      await ask(c);
      expect(c.seen, [0.2, null, null]);
    });

    test('a 400 that is not about temperature is passed on, not retried', () async {
      final c = ScriptedClient('groq',
          refuseTemperature: const AiException('Bad request', status: 400, detail: 'image too large'));
      await expectLater(ask(c), throwsA(isA<AiException>()));
      expect(c.seen, [0.2]);
    });

    test('a server error that mentions temperature is passed on, not retried', () async {
      final c = ScriptedClient('groq',
          refuseTemperature: const AiException('Server', status: 500, detail: 'temperature'));
      await expectLater(ask(c), throwsA(isA<AiException>()));
      expect(c.seen, [0.2]);
    });

    test('a provider that accepts it keeps getting it', () async {
      final c = ScriptedClient('groq');
      await ask(c);
      await ask(c);
      expect(c.seen, [0.2, 0.2]);
    });
  });
}
