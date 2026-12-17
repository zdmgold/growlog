import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:growlog/services/ad_free.dart';
import 'package:growlog/services/ad_offer_controller.dart';
import 'package:growlog/services/ad_rules.dart';
import 'package:growlog/services/interstitial_service.dart';
import 'package:growlog/services/rewarded_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    InterstitialService.resetForTest();
    RewardedService.instance.clock = DateTime.now;
    RewardedService.instance.setStateForTest(RewardState.empty);
    AdFree.active.value = false;
  });
  tearDown(() {
    RewardedService.instance.setStateForTest(RewardState.empty);
    RewardedService.instance.clock = DateTime.now;
    AdFree.active.value = false;
  });

  group('interstitial moments', () {
    test('every moment is counted, whether or not it can show an ad', () async {
      await InterstitialService.countMoment();
      await InterstitialService.countMoment();
      await InterstitialService.countMoment();
      expect(InterstitialService.sinceAdForTest, 3);
      // Ads are not supported on the test host, so nothing is shown, but the moment is counted.
      expect(await InterstitialService.afterTask(), isFalse);
      expect(InterstitialService.sinceAdForTest, 4);
    });

    test('an in-place moment waits for the next screen change', () async {
      InterstitialService.deferred();
      await pumpEventQueue();
      expect(InterstitialService.pendingForTest, isTrue);
      expect(InterstitialService.sinceAdForTest, 1);
      InterstitialService.onScreenChange();
      expect(InterstitialService.pendingForTest, isTrue); // waits for the transition to settle
      await Future<void>.delayed(AdRules.screenSettle + const Duration(milliseconds: 200));
      expect(InterstitialService.pendingForTest, isFalse);
    });

    test('a screen change with nothing pending does nothing', () async {
      InterstitialService.onScreenChange();
      await Future<void>.delayed(AdRules.screenSettle + const Duration(milliseconds: 200));
      expect(InterstitialService.pendingForTest, isFalse);
      expect(InterstitialService.sinceAdForTest, 0);
    });

    test('leaving a screen counts and fires once the transition has settled', () async {
      InterstitialService.leaving();
      await pumpEventQueue();
      expect(InterstitialService.pendingForTest, isTrue);
      await Future<void>.delayed(AdRules.screenSettle + const Duration(milliseconds: 200));
      expect(InterstitialService.pendingForTest, isFalse);
      expect(InterstitialService.sinceAdForTest, 1);
    });

    test('a finish point takes over a pending in-place moment', () async {
      InterstitialService.deferred();
      await pumpEventQueue();
      await InterstitialService.afterTask();
      expect(InterstitialService.pendingForTest, isFalse);
    });

    test('the first-launch time is saved once and kept', () async {
      await InterstitialService.init();
      final prefs = await SharedPreferences.getInstance();
      final first = prefs.getInt('interstitial_first_launch');
      expect(first, isNotNull);
      InterstitialService.resetForTest();
      await InterstitialService.init();
      expect(prefs.getInt('interstitial_first_launch'), first);
    });
  });

  group('rewarded service', () {
    final t0 = DateTime(2026, 12, 15, 12, 0);

    test('two videos start ad-free time and the flag follows', () async {
      var now = t0;
      final r = RewardedService.instance..clock = () => now;
      expect(await r.earnForTest(), RewardShowResult.firstOfTwo);
      expect(AdFree.isActive, isFalse);
      now = t0.add(const Duration(minutes: 2));
      expect(await r.earnForTest(), RewardShowResult.startedAdFree);
      expect(AdFree.isActive, isTrue);
      now = t0.add(const Duration(minutes: 5));
      expect(await r.earnForTest(), RewardShowResult.extended);
      expect(r.state.adFreeUntil, t0.add(const Duration(minutes: 47)));
    });

    test('the state is saved, versioned, and read back', () async {
      var now = t0;
      final r = RewardedService.instance..clock = () => now;
      await r.earnForTest();
      now = t0.add(const Duration(minutes: 1));
      await r.earnForTest();
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('reward_state')!;
      expect(raw, contains('"v":1'));
      final back = RewardState.decode(raw, now: now);
      expect(back.adFreeUntil, r.state.adFreeUntil);
    });

    test('after 4 videos in an hour no more can be watched', () async {
      var now = t0;
      final r = RewardedService.instance..clock = () => now;
      for (var i = 0; i < 4; i++) {
        await r.earnForTest();
        now = now.add(const Duration(minutes: 1));
      }
      expect(await r.show(), RewardShowResult.cappedThisHour);
      now = t0.add(const Duration(minutes: 61));
      expect(r.state.canWatch(now), isTrue);
    });

    test('with no video loaded a tap says not ready', () async {
      final r = RewardedService.instance;
      expect(await r.show(), RewardShowResult.notReady);
    });
  });

  group('offer chip and card', () {
    test('closing a chip hides only that one, and it can come back', () {
      final c = AdOfferController.instance;
      c.afterWatch(RewardShowResult.cappedThisHour);
      expect(c.chip, OfferChip.capped);
      c.dismissChip();
      expect(c.chip, isNull);
      c.afterWatch(RewardShowResult.cappedThisHour);
      expect(c.chip, OfferChip.capped);
      c.dismissChip();
    });

    test('no chip on the camera or while a scan runs', () async {
      final c = AdOfferController.instance;
      c.afterWatch(RewardShowResult.cappedThisHour);
      c.block();
      expect(c.chip, isNull);
      c.block();
      c.unblock();
      expect(c.chip, isNull, reason: 'still blocked by the second screen');
      c.unblock();
      expect(c.chip, OfferChip.capped);
      c.dismissChip();
      await pumpEventQueue();
    });

    test('the card X hides the card until the next interstitial closes', () {
      final c = AdOfferController.instance;
      c.hideCard();
      expect(c.cardHidden, isTrue);
      c.onInterstitialClosed();
      expect(c.cardHidden, isFalse);
    });

    test('the chip steps aside while the Home card is showing', () async {
      final c = AdOfferController.instance;
      c.cardEligibleForTest = true;
      c.afterWatch(RewardShowResult.cappedThisHour);
      expect(c.chip, isNull, reason: 'Home tab, card showing');
      c.setHomeTab(false);
      expect(c.chip, OfferChip.capped, reason: 'another tab');
      c.setHomeTab(true);
      expect(c.chip, isNull);
      c.routePushed(); // a screen opened over Home
      expect(c.chip, OfferChip.capped);
      c.routePopped();
      expect(c.chip, isNull);
      c.cardEligibleForTest = false; // card closed with its X
      expect(c.chip, OfferChip.capped);
      c.cardEligibleForTest = null;
      c.dismissChip();
      await pumpEventQueue();
    });

    test('a failed video or an early close shows no chip', () {
      final c = AdOfferController.instance;
      c.afterWatch(RewardShowResult.notReady);
      c.afterWatch(RewardShowResult.closedEarly);
      expect(c.chip, isNull);
    });

    test('after the first of two videos the chip closes (the sheet opens instead)', () {
      final c = AdOfferController.instance;
      c.afterWatch(RewardShowResult.cappedThisHour);
      c.afterWatch(RewardShowResult.firstOfTwo);
      expect(c.chip, isNull);
    });
  });
}
