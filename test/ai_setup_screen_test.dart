import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:growlog/l10n/app_localizations.dart';
import 'package:growlog/screens/ai_setup_screen.dart';
import 'package:growlog/services/ai/ai_providers.dart';
import 'package:growlog/services/ai/ai_settings.dart';

Widget _app() => const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: AiSetupScreen(),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final a = aiProviders[0];
  final b = aiProviders[2];
  final s = AiSettings.instance;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    // The phone's encrypted storage is not available in tests; the settings keep working in memory.
    for (final p in aiProviders) {
      await s.removeKey(p.id);
    }
    await s.saveForTest(a, 'key-a', 'model-a', true, ['model-a']);
    await s.saveForTest(b, 'key-b', 'model-b', false, ['model-b']);
  });

  tearDown(() async {
    for (final p in aiProviders) {
      await s.removeKey(p.id);
    }
  });

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
  }

  testWidgets('the active provider is marked Active and the other connected one Saved', (tester) async {
    await open(tester);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Connected to ${b.name}'), findsOneWidget);
  });

  testWidgets('tapping a saved provider offers Use this and Remove key; Use this switches at once', (tester) async {
    await open(tester);
    await tester.tap(find.text(a.name));
    await tester.pumpAndSettle();
    expect(find.text('Use this'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Remove key'), findsNWidgets(2)); // the saved tile and the active card
    await tester.tap(find.text('Use this'));
    await tester.pumpAndSettle();
    expect(s.provider?.id, a.id);
    expect(s.model, 'model-a');
    expect(find.text('Connected to ${a.name}'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('removing a saved provider deletes only that key', (tester) async {
    await open(tester);
    await tester.tap(find.text(a.name));
    await tester.pumpAndSettle();
    // The first Remove key is the active provider's card at the top; the saved provider's is below it.
    await tester.tap(find.widgetWithText(TextButton, 'Remove key').last);
    await tester.pumpAndSettle();
    expect(s.hasSavedKey(a.id), isFalse);
    expect(s.hasSavedKey(b.id), isTrue);
    expect(find.text('Saved'), findsNothing);
    expect(find.text('Active'), findsOneWidget);
  });

  testWidgets('removing the active key leaves nothing active and does not switch on its own', (tester) async {
    await open(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Remove key'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 100));
    expect(s.provider, isNull);
    expect(s.hasSavedKey(a.id), isTrue);
    expect(find.text('Active'), findsNothing);
    expect(find.text('Saved'), findsOneWidget);
  });
}
