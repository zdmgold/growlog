import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/l10n/app_localizations.dart';
import 'package:growlog/services/ad_rules.dart';
import 'package:growlog/widgets/ad_offer_widgets.dart';

Future<OfferView> view(WidgetTester t, RewardState s, DateTime now,
    {String lang = 'en', bool h24 = false}) async {
  late OfferView v;
  await t.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(alwaysUse24HourFormat: h24),
      child: Builder(builder: (c) {
        v = buildOfferView(c, s, now);
        return const SizedBox();
      }),
    ),
  ));
  return v;
}

void main() {
  final now = DateTime(2026, 12, 15, 16, 0);
  DateTime plus(int m) => now.add(Duration(minutes: m));

  testWidgets('first offer states the two videos and the half hour', (t) async {
    final v = await view(t, RewardState.empty, now);
    expect(v.title, 'Watch 2 short videos and get half an hour ad-free');
    expect(v.subtitle, isNull);
    expect(v.button, 'Watch');
  });

  testWidgets('after one video the progress line shows', (t) async {
    final s = RewardState(firstVideoAt: plus(-3), videos: [plus(-3)]);
    final v = await view(t, s, now);
    expect(v.title, 'Watch 2 short videos and get half an hour ad-free');
    expect(v.subtitle, '1 of 2 videos watched');
    expect(v.button, 'Watch more');
  });

  testWidgets('while ad-free it shows the end time and the extend line', (t) async {
    final s = RewardState(adFreeUntil: plus(42), videos: [plus(-2), plus(-1)]);
    final v = await view(t, s, now);
    expect(v.title, startsWith('Ad-free until '));
    expect(v.title, contains('4:42'));
    expect(v.subtitle, 'Extend and stay ad-free longer');
    expect(v.button, 'Watch more');
  });

  testWidgets('the time follows the phone 24-hour setting', (t) async {
    final s = RewardState(adFreeUntil: plus(42), videos: [plus(-1)]);
    final v = await view(t, s, now, h24: true);
    expect(v.title, 'Ad-free until 16:42');
  });

  testWidgets('an end time on the next day says tomorrow', (t) async {
    final late = DateTime(2026, 12, 15, 23, 30);
    final s = RewardState(adFreeUntil: late.add(const Duration(minutes: 45)), videos: [late]);
    final v = await view(t, s, late);
    expect(v.title, startsWith('Ad-free until tomorrow '));
  });

  testWidgets('after 4 videos there is no button and the next time is shown', (t) async {
    final s = RewardState(
      adFreeUntil: plus(40),
      videos: [plus(-50), plus(-40), plus(-30), plus(-20)],
    );
    final v = await view(t, s, now);
    expect(v.button, isNull);
    expect(v.subtitle, contains('More videos are available at 4:10'));
    expect(v.title, startsWith('Ad-free until '));
  });

  testWidgets('capped with no ad-free time shows only the message', (t) async {
    final s = RewardState(videos: [plus(-50), plus(-40), plus(-30), plus(-20)]);
    final v = await view(t, s, now);
    expect(v.button, isNull);
    expect(v.subtitle, isNull);
    expect(v.title, startsWith('That’s all for this hour.'));
  });

  testWidgets('Japanese and Korean use the natural 30-minute form', (t) async {
    expect((await view(t, RewardState.empty, now, lang: 'ja')).title, contains('30分'));
    expect((await view(t, RewardState.empty, now, lang: 'ko')).title, contains('30분'));
  });

  testWidgets('every language builds the offer without an error', (t) async {
    for (final l in ['en', 'es', 'fr', 'de', 'pt', 'ar', 'hi', 'ja', 'ko', 'zh', 'he']) {
      final v = await view(t, RewardState(adFreeUntil: plus(30), videos: [plus(-1)]), now, lang: l);
      expect(v.title.trim().isNotEmpty, isTrue, reason: l);
      expect(v.title.contains('{'), isFalse, reason: l);
      expect(v.subtitle!.contains('{'), isFalse, reason: l);
    }
  });
}
