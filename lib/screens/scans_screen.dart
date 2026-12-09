import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/scan_record.dart';
import '../providers/plant_provider.dart';
import '../services/scan_store.dart';
import '../l10n/l10n_ext.dart';
import '../utils/constants.dart';
import '../utils/phosphor_icons.dart';
import '../widgets/scan_widgets.dart';
import 'offline_identify_screen.dart';
import '../widgets/symptom_entry_card.dart';
import 'scan_screen.dart';

/// Every saved scan, newest first.
class ScansScreen extends StatelessWidget {
  final PlantProvider plantProvider;
  const ScansScreen({super.key, required this.plantProvider});

  Future<void> _confirmDelete(BuildContext context, ScanRecord s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.deleteScanTitle),
        content: Text(ctx.l10n.deleteScanMessage(s.displayName(ctx.l10n))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      HapticFeedback.mediumImpact();
      await ScanStore.instance.delete(s);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimary,
      appBar: AppBar(title: Text(context.l10n.myScans)),
      body: ListenableBuilder(
        listenable: ScanStore.instance,
        builder: (context, _) {
          final scans = ScanStore.instance.scans;
          if (scans.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(PhosphorRegular.leaf, size: 48, color: sub),
                    const SizedBox(height: AppSpacing.md),
                    Text(context.l10n.noScansTitle,
                        style: AppTypography.title1.copyWith(color: ink)),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.noScansMessage,
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(color: sub),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const SymptomEntryCard(),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.xxl,
            ),
            itemCount: scans.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, i) {
              if (i == 0) return const SymptomEntryCard();
              final s = scans[i - 1];
              return Material(
                color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => s.isOnDevice
                          ? OfflineIdentifyScreen(
                              plantProvider: plantProvider,
                              imagePath: s.imagePath,
                              record: s,
                            )
                          : ScanScreen(
                              plantProvider: plantProvider,
                              record: s,
                            ),
                    ),
                  ),
                  child: Ink(
                    padding: const EdgeInsets.all(AppSpacing.sm + 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(
                        color: isDark
                            ? AppColors.borderSubtleDark
                            : AppColors.borderSubtle,
                      ),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                          child: SizedBox(
                            width: 84,
                            height: 84,
                            child: ScanThumb(scan: s),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.displayName(context.l10n),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.title1.copyWith(
                                  color: ink,
                                  fontSize: 18,
                                ),
                              ),
                              if (s.latinName != null)
                                Text(
                                  s.latinName!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.latin.copyWith(color: sub),
                                ),
                              const SizedBox(height: 6),
                              // A Wrap, not a Row: in a narrow tile (for example French "Sur ce
                              // téléphone" next to the date) the date moves to the next line
                              // instead of overflowing.
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  if (s.isOnDevice)
                                    _OnDeviceChip(isDark: isDark)
                                  else
                                    ScanHealthPill(
                                        health: s.health, compact: true),
                                  Text(
                                    scanDateLabel(context, s.createdAt),
                                    style: AppTypography.caption.copyWith(color: sub),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: context.l10n.deleteScanTooltip,
                          icon: Icon(PhosphorRegular.trash, size: 20, color: sub),
                          onPressed: () => _confirmDelete(context, s),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Marks a scan that was identified on this phone. Health is not checked there,
/// so no health pill is shown.
class _OnDeviceChip extends StatelessWidget {
  final bool isDark;
  const _OnDeviceChip({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final accent = isDark ? AppColors.accentLight : AppColors.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(PhosphorFill.shieldCheck, size: 12, color: accent),
          const SizedBox(width: 4),
          Text(context.l10n.scanOnDevice,
              style: AppTypography.caption.copyWith(color: accent)),
        ],
      ),
    );
  }
}
