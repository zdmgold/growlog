import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:growlog/services/ai/ai_providers.dart';
import 'package:growlog/services/ai/ai_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final a = aiProviders[0];
  final b = aiProviders[1];
  final c = aiProviders[2];

  late MemoryAiKeyStore store;
  late AiSettings s;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    store = MemoryAiKeyStore();
    s = AiSettings.test(store);
    s.visionCheck = (provider, key, model) async => null; // no network in tests
  });

  test('connecting a second provider keeps the first one saved', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a', 'model-a2']);
    await s.saveForTest(b, 'key-b', 'model-b', false, ['model-b']);
    expect(s.provider?.id, b.id);
    expect(s.hasSavedKey(a.id), isTrue);
    expect(s.hasSavedKey(b.id), isTrue);
    expect(s.isActive(a.id), isFalse);
    expect(s.isActive(b.id), isTrue);
    expect(store.data[a.id], 'key-a');
  });

  test('switching back restores that provider\'s model, vision flag and list with no test call', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a', 'model-a2']);
    await s.saveForTest(b, 'key-b', 'model-b', false, ['model-b']);
    expect(await s.useProvider(a.id), isTrue);
    expect(s.provider?.id, a.id);
    expect(s.model, 'model-a');
    expect(s.supportsVision, isTrue);
    expect(s.candidates, ['model-a', 'model-a2']);
    expect(s.client?.apiKey, 'key-a');
    expect(await s.useProvider(b.id), isTrue);
    expect(s.model, 'model-b');
    expect(s.supportsVision, isFalse);
  });

  test('choosing a model changes only the active provider', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a', 'model-a2']);
    await s.saveForTest(b, 'key-b', 'model-b', true, ['model-b']);
    await s.selectModel('model-b2');
    await s.useProvider(a.id);
    expect(s.model, 'model-a');
  });

  test('removing a saved provider that is not active leaves the active one alone', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a']);
    await s.saveForTest(b, 'key-b', 'model-b', true, ['model-b']);
    await s.removeKey(a.id);
    expect(s.hasSavedKey(a.id), isFalse);
    expect(store.data.containsKey(a.id), isFalse);
    expect(s.provider?.id, b.id);
    expect(s.isConfigured, isTrue);
  });

  test('removing the active provider leaves none active and never switches on its own', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a']);
    await s.saveForTest(b, 'key-b', 'model-b', true, ['model-b']);
    await s.removeKey(b.id);
    expect(s.provider, isNull);
    expect(s.isConfigured, isFalse);
    expect(s.client, isNull);
    expect(s.hasSavedKey(a.id), isTrue);
    expect(await s.useProvider(a.id), isTrue);
    expect(s.isConfigured, isTrue);
  });

  test('disconnect removes only the active provider', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a']);
    await s.saveForTest(b, 'key-b', 'model-b', true, ['model-b']);
    await s.disconnect();
    expect(s.hasSavedKey(b.id), isFalse);
    expect(s.hasSavedKey(a.id), isTrue);
    expect(s.provider, isNull);
  });

  test('everything survives a restart, and a removed key stays removed', () async {
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a', 'model-a2']);
    await s.saveForTest(b, 'key-b', 'model-b', false, ['model-b']);
    await s.saveForTest(c, 'key-c', 'model-c', true, ['model-c']);
    await s.useProvider(a.id);
    await s.removeKey(c.id);

    final again = AiSettings.test(store);
    await again.load();
    expect(again.provider?.id, a.id);
    expect(again.model, 'model-a');
    expect(again.candidates, ['model-a', 'model-a2']);
    expect(again.hasSavedKey(b.id), isTrue);
    expect(again.hasSavedKey(c.id), isFalse);
    expect(await again.useProvider(b.id), isTrue);
    expect(again.supportsVision, isFalse);
  });

  test('keys orphaned by an older version show as saved and need a key test before use', () async {
    // An older version kept one model and one vision flag, for the active provider only.
    SharedPreferences.setMockInitialValues({
      'ai_provider': b.id,
      'ai_model': 'legacy-b',
      'ai_vision': true,
    });
    store.data[a.id] = 'old-key-a';
    store.data[b.id] = 'key-b';
    final again = AiSettings.test(store);
    await again.load();
    expect(again.provider?.id, b.id);
    expect(again.model, 'legacy-b');
    expect(again.supportsVision, isTrue);
    expect(again.hasSavedKey(a.id), isTrue);
    expect(again.isActive(a.id), isFalse);
    // No stored model for it, so switching needs the key test (connectSaved), not a silent switch.
    expect(await again.useProvider(a.id), isFalse);
    expect(again.provider?.id, b.id);
  });

  test('choosing another model checks again whether it reads photos', () async {
    final p = kAiProviders.firstWhere((x) => x.id == 'groq');
    await s.saveForTest(p, 'k', 'sees', true, ['sees', 'blind']);
    s.visionCheck = (provider, key, model) async => model != 'blind';
    await s.selectModel('blind');
    expect(s.supportsVision, isFalse);
    await s.selectModel('sees');
    expect(s.supportsVision, isTrue);
    s.visionCheck = (provider, key, model) async => null; // quota: keep what is known
    await s.selectModel('blind');
    expect(s.supportsVision, isTrue);
  });
}
