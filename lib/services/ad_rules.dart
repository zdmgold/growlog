import 'dart:convert';
import 'dart:math' as math;

/// What a finished rewarded video did.
enum RewardOutcome { firstOfTwo, startedAdFree, extended }

/// Every number that sets how often ads appear, in one place. Pure code, unit tested.
class AdRules {
  AdRules._();

  /// A counted moment makes an interstitial due.
  static const int actionsPerAd = 1;

  /// At least this long between two interstitials, and after a fresh install's first launch.
  static const Duration interstitialGap = Duration(minutes: 4);
  static const Duration freshInstallWait = Duration(minutes: 4);

  /// A failed or skipped ad load is retried this often.
  static const Duration loadRetryEvery = Duration(seconds: 30);
  static const int interstitialLoadRetries = 4;
  static const int rewardedLoadRetries = 10;

  /// After a screen change the ad waits for the transition to finish.
  static const Duration screenSettle = Duration(milliseconds: 400);

  /// The offer chip: 4 seconds after an interstitial closes, visible for 12 seconds.
  static const Duration chipDelay = Duration(seconds: 4);
  static const Duration chipVisibleFor = Duration(seconds: 12);

  /// While ad-free, the "extend" chip comes back this often.
  static const Duration extendChipEvery = Duration(minutes: 7);

  static bool interstitialDue({
    required int momentsSinceAd,
    required DateTime? lastShown,
    required DateTime firstLaunch,
    required DateTime now,
    required bool adFree,
    required bool purchased,
  }) {
    if (purchased || adFree) return false;
    if (momentsSinceAd < actionsPerAd) return false;
    if (now.difference(firstLaunch) < freshInstallWait) return false;
    if (lastShown != null && now.difference(lastShown) < interstitialGap) return false;
    return true;
  }

  /// A saved time in the future (the phone's clock was set back) is ignored.
  static DateTime? decodeTime(int? millis, {required DateTime now}) {
    if (millis == null) return null;
    final t = DateTime.fromMillisecondsSinceEpoch(millis);
    return t.isAfter(now) ? null : t;
  }

  /// First launch: a missing or future time becomes "now", so the 4-minute wait still applies.
  static DateTime decodeFirstLaunch(int? millis, {required DateTime now}) =>
      decodeTime(millis, now: now) ?? now;
}

/// The rewarded-video state: how long ad-free lasts, a half-finished start, and the videos
/// watched in the last hour. Saved as versioned JSON (version 1).
class RewardState {
  static const int version = 1;
  static const int startVideos = 2;
  static const int videosPerHour = 4;
  static const Duration perVideo = Duration(minutes: 15);
  static const Duration pendingValidFor = Duration(minutes: 15);
  static const Duration window = Duration(hours: 1);

  /// Longest ad-free time a saved state may claim. Four videos an hour earn at most an hour
  /// an hour, so anything far beyond this means the clock was changed.
  static const Duration maxAhead = Duration(hours: 2);

  final DateTime? adFreeUntil;
  final DateTime? firstVideoAt;
  final List<DateTime> videos;

  const RewardState({this.adFreeUntil, this.firstVideoAt, this.videos = const []});
  static const RewardState empty = RewardState();

  bool isAdFree(DateTime now) => adFreeUntil != null && adFreeUntil!.isAfter(now);

  List<DateTime> _recent(DateTime now) =>
      videos.where((t) => !t.isAfter(now) && now.difference(t) < window).toList()..sort();

  int videosInWindow(DateTime now) => _recent(now).length;
  int videosLeft(DateTime now) => math.max(0, videosPerHour - videosInWindow(now));
  bool canWatch(DateTime now) => videosLeft(now) > 0;

  /// When the next video becomes available, or null when one is available now.
  DateTime? nextAvailableAt(DateTime now) {
    final r = _recent(now);
    if (r.length < videosPerHour) return null;
    return r[r.length - videosPerHour].add(window);
  }

  /// One video of the two needed to start ad-free time has been watched and is still remembered.
  bool hasPendingFirst(DateTime now) =>
      firstVideoAt != null &&
      !firstVideoAt!.isAfter(now) &&
      now.difference(firstVideoAt!) < pendingValidFor &&
      !isAdFree(now);

  /// Records one finished video.
  (RewardState, RewardOutcome) record(DateTime now) {
    final recent = _recent(now)..add(now);
    if (isAdFree(now)) {
      return (
        RewardState(adFreeUntil: adFreeUntil!.add(perVideo), videos: recent),
        RewardOutcome.extended,
      );
    }
    if (hasPendingFirst(now)) {
      return (
        RewardState(adFreeUntil: now.add(perVideo * startVideos), videos: recent),
        RewardOutcome.startedAdFree,
      );
    }
    return (RewardState(firstVideoAt: now, videos: recent), RewardOutcome.firstOfTwo);
  }

  String encode() => jsonEncode({
        'v': version,
        'until': adFreeUntil?.millisecondsSinceEpoch,
        'first': firstVideoAt?.millisecondsSinceEpoch,
        'videos': videos.map((t) => t.millisecondsSinceEpoch).toList(),
      });

  static RewardState decode(String? raw, {required DateTime now}) {
    if (raw == null || raw.isEmpty) return empty;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      if (m['v'] != version) return empty;
      DateTime? until = m['until'] == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch((m['until'] as num).toInt());
      if (until != null && (!until.isAfter(now) || until.isAfter(now.add(maxAhead)))) {
        until = null;
      }
      var first = m['first'] == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch((m['first'] as num).toInt());
      if (first != null &&
          (first.isAfter(now) || now.difference(first) >= pendingValidFor || until != null)) {
        first = null;
      }
      final videos = <DateTime>[
        for (final v in (m['videos'] as List? ?? const []))
          DateTime.fromMillisecondsSinceEpoch((v as num).toInt()),
      ].where((t) => !t.isAfter(now) && now.difference(t) < window).toList();
      return RewardState(adFreeUntil: until, firstVideoAt: first, videos: videos);
    } catch (_) {
      return empty;
    }
  }
}
