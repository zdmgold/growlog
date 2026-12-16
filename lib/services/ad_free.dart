import 'package:flutter/foundation.dart';

/// True while a rewarded "ad-free" period is running. Banners and interstitials stay off
/// for as long as it is true. The Remove Ads purchase is separate (see AdSlot.isPurchased).
class AdFree {
  AdFree._();
  static final ValueNotifier<bool> active = ValueNotifier<bool>(false);
  static bool get isActive => active.value;
}
