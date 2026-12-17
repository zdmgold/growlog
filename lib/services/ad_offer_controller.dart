import 'dart:async';
import 'package:flutter/foundation.dart';
import '../widgets/ad_slot.dart';
import 'ad_free.dart';
import 'ad_rules.dart';
import 'admob_service.dart';
import 'rewarded_service.dart';

enum OfferChip { offer, extend, capped }

/// Decides when the offer chip and the Home card are shown.
///  * After an interstitial closes: the chip appears 4 seconds later for 12 seconds, only when a
///    video is loaded, ads are allowed and no ad-free time is running. The card (if it was closed
///    with its X) comes back.
///  * While ad-free: an "extend" chip appears every 7 minutes. Closing a chip hides only that one.
///  * After a video: the chip stays while more videos are allowed (button "Watch more").
///  * Never on the camera or while a scan runs: those screens call [block] and [unblock].
class AdOfferController extends ChangeNotifier {
  AdOfferController._();
  static final AdOfferController instance = AdOfferController._();

  OfferChip? _chip;
  bool _cardHidden = false;
  int _blocks = 0;
  bool _started = false;
  Timer? _showTimer;
  Timer? _hideTimer;
  Timer? _everyTimer;

  bool _onHome = true;
  int _covered = 0;

  /// Tests set this to decide whether the Home card counts as showing.
  @visibleForTesting
  bool? cardEligibleForTest;

  /// The chip steps aside while the Home card is on screen (the card says the same thing), and on
  /// the camera or while a scan runs.
  OfferChip? get chip {
    if (_blocks > 0) return null;
    if (homeCardShowing) return null;
    return _chip;
  }

  bool get cardHidden => _cardHidden;

  /// Whether the Home card may be shown right now (it is hidden by its X until the next
  /// interstitial closes, and when no video is ready and none can be offered).
  bool get cardEligible {
    final forced = cardEligibleForTest;
    if (forced != null) return forced;
    final r = RewardedService.instance;
    final s = r.state;
    final now = DateTime.now();
    return AdMobService.isSupported &&
        !AdSlot.isPurchased &&
        AdMobService.adsAllowed &&
        !_cardHidden &&
        (r.loaded || s.isAdFree(now) || !s.canWatch(now));
  }

  /// The Home tab is in front with nothing pushed on top of it, and its card is showing.
  bool get homeCardShowing => _onHome && _covered == 0 && cardEligible;

  void setHomeTab(bool onHome) {
    if (_onHome == onHome) return;
    _onHome = onHome;
    scheduleMicrotask(notifyListeners);
  }

  void routePushed() {
    _covered++;
    scheduleMicrotask(notifyListeners);
  }

  void routePopped() {
    if (_covered > 0) _covered--;
    scheduleMicrotask(notifyListeners);
  }

  void start() {
    if (_started) return;
    _started = true;
    AdFree.active.addListener(_onAdFreeChanged);
    _onAdFreeChanged();
  }

  void block() {
    _blocks++;
    scheduleMicrotask(notifyListeners);
  }

  void unblock() {
    if (_blocks > 0) _blocks--;
    scheduleMicrotask(notifyListeners);
  }

  bool get _canOffer =>
      AdMobService.isSupported &&
      !AdSlot.isPurchased &&
      AdMobService.adsAllowed &&
      RewardedService.instance.loaded;

  bool get _canWatchNow => RewardedService.instance.state.canWatch(DateTime.now());

  void onInterstitialClosed() {
    _cardHidden = false;
    notifyListeners();
    _showTimer?.cancel();
    _showTimer = Timer(AdRules.chipDelay, () {
      if (!AdFree.isActive && _canOffer && _canWatchNow) _show(OfferChip.offer);
    });
  }

  void _onAdFreeChanged() {
    _everyTimer?.cancel();
    if (AdFree.isActive) {
      _everyTimer = Timer.periodic(AdRules.extendChipEvery, (_) {
        if (_chip == null && _canOffer && _canWatchNow) _show(OfferChip.extend);
      });
    } else if (_chip == OfferChip.extend || _chip == OfferChip.capped) {
      dismissChip();
    }
  }

  void _show(OfferChip kind, {bool sticky = false}) {
    _chip = kind;
    _hideTimer?.cancel();
    if (!sticky) _hideTimer = Timer(AdRules.chipVisibleFor, dismissChip);
    notifyListeners();
  }

  /// Closing the chip hides only this one; the next one comes on schedule.
  void dismissChip() {
    _chip = null;
    _hideTimer?.cancel();
    notifyListeners();
  }

  /// The X on the Home card hides the card only, until the next interstitial closes.
  void hideCard() {
    _cardHidden = true;
    notifyListeners();
  }

  void afterWatch(RewardShowResult r) {
    switch (r) {
      case RewardShowResult.startedAdFree:
      case RewardShowResult.extended:
        _show(_canWatchNow ? OfferChip.extend : OfferChip.capped, sticky: _canWatchNow);
      case RewardShowResult.cappedThisHour:
        _show(OfferChip.capped);
      case RewardShowResult.firstOfTwo:
        dismissChip();
      case RewardShowResult.notReady:
      case RewardShowResult.closedEarly:
        break;
    }
  }
}
