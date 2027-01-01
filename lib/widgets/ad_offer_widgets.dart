import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n_ext.dart';
import '../services/ad_free.dart';
import '../services/ad_offer_controller.dart';
import '../services/admob_service.dart';
import '../services/ad_rules.dart';
import '../services/interstitial_service.dart';
import '../services/notification_service.dart';
import '../services/rewarded_service.dart';
import '../utils/constants.dart';
import '../utils/error_handler.dart';
import '../utils/phosphor_icons.dart';
import 'ad_slot.dart';

/// Lets the chip and the sheet show a message from anywhere in the app.
final GlobalKey<ScaffoldMessengerState> adMessengerKey = GlobalKey<ScaffoldMessengerState>();

/// "4:42 pm" or "16:42", following the phone's 12 or 24-hour setting.
String adTimeText(BuildContext context, DateTime t) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(t),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

/// "Ad-free until 4:42 pm", or "...until tomorrow 4:42 pm" when the end is on the next day.
String adFreeUntilText(BuildContext context, DateTime until, DateTime now) {
  final time = adTimeText(context, until);
  final sameDay = until.year == now.year && until.month == now.month && until.day == now.day;
  return sameDay
      ? context.l10n.rewardAdFreeUntil(time)
      : context.l10n.rewardAdFreeUntilTomorrow(time);
}

/// The two lines and the button shown by the chip, the Home card and the Settings tile.
class OfferView {
  final String title;
  final String? subtitle;
  final String? button;
  const OfferView(this.title, this.subtitle, this.button);
}

OfferView buildOfferView(BuildContext context, RewardState s, DateTime now) {
  final l = context.l10n;
  if (!s.canWatch(now)) {
    final at = s.nextAvailableAt(now) ?? now;
    final capped = l.rewardCapped(adTimeText(context, at));
    if (s.isAdFree(now)) {
      return OfferView(adFreeUntilText(context, s.adFreeUntil!, now), capped, null);
    }
    return OfferView(capped, null, null);
  }
  final label = s.videosInWindow(now) > 0 ? l.rewardWatchMore : l.rewardWatch;
  if (s.isAdFree(now)) {
    return OfferView(adFreeUntilText(context, s.adFreeUntil!, now), l.rewardExtend, label);
  }
  return OfferView(
    l.rewardOfferTitle,
    s.hasPendingFirst(now) ? l.rewardProgress(1) : null,
    label,
  );
}

/// Plays one video and reports what happened. Used by every Watch button.
Future<void> watchRewardVideo() async {
  final result = await RewardedService.instance.show();
  AdOfferController.instance.afterWatch(result);
  final ctx = ErrorHandler.navigatorKey.currentContext;
  if (ctx == null || !ctx.mounted) return;
  final l = ctx.l10n;
  final now = DateTime.now();
  final s = RewardedService.instance.state;
  void say(String text) =>
      adMessengerKey.currentState?.showSnackBar(SnackBar(content: Text(text)));
  switch (result) {
    case RewardShowResult.notReady:
      say(l.rewardNotReady);
    case RewardShowResult.closedEarly:
      say(l.rewardClosedEarly);
    case RewardShowResult.cappedThisHour:
      say(l.rewardCapped(adTimeText(ctx, s.nextAvailableAt(now) ?? now)));
    case RewardShowResult.firstOfTwo:
      await showRewardSheet(ctx);
    case RewardShowResult.startedAdFree:
    case RewardShowResult.extended:
      if (s.adFreeUntil != null) say(adFreeUntilText(ctx, s.adFreeUntil!, now));
  }
}

/// Shown after the first of the two videos: "1 of 2 videos watched".
Future<void> showRewardSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final l = sheetContext.l10n;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.rewardOfferTitle, style: AppTypography.title2),
              const SizedBox(height: AppSpacing.sm),
              Text(l.rewardProgress(1), style: AppTypography.callout),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  watchRewardVideo();
                },
                child: Text(l.rewardWatch),
              ),
            ],
          ),
        ),
      );
    },
  );
}

bool get _offersAvailable => AdMobService.isSupported && !AdSlot.isPurchased;

/// The floating chip, placed above the content by [AdOfferHost].
class AdOfferChip extends StatelessWidget {
  const AdOfferChip({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([AdOfferController.instance, RewardedService.instance]),
      builder: (context, _) {
        if (AdOfferController.instance.chip == null || !_offersAvailable) {
          return const SizedBox.shrink();
        }
        final now = DateTime.now();
        final v = buildOfferView(context, RewardedService.instance.state, now);
        final scheme = Theme.of(context).colorScheme;
        return Material(
          color: scheme.inverseSurface,
          elevation: 6,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(v.title,
                              style: AppTypography.callout.copyWith(
                                  color: scheme.onInverseSurface, fontWeight: FontWeight.w600)),
                          if (v.subtitle != null)
                            Text(v.subtitle!,
                                style: AppTypography.footnote
                                    .copyWith(color: scheme.onInverseSurface)),
                        ],
                      ),
                    ),
                  ),
                  if (v.button != null)
                    TextButton(
                      onPressed: RewardedService.instance.loaded ? watchRewardVideo : null,
                      style: TextButton.styleFrom(
                        foregroundColor: scheme.inversePrimary,
                        minimumSize: const Size(48, 48),
                      ),
                      child: Text(v.button!),
                    ),
                  IconButton(
                    onPressed: AdOfferController.instance.dismissChip,
                    icon: Icon(PhosphorRegular.x,
                        color: scheme.onInverseSurface,
                        size: 18,
                        semanticLabel: MaterialLocalizations.of(context).closeButtonTooltip),
                    constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Wraps the whole app: shows the chip above the content, reloads ads when the app comes back,
/// and counts the app being closed or sent to the background as a moment (it never fires an ad).
class AdOfferHost extends StatefulWidget {
  final Widget child;
  const AdOfferHost({super.key, required this.child});

  @override
  State<AdOfferHost> createState() => _AdOfferHostState();
}

class _AdOfferHostState extends State<AdOfferHost> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AdOfferController.instance.start();
    InterstitialService.countMoment(); // app open
    NotificationService.remindersBlocked.addListener(_showReminderHint);
  }

