import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/ad_rules.dart';

void main() {
  final t0 = DateTime(2026, 12, 15, 12, 0);
  DateTime at(int minutes) => t0.add(Duration(minutes: minutes));

  group('interstitial pacing', () {
    bool due({
      int since = 1,
      DateTime? last,
      DateTime? first,
      required DateTime now,
      bool adFree = false,
      bool purchased = false,
    }) =>
        AdRules.interstitialDue(
          momentsSinceAd: since,
          lastShown: last,
          firstLaunch: first ?? t0,
          now: now,
          adFree: adFree,
          purchased: purchased,
        );

    test('one counted moment makes an ad due, none does not', () {
      expect(due(since: 1, now: at(10)), isTrue);
      expect(due(since: 0, now: at(10)), isFalse);
    });

    test('a fresh install waits 4 minutes from its first launch', () {
      expect(due(now: at(3)), isFalse);
      expect(due(now: t0.add(const Duration(minutes: 3, seconds: 59))), isFalse);
      expect(due(now: at(4)), isTrue);
    });

    test('at least 4 minutes between ads', () {
      expect(due(last: at(10), now: at(13)), isFalse);
      expect(due(last: at(10), now: at(14)), isTrue);
    });

    test('never while ad-free or after Remove Ads', () {
      expect(due(now: at(30), adFree: true), isFalse);
      expect(due(now: at(30), purchased: true), isFalse);
    });

    test('there is no daily or session cap', () {
      var last = at(10);
      for (var i = 1; i <= 50; i++) {
        final now = last.add(const Duration(minutes: 4));
        expect(due(last: last, now: now), isTrue, reason: 'ad $i');
        last = now;
      }
    });

    test('saved times in the future are ignored', () {
      final future = at(60).millisecondsSinceEpoch;
      expect(AdRules.decodeTime(future, now: t0), isNull);
      expect(AdRules.decodeTime(null, now: t0), isNull);
      expect(AdRules.decodeTime(at(-5).millisecondsSinceEpoch, now: t0), at(-5));
      // A first launch that is missing or in the future becomes "now": the 4-minute wait applies.
      expect(AdRules.decodeFirstLaunch(null, now: t0), t0);
      expect(AdRules.decodeFirstLaunch(future, now: t0), t0);
      expect(AdRules.decodeFirstLaunch(at(-90).millisecondsSinceEpoch, now: t0), at(-90));
    });
  });

  group('rewarded videos', () {
    test('two videos start half an hour of ad-free time', () {
      var s = RewardState.empty;
      final (s1, o1) = s.record(at(0));
      expect(o1, RewardOutcome.firstOfTwo);
      expect(s1.hasPendingFirst(at(1)), isTrue);
      expect(s1.isAdFree(at(1)), isFalse);
      final (s2, o2) = s1.record(at(5));
      expect(o2, RewardOutcome.startedAdFree);
      expect(s2.adFreeUntil, at(35));
      expect(s2.isAdFree(at(34)), isTrue);
      expect(s2.isAdFree(at(35)), isFalse);
      expect(s2.hasPendingFirst(at(6)), isFalse);
    });

    test('the first video is remembered for 15 minutes only', () {
      final (s1, _) = RewardState.empty.record(at(0));
      expect(s1.hasPendingFirst(at(14)), isTrue);
      expect(s1.hasPendingFirst(at(15)), isFalse);
      // A second video after that starts a new pair instead of ad-free time.
      final (s2, o2) = s1.record(at(20));
      expect(o2, RewardOutcome.firstOfTwo);
      expect(s2.isAdFree(at(21)), isFalse);
      // The lost video still counts toward the hourly limit.
      expect(s2.videosInWindow(at(21)), 2);
    });

    test('while ad-free each video adds 15 minutes to the end time', () {
      var (s, _) = RewardState.empty.record(at(0));
      (s, _) = s.record(at(1)); // ad-free until 31
      final (s3, o3) = s.record(at(10));
      expect(o3, RewardOutcome.extended);
      expect(s3.adFreeUntil, at(46));
    });

    test('at most 4 videos in any rolling hour, counting the first two', () {
      var s = RewardState.empty;
      for (final m in [0, 1, 2, 3]) {
        expect(s.canWatch(at(m)), isTrue);
        (s, _) = s.record(at(m));
      }
      expect(s.canWatch(at(4)), isFalse);
      expect(s.videosLeft(at(4)), 0);
      // More videos at the time the oldest leaves the hour.
      expect(s.nextAvailableAt(at(4)), at(60));
      expect(s.canWatch(at(59)), isFalse);
      expect(s.canWatch(at(60)), isTrue);
      expect(s.nextAvailableAt(at(60)), isNull);
    });

    test('watching 4 videos every hour keeps the stored time at about an hour', () {
      var s = RewardState.empty;
      var maxAhead = Duration.zero;
      for (var minute = 0; minute <= 24 * 60; minute++) {
        final now = at(minute);
        if (s.canWatch(now) && minute % 15 < 4) {
          (s, _) = s.record(now);
        }
        if (s.isAdFree(now)) {
          final ahead = s.adFreeUntil!.difference(now);
          if (ahead > maxAhead) maxAhead = ahead;
        }
      }
      expect(maxAhead, lessThanOrEqualTo(const Duration(hours: 1)));
    });

    test('saved state round-trips and is versioned', () {
      var s = RewardState.empty;
      (s, _) = s.record(at(0));
      (s, _) = s.record(at(2));
      final back = RewardState.decode(s.encode(), now: at(3));
      expect(back.adFreeUntil, s.adFreeUntil);
      expect(back.videos.length, 2);
      expect(s.encode(), contains('"v":1'));
    });

    test('a bad, old or tampered saved state is dropped safely', () {
      expect(RewardState.decode(null, now: t0).adFreeUntil, isNull);
      expect(RewardState.decode('not json', now: t0).videos, isEmpty);
      expect(RewardState.decode('{"v":2,"until":${at(30).millisecondsSinceEpoch}}', now: t0).adFreeUntil,
          isNull);
      // Ad-free time claiming to run for days (clock set back) is dropped.
      final far = t0.add(const Duration(days: 3)).millisecondsSinceEpoch;
      expect(RewardState.decode('{"v":1,"until":$far,"videos":[]}', now: t0).adFreeUntil, isNull);
      // An end time already in the past is dropped.
      final past = at(-5).millisecondsSinceEpoch;
      expect(RewardState.decode('{"v":1,"until":$past,"videos":[]}', now: t0).adFreeUntil, isNull);
      // Videos older than an hour or in the future are dropped; a stale first video too.
      final s = RewardState.decode(
          '{"v":1,"first":${at(-20).millisecondsSinceEpoch},"videos":[${at(-70).millisecondsSinceEpoch},'
          '${at(-10).millisecondsSinceEpoch},${at(30).millisecondsSinceEpoch}]}',
          now: t0);
      expect(s.videos.length, 1);
      expect(s.firstVideoAt, isNull);
    });

    test('a still-valid saved state is restored', () {
      final json = '{"v":1,"until":${at(40).millisecondsSinceEpoch},"first":null,'
          '"videos":[${at(-5).millisecondsSinceEpoch}]}';
      final s = RewardState.decode(json, now: t0);
      expect(s.isAdFree(t0), isTrue);
      expect(s.adFreeUntil, at(40));
    });
  });
}
