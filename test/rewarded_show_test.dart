import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:growlog/services/ad_rules.dart';
import 'package:growlog/services/rewarded_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A stand-in video: it pays the reward or not, then closes.
class _Video extends Fake implements RewardedAd {
  _Video({required this.pays});
  final bool pays;

  @override
  FullScreenContentCallback<RewardedAd>? fullScreenContentCallback;

  @override
  Future<void> show({required OnUserEarnedRewardCallback onUserEarnedReward}) async {
    if (pays) onUserEarnedReward(this, RewardItem(1, 'time'));
    fullScreenContentCallback?.onAdDismissedFullScreenContent?.call(this);
  }

  @override
  Future<void> dispose() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final service = RewardedService.instance;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service.setStateForTest(RewardState.empty);
  });

  test('a video closed before the reward counts for nothing', () async {
    service.setAdForTest(_Video(pays: false));
    expect(await service.show(), RewardShowResult.closedEarly);
    expect(service.state.encode(), RewardState.empty.encode());
    expect(service.state.isAdFree(DateTime.now()), isFalse);
  });

  test('two videos watched to the reward start ad-free time', () async {
    service.setAdForTest(_Video(pays: true));
    expect(await service.show(), RewardShowResult.firstOfTwo);
    service.setAdForTest(_Video(pays: true));
    expect(await service.show(), RewardShowResult.startedAdFree);
    service.setStateForTest(RewardState.empty); // stops the expiry timer
  });
}
