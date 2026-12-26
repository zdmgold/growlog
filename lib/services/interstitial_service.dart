import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/ad_slot.dart';
import 'ad_free.dart';
import 'ad_offer_controller.dart';
import 'ad_rules.dart';
import 'admob_service.dart';
import 'notification_service.dart';

/// Full-screen ads. Every "moment" in the app (finishing a scan, saving a plant, leaving a
/// screen, changing a setting...) is counted. A moment that can fire an ad shows one when the
/// rules in [AdRules] allow it: one counted moment makes an ad due, at least 4 minutes after the
/// previous ad, and a fresh install waits 4 minutes from its first launch.
///
/// Three kinds of moment:
///  * immediate: [afterTask], at a finish point such as saving a plant;
///  * in-place: [deferred], for taps that stay on the same screen (care done, list edits). It
///    counts now and the ad shows at the next screen change;
///  * leaving: [leaving], when a screen is closed or the tab changes. The ad shows right after.
/// [countMoment] only counts. Never on app open or exit, never on the camera, never while a scan
/// is running, never while a rewarded ad-free period runs, never after Remove Ads.
class InterstitialService {
  InterstitialService._();

  static const String _kMoments = 'interstitial_tasks';
  static const String _kLastShown = 'interstitial_last_shown';
  static const String _kFirstLaunch = 'interstitial_first_launch';

  static InterstitialAd? _ad;
  static bool _loading = false;
  static bool _showing = false;

  /// True while a full-screen ad is covering the app.
  static bool get isShowing => _showing;
  static bool _pending = false;
  static bool _loaded = false;
  static DateTime? _lastShown;
  static DateTime? _firstLaunch;
  static int _moments = 0;
  static int _since = 0;
  static int _retries = 0;
  static Timer? _retryTimer;