  /// Reminders are off and the phone will not ask again: say so once, with a way to fix it.
  bool _hinted = false;

  Future<void> _showReminderHint() async {
    if (!NotificationService.remindersBlocked.value) return;
    NotificationService.remindersBlocked.value = false;
    if (_hinted) return; // once per run, so repeated care taps do not nag
    _hinted = true;
    // Saving a plant can also bring up a full-screen ad. Wait until it has closed, so the
    // line is not used up behind it.
    await Future<void>.delayed(const Duration(seconds: 2));
    while (InterstitialService.isShowing) {
      await Future<void>.delayed(const Duration(seconds: 1));
    }
    if (!mounted) return;
    final ctx = ErrorHandler.navigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return;
    final l = ctx.l10n;
    adMessengerKey.currentState?.showSnackBar(SnackBar(
      content: Text(l.remindersOffHint),
      duration: const Duration(seconds: 8),
      action: SnackBarAction(
        label: l.remindersOpenSettings,
        onPressed: () => AppSettings.openAppSettings(type: AppSettingsType.notification),
      ),
    ));
  }

  @override
  void dispose() {
    NotificationService.remindersBlocked.removeListener(_showReminderHint);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      InterstitialService.retryOnResume();
      RewardedService.instance.retryOnResume();
    } else if (state == AppLifecycleState.paused) {
      InterstitialService.countMoment(); // app exit or background
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        PositionedDirectional(
          start: AppSpacing.md,
          end: AppSpacing.md,
          bottom: MediaQuery.paddingOf(context).bottom + 172,
          child: const AdOfferChip(),
        ),
      ],
    );
  }
}

/// Any page change can fire a pending in-place moment.
class AdNavObserver extends NavigatorObserver {
  void _changed(Route<dynamic> route) {
    if (route is PageRoute) InterstitialService.onScreenChange();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _changed(route);
    // A screen pushed over Home hides the Home card, so the chip may show there.
    if (route is PageRoute && previousRoute != null) AdOfferController.instance.routePushed();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _changed(route);
    if (route is PageRoute && previousRoute != null) AdOfferController.instance.routePopped();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (newRoute != null) _changed(newRoute);
  }
}

/// The two lines and the Watch button, as a card on Home. The X hides the card only; it returns
/// after the next interstitial closes.
class RewardOfferCard extends StatelessWidget {
  const RewardOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge(
          [AdOfferController.instance, RewardedService.instance, AdFree.active]),
      builder: (context, _) {
        final s = RewardedService.instance.state;
        final now = DateTime.now();
        final r = RewardedService.instance;
        if (!AdOfferController.instance.cardEligible) return const SizedBox.shrink();
        final v = buildOfferView(context, s, now);
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
          child: Container(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(v.title,
                            style: AppTypography.callout.copyWith(fontWeight: FontWeight.w600)),
                        if (v.subtitle != null) Text(v.subtitle!, style: AppTypography.footnote),
                      ],
                    ),
                  ),
                ),
                if (v.button != null)
                  TextButton(
                    onPressed: r.loaded ? watchRewardVideo : null,
                    style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                    child: Text(v.button!),
                  ),
                IconButton(
                  onPressed: AdOfferController.instance.hideCard,
                  icon: Icon(PhosphorRegular.x,
                      size: 18,
                      semanticLabel: MaterialLocalizations.of(context).closeButtonTooltip),
                  constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// The same two lines as a row in Settings, next to Remove Ads.
class RewardSettingsTile extends StatelessWidget {
  const RewardSettingsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([RewardedService.instance, AdFree.active]),
      builder: (context, _) {
        if (!_offersAvailable) return const SizedBox.shrink();
        final r = RewardedService.instance;
        final v = buildOfferView(context, r.state, DateTime.now());
        return Padding(
          padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
          child: Row(
            children: [
              const Icon(PhosphorRegular.clock, size: 22),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(v.title, style: AppTypography.body),
                      if (v.subtitle != null) Text(v.subtitle!, style: AppTypography.footnote),
                    ],
                  ),
                ),
              ),
              if (v.button != null)
                TextButton(
                  onPressed: r.loaded ? watchRewardVideo : null,
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  child: Text(v.button!),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Wrap a screen to count and fire a "leaving" moment when it closes.
class AdLeaveMoment extends StatefulWidget {
  final Widget child;
  const AdLeaveMoment({super.key, required this.child});

  @override
  State<AdLeaveMoment> createState() => _AdLeaveMomentState();
}

class _AdLeaveMomentState extends State<AdLeaveMoment> {
  @override
  void dispose() {
    InterstitialService.leaving();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
