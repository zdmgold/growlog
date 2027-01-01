import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/ad_slot.dart';
import 'ad_free.dart';
import 'ad_rules.dart';
import 'admob_service.dart';
import 'interstitial_service.dart';

/// What happened when the person tapped Watch.
enum RewardShowResult { notReady, cappedThisHour, closedEarly, firstOfTwo, startedAdFree, extended }

/// Rewarded videos that buy ad-free time: two videos start half an hour, each further video adds
/// 15 minutes, at most four videos in any rolling hour. State is saved as versioned JSON.
class RewardedService extends ChangeNotifier {
  RewardedService._();
  static final RewardedService instance = RewardedService._();

  static const String _kState = 'reward_state';

  RewardState _state = RewardState.empty;
  RewardedAd? _ad;
  bool _loading = false;
  bool _inited = false;
  int _retries = 0;
  Timer? _retryTimer;
  Timer? _expiryTimer;

  /// Replaced in tests.
  @visibleForTesting
  DateTime Function() clock = DateTime.now;

  RewardState get state => _state;
  bool get loaded => _ad != null;
  bool get supported => AdMobService.isSupported && !AdSlot.isPurchased;

  Future<void> init() async {
    if (_inited) return;
    _inited = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      _state = RewardState.decode(prefs.getString(_kState), now: clock());
    } catch (e) {
      debugPrint('RewardedService load error: $e');
    }
    _applyAdFree();
    notifyListeners();
    unawaited(preload());
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kState, _state.encode());
    } catch (e) {
      debugPrint('RewardedService save error: $e');
    }
  }

  /// Flips the ad-free flag and arms a timer for the moment it runs out.
  void _applyAdFree() {
    final now = clock();
    final active = _state.isAdFree(now);
    if (AdFree.active.value != active) {
      AdFree.active.value = active;
      if (!active) unawaited(InterstitialService.preload());
    }
    _expiryTimer?.cancel();
    if (active) {
      final left = _state.adFreeUntil!.difference(now);
      _expiryTimer = Timer(left + const Duration(seconds: 1), () {
        _applyAdFree();
        notifyListeners();
      });
    }
  }

  Future<void> preload() async {
    if (!AdMobService.isSupported || AdSlot.isPurchased) return;
    if (_ad != null || _loading) return;
    _loading = true;
    await AdMobService.ready;
    if (!AdMobService.adsAllowed) {
      _loading = false;
      return;
    }
    await RewardedAd.load(
      adUnitId: AdMobService.rewardedUnitId!,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _ad = ad;
          _loading = false;
          _retries = 0;
          notifyListeners();
        },
        onAdFailedToLoad: (error) {
          debugPrint('Rewarded failed to load: ${error.code} ${error.message}');
          _ad = null;
          _loading = false;
          _scheduleRetry();
        },
      ),
    );
  }

  /// A failed load retries every 30 seconds, up to 10 times.
  void _scheduleRetry() {
    if (_retries >= AdRules.rewardedLoadRetries) return;
    if (_retryTimer?.isActive ?? false) return;
    _retries++;
    debugPrint('Rewarded reload attempt $_retries in ${AdRules.loadRetryEvery.inSeconds}s');
    _retryTimer = Timer(AdRules.loadRetryEvery, () => unawaited(preload()));
  }

  /// App back in the foreground: reload, and re-check the ad-free clock.
  void retryOnResume() {
    _retries = 0;
    _applyAdFree();
    notifyListeners();
    unawaited(preload());
  }

  /// Plays one video. A video closed before the reward is earned counts for nothing.
  Future<RewardShowResult> show() async {
    if (!_state.canWatch(clock())) return RewardShowResult.cappedThisHour;
    final ad = _ad;
    if (ad == null) {
      retryOnResume();
      return RewardShowResult.notReady;
    }
    _ad = null;
    notifyListeners();
    var earned = false;
    var failed = false;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        if (!done.isCompleted) done.complete();
      },
      onAdFailedToShowFullScreenContent: (a, error) {
        debugPrint('Rewarded failed to show: ${error.code} ${error.message}');
        failed = true;
        a.dispose();
        if (!done.isCompleted) done.complete();
      },
    );
    try {
      await ad.show(onUserEarnedReward: (AdWithoutView a, RewardItem item) {
        earned = true;
      });
      await done.future;
    } catch (e) {
      debugPrint('Rewarded show error: $e');
      failed = true;
    }
    unawaited(preload());
    if (failed) return RewardShowResult.notReady;
    if (!earned) return RewardShowResult.closedEarly;
    return _applyEarned();
  }

  Future<RewardShowResult> _applyEarned() async {
    final (next, outcome) = _state.record(clock());
    _state = next;
    await _save();
    _applyAdFree();
    notifyListeners();
    return switch (outcome) {
      RewardOutcome.firstOfTwo => RewardShowResult.firstOfTwo,
      RewardOutcome.startedAdFree => RewardShowResult.startedAdFree,
      RewardOutcome.extended => RewardShowResult.extended,
    };
  }

  @visibleForTesting
  Future<RewardShowResult> earnForTest() => _applyEarned();

  @visibleForTesting
  void setAdForTest(RewardedAd ad) => _ad = ad;

  @visibleForTesting
  void setStateForTest(RewardState s) {
    _state = s;
    _applyAdFree();
    notifyListeners();
  }
}
