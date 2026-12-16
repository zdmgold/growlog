import '../services/interstitial_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/ai/ai_client.dart';
import '../services/ai/ai_providers.dart';
import '../services/ai/ai_settings.dart';
import '../l10n/l10n_ext.dart';
import '../utils/constants.dart';
import '../utils/phosphor_icons.dart';

/// Pick a provider, paste a key, tap Connect. The app tests the key and picks
/// a working model by itself.
class AiSetupScreen extends StatefulWidget {
  const AiSetupScreen({super.key});

  @override
  State<AiSetupScreen> createState() => _AiSetupScreenState();
}

class _AiSetupScreenState extends State<AiSetupScreen> {
  final _settings = AiSettings.instance;
  final _keyController = TextEditingController();
  AiProvider? _selected;
  bool _busy = false;
  bool _showKey = false;
  String _status = '';
  String? _error;

  @override
  void initState() {
    super.initState();
    _selected = _settings.provider;
  }

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text != null && text.isNotEmpty) {
      setState(() => _keyController.text = text);
    }
  }

  Future<void> _openKeyPage(AiProvider p) async {
    final ok = await launchUrl(
      Uri.parse(p.keyUrl),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.openKeyPageFallback(p.keyUrl))),
      );
    }
  }

  void _onStatus(String s) {
    if (mounted) setState(() => _status = s);
  }

  /// Runs a connect action with the busy state and a localized error.
  Future<void> _guard(Future<void> Function() action, {bool clearKey = false}) async {
    if (_busy) return;
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    setState(() {
      _busy = true;
      _error = null;
      _status = context.l10n.aiStarting;
    });
    try {
      await action();
      if (!mounted) return;
      if (clearKey) _keyController.clear();
      setState(() {
        _busy = false;
        _status = '';
      });
    } on AiException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _status = '';
        _error = e.localized(context.l10n);
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _status = '';
        _error = context.l10n.somethingWentWrong;
      });
    }
  }

  Future<void> _connect() async {
    InterstitialService.countMoment();
    final p = _selected;
    if (p == null) return;
    await _guard(() => _settings.connect(p, _keyController.text, onStatus: _onStatus),
        clearKey: true);
  }

  /// Switches to a provider whose key is already saved. No test call when its model is known.
  Future<void> _useSaved(AiProvider p) async {
    InterstitialService.countMoment();
    if (_busy) return;
    if (await _settings.useProvider(p.id)) {
      if (mounted) setState(() => _error = null);
      return;
    }
    await _guard(() => _settings.connectSaved(p, onStatus: _onStatus));
  }

  Future<void> _removeSaved(AiProvider p) async {
    InterstitialService.countMoment();
    await _settings.removeKey(p.id);
    if (!mounted) return;
    setState(() {
      _error = null;
      if (_selected?.id == p.id) _selected = null;
    });
  }

  Future<void> _disconnect() async {
    await _settings.disconnect();
    if (!mounted) return;
    setState(() {
      _selected = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimary,
      appBar: AppBar(title: Text(context.l10n.connectAiTitle)),
      body: ListenableBuilder(
        listenable: _settings,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.xxl,
            ),
            children: [
              Text(
                context.l10n.aiSetupIntro,
                style: AppTypography.body.copyWith(color: sub),
              ),
              const SizedBox(height: AppSpacing.md),
              _InfoCard(
                isDark: isDark,
                icon: PhosphorFill.lockKey,
                text:
                    context.l10n.aiPrivacyNote,
              ),
              if (_settings.isConfigured) ...[
                const SizedBox(height: AppSpacing.md),
                _ConnectedCard(
                  settings: _settings,
                  isDark: isDark,
                  onDisconnect: _disconnect,
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              Text(
                _settings.isConfigured
                    ? context.l10n.switchProvider
                    : context.l10n.chooseProvider,
                style: AppTypography.title1.copyWith(color: ink),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final p in aiProviders)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _ProviderTile(
                    provider: p,
                    isDark: isDark,
                    selected: _selected?.id == p.id,
                    status: _settings.isActive(p.id)
                        ? _TileStatus.active
                        : (_settings.hasSavedKey(p.id) ? _TileStatus.saved : _TileStatus.none),
                    onTap: () => setState(() {
                      _selected = p;
                      _error = null;
                    }),
                    child: _selected?.id != p.id
                        ? null
                        : (_settings.isActive(p.id)
                            ? null
                            : (_settings.hasSavedKey(p.id)
                                ? _savedActions(p, isDark)
                                : _keyForm(p, isDark))),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _savedActions(AiProvider p, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              _error!,
              style: AppTypography.footnote.copyWith(
                color: isDark ? AppColors.errorDark : AppColors.error,
              ),
            ),
          ),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: _busy ? null : () => _useSaved(p),
            child: _busy
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(_status, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  )
                : Text(context.l10n.useThisProvider),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: _busy ? null : () => _removeSaved(p),
            child: Text(context.l10n.removeKey),
          ),
        ),
      ],
    );
  }

  Widget _keyForm(AiProvider p, bool isDark) {
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: _keyController,
          obscureText: !_showKey,
          enabled: !_busy,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _connect(),
          decoration: InputDecoration(
            hintText: context.l10n.pasteYourKey(p.name),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: _showKey ? context.l10n.hideKey : context.l10n.showKey,
                  icon: Icon(_showKey ? PhosphorRegular.eyeSlash : PhosphorRegular.eye),
                  onPressed: () => setState(() => _showKey = !_showKey),
                ),
                IconButton(
                  tooltip: context.l10n.pasteAction,
                  icon: const Icon(PhosphorRegular.clipboard),
                  onPressed: _paste,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            TextButton.icon(
              onPressed: () => _openKeyPage(p),
              icon: const Icon(PhosphorRegular.arrowSquareOut, size: 18),
              label: Text(context.l10n.getAKey),
            ),
            const Spacer(),
            Text(_hintText(context, p.hint), style: AppTypography.caption.copyWith(color: sub)),
          ],
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              _error!,
              style: AppTypography.footnote.copyWith(
                color: isDark ? AppColors.errorDark : AppColors.error,
              ),
            ),
          ),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: _busy ? null : _connect,
            child: _busy
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          _status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(PhosphorBold.plugsConnected, size: 20),
                      const SizedBox(width: 8),
                      Text(context.l10n.connectAction),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String text;
  const _InfoCard({required this.isDark, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final accent = isDark ? AppColors.accentLight : AppColors.accent;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.10),
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: accent),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              text,
              style: AppTypography.footnote.copyWith(
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectedCard extends StatelessWidget {
  final AiSettings settings;
  final bool isDark;
  final VoidCallback onDisconnect;
  const _ConnectedCard({
    required this.settings,
    required this.isDark,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    final ok = isDark ? AppColors.successDark : AppColors.success;
    final models = {
      ...settings.candidates,
      if (settings.model != null) settings.model!,
    }.toList();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: ok.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(PhosphorFill.checkCircle, color: ok, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.connectedToProvider(settings.provider?.name ?? ''),
                  style: AppTypography.title2.copyWith(color: ink),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (models.length > 1)
            DropdownButtonFormField<String>(
              value: settings.model,
              isExpanded: true,
              decoration: InputDecoration(labelText: context.l10n.modelLabel),
              items: [
                for (final m in models)
                  DropdownMenuItem(value: m, child: Text(m, overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (m) {
                if (m != null) settings.selectModel(m);
              },
            )
          else
            Text(context.l10n.modelNamed(settings.model ?? ''),
                style: AppTypography.footnote.copyWith(color: sub)),
          const SizedBox(height: AppSpacing.sm),
          if (!settings.supportsVision)
            Text(
              context.l10n.noVisionWarning,
              style: AppTypography.footnote.copyWith(
                color: isDark ? AppColors.warningDark : AppColors.watchText,
              ),
            ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onDisconnect,
              child: Text(context.l10n.removeKey),
            ),
          ),
        ],
      ),
    );
  }
}

enum _TileStatus { none, saved, active }

class _ProviderTile extends StatelessWidget {
  final AiProvider provider;
  final bool isDark;
  final bool selected;
  final _TileStatus status;
  final VoidCallback onTap;
  final Widget? child;

  const _ProviderTile({
    required this.provider,
    required this.isDark,
    required this.selected,
    required this.status,
    required this.onTap,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    final accent = isDark ? AppColors.accentLight : AppColors.accent;

    return Material(
      color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(
              color: selected
                  ? accent
                  : (isDark ? AppColors.borderSubtleDark : AppColors.borderSubtle),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    selected ? PhosphorFill.checkCircle : PhosphorRegular.plugsConnected,
                    size: 22,
                    color: selected ? accent : sub,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          provider.name,
                          style: AppTypography.title2.copyWith(color: ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _hintText(context, provider.hint),
                          style: AppTypography.caption.copyWith(color: sub),
                        ),
                      ],
                    ),
                  ),
                  if (status != _TileStatus.none)
                    Text(
                        status == _TileStatus.active
                            ? context.l10n.aiActive
                            : context.l10n.aiSaved,
                        style: AppTypography.caption.copyWith(color: accent)),
                ],
              ),
              if (child != null) child!,
            ],
          ),
        ),
      ),
    );
  }
}


String _hintText(BuildContext c, String hint) {
  final l = c.l10n;
  switch (hint) {
    case 'Pay as you go':
      return l.hintPayAsYouGo;
    case 'Free tier available':
      return l.hintFreeTier;
    case 'Check pricing':
      return l.hintCheckPricing;
    case 'Some free models':
      return l.hintSomeFree;
    default:
      return hint;
  }
}