  static Future<void> _loadState() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      _moments = prefs.getInt(_kMoments) ?? 0;
      _lastShown ??= AdRules.decodeTime(prefs.getInt(_kLastShown), now: now);
      final saved = prefs.getInt(_kFirstLaunch);
      _firstLaunch = AdRules.decodeFirstLaunch(saved, now: now);
      if (saved == null || DateTime.fromMillisecondsSinceEpoch(saved).isAfter(now)) {
        await prefs.setInt(_kFirstLaunch, _firstLaunch!.millisecondsSinceEpoch);
      }
    } catch (e) {
      debugPrint('InterstitialService load error: $e');
      _firstLaunch ??= DateTime.now();
    }
  }

  /// Call once at startup so the first-launch time is saved right away.
  static Future<void> init() => _loadState();

  static Future<void> _saveMoments() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_kMoments, _moments);
    } catch (e) {
      debugPrint('InterstitialService save error: $e');
    }
  }

  static Future<void> _saveLastShown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final t = _lastShown;
      if (t != null) await prefs.setInt(_kLastShown, t.millisecondsSinceEpoch);
    } catch (e) {
      debugPrint('InterstitialService last-shown save error: $e');
    }
  }

  /// Counts one moment. Never throws.
  static Future<void> countMoment() async {
    await _loadState();
    _moments++;
    _since++;
    await _saveMoments();
  }

  /// A moment that stays on the same screen: counted now, the ad shows at the next screen change.
  static void deferred() {
    unawaited(() async {
      await countMoment();
      _pending = true;
    }());
  }

  /// A moment where a screen is closed or the tab changes: counted now, the ad shows once the
  /// transition has settled.
  static void leaving() {
    unawaited(() async {
      await countMoment();
      _pending = true;
      Timer(AdRules.screenSettle, _firePending);
    }());
  }

  /// Called by the navigator observer on every page change.
  static void onScreenChange() {
    if (!_pending) return;
    Timer(AdRules.screenSettle, _firePending);
  }

  static void _firePending() {
    if (!_pending) return;
    _pending = false;
    unawaited(_tryShow());
  }

  /// A finish point (a plant saved, a result left). Counts the moment and shows an ad if every
  /// rule allows it. Completes when the ad is closed, or at once when nothing is shown.
  /// Returns true when an ad was shown.
  static Future<bool> afterTask() async {
    await countMoment();
    _pending = false;
    return _tryShow();
  }

  static Future<bool> _tryShow() async {
    if (_showing) return false;
    await _loadState();
    if (!AdMobService.isSupported) return false;
    final first = _firstLaunch ?? DateTime.now();
    if (!AdRules.interstitialDue(
      momentsSinceAd: _since,
      lastShown: _lastShown,
      firstLaunch: first,
      now: DateTime.now(),
      adFree: AdFree.isActive,
      purchased: AdSlot.isPurchased,
    )) {
      return false;
    }
    // Never cover the notification question, or hide whether the phone showed it.
    try {
      await NotificationService.schedulingDone.timeout(const Duration(seconds: 60));
    } on TimeoutException {
      return false;
    }
    if (_showing) return false;
    final ad = _ad;
    if (ad == null) {
      // Skipped: nothing is ready. Load again; the moment is not shown later.
      _scheduleRetry(fresh: true);
      unawaited(preload());
      return false;
    }
    _ad = null;
    _showing = true;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        if (!done.isCompleted) done.complete();
      },
      onAdFailedToShowFullScreenContent: (a, error) {
        debugPrint('Interstitial failed to show: ${error.code} ${error.message}');
        a.dispose();
        if (!done.isCompleted) done.complete();
      },
    );
    _lastShown = DateTime.now();
    _since = 0;
    unawaited(_saveLastShown());
    try {
      await ad.show();
      await done.future;
    } catch (e) {
      debugPrint('Interstitial show error: $e');
    }
    _showing = false;
    unawaited(preload());
    AdOfferController.instance.onInterstitialClosed();
    return true;
  }

  /// Loads the next ad in the background so it is ready when needed.
  static Future<void> preload() async {
    if (!AdMobService.isSupported || AdSlot.isPurchased || AdFree.isActive) return;
    if (_ad != null || _loading) return;
    _loading = true;
    await AdMobService.ready;
    if (!AdMobService.adsAllowed) {
      _loading = false;
      return;
    }
    await InterstitialAd.load(
      adUnitId: AdMobService.interstitialUnitId!,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _ad = ad;
          _loading = false;
          _retries = 0;
        },
        onAdFailedToLoad: (error) {
          debugPrint('Interstitial failed to load: ${error.code} ${error.message}');
          _ad = null;
          _loading = false;
          _scheduleRetry();
        },
      ),
    );
  }

  /// Reloads every 30 seconds after a failed load or a skipped attempt, up to 4 times.
  static void _scheduleRetry({bool fresh = false}) {
    if (fresh) _retries = 0;
    if (_retries >= AdRules.interstitialLoadRetries) return;
    if (_retryTimer?.isActive ?? false) return;
    _retries++;
    debugPrint('Interstitial reload attempt $_retries in ${AdRules.loadRetryEvery.inSeconds}s');
    _retryTimer = Timer(AdRules.loadRetryEvery, () => unawaited(preload()));
  }

  /// Called when the app comes back to the foreground.
  static void retryOnResume() {
    _retries = 0;
    unawaited(preload());
  }

  /// When the last interstitial was shown, or null if none this install.
  static DateTime? get lastShownAt => _lastShown;

  @visibleForTesting
  static bool get pendingForTest => _pending;

  @visibleForTesting
  static int get sinceAdForTest => _since;

  @visibleForTesting
  static void resetForTest() {
    _ad = null;
    _loading = false;
    _showing = false;
    _pending = false;
    _loaded = false;
    _lastShown = null;
    _firstLaunch = null;
    _moments = 0;
    _since = 0;
    _retries = 0;
    _retryTimer?.cancel();
  }
}
