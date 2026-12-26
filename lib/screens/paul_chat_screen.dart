import '../services/interstitial_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../models/plant_model.dart';
import '../providers/plant_provider.dart';
import '../services/ai/ai_client.dart';
import '../services/ai/ai_settings.dart';
import '../services/paul_ai_service.dart';
import '../l10n/l10n_ext.dart';
import '../utils/constants.dart';
import '../utils/phosphor_icons.dart';
import '../services/offline/care_guide.dart';
import '../services/offline/paul_offline.dart';
import '../l10n/app_localizations.dart';
import '../services/offline/symptom_checker.dart';
import 'ai_setup_screen.dart';
import 'symptom_checker_screen.dart';

class PaulChatScreen extends StatefulWidget {
  final PlantProvider plantProvider;
  final Plant? plant;

  const PaulChatScreen({
    super.key,
    required this.plantProvider,
    this.plant,
  });

  @override
  State<PaulChatScreen> createState() => _PaulChatScreenState();
}

class _PaulChatScreenState extends State<PaulChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _lastQuestionKey = GlobalKey();
  final _aiService = PaulAIService();
  final _messages = <ChatMessage>[];
  bool _isTyping = false;

  bool _greeted = false;

  // Offline mode (no AI key): answers come from the care guide and the Symptom Checker.
  CareEntry? _careEntry;
  String? _plantLabel;
  SymptomChecker? _symptoms;
  String? _symptomsLang;
  final Map<int, List<PaulAction>> _actions = {};

  @override
  void initState() {
    super.initState();
    _aiService.setPlantsContext(widget.plantProvider.activePlants);
    if (widget.plant != null) _aiService.setFocusedPlant(widget.plant!);
    CareGuide.instance.load().then((_) {
      if (mounted && widget.plant != null) _choosePlant(widget.plant!);
    });
  }

  void _choosePlant(Plant plant) {
    setState(() {
      _plantLabel = plant.name;
      _careEntry = CareGuide.instance.lookupLatin(plant.species);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_greeted) {
      _greeted = true;
      _aiService.languageName = appLanguageName(context);
      _messages.add(ChatMessage(role: 'model', text: _greeting()));
    }
    final lang = Localizations.localeOf(context).languageCode;
    if (_symptomsLang != lang) {
      _symptomsLang = lang;
      SymptomChecker.load(lang: lang).then((c) {
        if (mounted) setState(() => _symptoms = c);
      }).catchError((Object _) {});
    }
  }

  @override
  void dispose() {
    InterstitialService.leaving(); // chat closed
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _greeting() {
    return widget.plant != null
        ? context.l10n.paulGreetingPlant(widget.plant!.name)
        : context.l10n.paulGreeting;
  }

  void _addPaulMessage(String text) {
    setState(() => _messages.add(ChatMessage(role: 'model', text: text)));
  }

  Future<void> _send([String? preset]) async {
    final text = (preset ?? _controller.text).trim();
    if (text.isEmpty || _isTyping) return;
    HapticFeedback.lightImpact();

    setState(() {
      _messages.add(ChatMessage(role: 'user', text: text));
      _isTyping = true;
      _controller.clear();
    });
    _scrollToBottom();

    String response;
    try {
      response = await _aiService.sendMessage(text);
    } on AiException catch (e) {
      if (!mounted) return;
      response = e.kind == AiErrorKind.noKey
          ? context.l10n.paulNeedsConnection
          : context.l10n.paulCouldNotAnswer(e.localized(context.l10n));
    }
    if (!mounted) return;
    setState(() {
      _messages.add(ChatMessage(role: 'model', text: response));
      _isTyping = false;
    });
    _scrollToBottom();
  }

  void _scrollToLastQuestion() {
    Future.delayed(const Duration(milliseconds: 150), () {
      final target = _lastQuestionKey.currentContext;
      if (target != null && target.mounted) {
        Scrollable.ensureVisible(target,
            duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _clear() {
    HapticFeedback.mediumImpact();
    setState(() {
      _messages.clear();
      _actions.clear();
      _aiService.clearMemory();
    });
    _addPaulMessage(_greeting());
  }

  // ---- Offline answers ------------------------------------------------------------------

  List<(PaulQuestion, String)> _offlineQuestions() {
    final l = context.l10n;
    return [
      (PaulQuestion.water, l.paulStarter1),
      (PaulQuestion.feed, l.paulStarter5),
      (PaulQuestion.light, l.paulStarter3),
      (PaulQuestion.yellow, l.paulStarter2),
      (PaulQuestion.repot, l.paulStarter4),
    ];
  }

  String _answerText(PaulAnswer a) {
    final l = context.l10n;
    final name = _plantLabel ?? '';
    switch (a.kind) {
      case PaulAnswerKind.water:
        return l.paulAnsWater(name, a.days!);
      case PaulAnswerKind.feed:
        return l.paulAnsFeed(name, a.days!);
      case PaulAnswerKind.feedNone:
        return l.paulAnsFeedNone(name);
      case PaulAnswerKind.light:
        final base = switch (a.light!) {
          CareLight.low => l.paulAnsLightLow(name),
          CareLight.medium => l.paulAnsLightMedium(name),
          CareLight.brightIndirect => l.paulAnsLightBright(name),
          CareLight.direct => l.paulAnsLightDirect(name),
        };
        return '$base ${l.paulAnsLightMore}';
      case PaulAnswerKind.yellow:
        return l.paulAnsYellow;
      case PaulAnswerKind.repot:
        return l.paulAnsRepot;
      case PaulAnswerKind.needPlant:
        return l.paulAnsNeedPlant;
      case PaulAnswerKind.noData:
        return l.paulAnsNoData(name);
    }
  }

  void _askOffline(PaulQuestion q, String questionText) {
    HapticFeedback.selectionClick();
    final a = PaulOffline.answer(q, entry: _careEntry, hasPlant: _plantLabel != null);
    final text = _answerText(a);
    setState(() {
      _messages.add(ChatMessage(role: 'user', text: questionText));
      _messages.add(ChatMessage(role: 'model', text: text));
      if (a.actions.isNotEmpty) _actions[_messages.length - 1] = a.actions;
    });
    if (_largeText(context)) {
      // The bar scrolls with the chat here, so the bottom would push the answer out of view.
      _scrollToLastQuestion();
    } else {
      _scrollToBottom();
    }
  }

  String? _problemName(String id) {
    final c = _symptoms;
    if (c == null) return null;
    for (final p in c.problems) {
      if (p.id == id) return p.name;
    }
    return null;
  }

  String? _actionLabel(PaulAction a) {
    final l = context.l10n;
    switch (a) {
      case PaulAction.symptomChecker:
        return l.paulActOpenChecker;
      case PaulAction.choosePlant:
        return l.paulPickPlant;
      case PaulAction.searchPlants:
        return l.paulSearchPlants;
      case PaulAction.problemTooLittleLight:
      case PaulAction.problemTooMuchLight:
      case PaulAction.problemRootBound:
        return _problemName(PaulOffline.problemIds[a]!);
    }
  }

  void _runAction(PaulAction a) {
    switch (a) {
      case PaulAction.symptomChecker:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SymptomCheckerScreen(
              plantName: _plantLabel,
              initialSelected: const {PaulOffline.yellowingOptionId},
            ),
          ),
        );
      case PaulAction.choosePlant:
      case PaulAction.searchPlants:
        _pickPlant();
      case PaulAction.problemTooLittleLight:
      case PaulAction.problemTooMuchLight:
      case PaulAction.problemRootBound:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SymptomCheckerScreen(showProblemId: PaulOffline.problemIds[a]),
          ),
        );
    }
  }

  Future<void> _pickPlant() async {
    final pick = await showModalBottomSheet<_PlantPick>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PlantPickerSheet(
        plants: widget.plantProvider.activePlants,
        lang: Localizations.localeOf(context).languageCode,
      ),
    );
    if (pick == null || !mounted) return;
    setState(() {
      _plantLabel = pick.label;
      _careEntry = pick.entry;
    });
  }

  void _openSymptomChecker() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SymptomCheckerScreen(plantName: _plantLabel)),
    );
  }

  void _openSetup() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AiSetupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final sub = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    return ListenableBuilder(
      listenable: AiSettings.instance,
      builder: (context, _) {
        final ai = AiSettings.instance;
        final ready = ai.isConfigured;

        return Scaffold(
          backgroundColor: isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimary,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              tooltip: context.l10n.backLabel,
              icon: Icon(PhosphorBold.arrowLeft, color: ink),
              onPressed: () => Navigator.pop(context),
            ),
            titleSpacing: 0,
            title: Row(
              children: [
                const _PaulAvatar(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Paul',
                          style: AppTypography.title1.copyWith(color: ink, fontSize: 20)),
                      Text(
                        ready
                            ? (ai.provider?.name ?? context.l10n.connectedLabel)
                            : context.l10n.paulWorksOffline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.caption.copyWith(color: sub),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: context.l10n.clearChat,
                icon: Icon(PhosphorRegular.trash, color: ink),
                onPressed: _clear,
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: Column(
            children: [
              if (!ready)
                _PlantChipRow(
                  isDark: isDark,
                  label: _plantLabel ?? context.l10n.paulPickPlant,
                  chosen: _plantLabel != null,
                  onTap: _pickPlant,
                ),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  // Keeps the newest question built so it can be scrolled to.
                  cacheExtent: 2000,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.md,
                  ),
                  // At large text the pinned bar would leave no room for the chat, so it
                  // scrolls with it instead.
                  itemCount: _messages.length + 1 + (!ready && _largeText(context) ? 1 : 0),
                  itemBuilder: (context, i) {
                    if (i > _messages.length) {
                      return _OfflineBar(
                        isDark: isDark,
                        stacked: true,
                        onKey: _openSetup,
                        onProblem: _openSymptomChecker,
                      );
                    }
                    if (i == _messages.length) {
                      if (!ready) {
                        final qs = _offlineQuestions();
                        return _Starters(
                          isDark: isDark,
                          items: [for (final q in qs) q.$2],
                          onPick: (text) {
                            for (final q in qs) {
                              if (q.$2 == text) {
                                _askOffline(q.$1, text);
                                return;
                              }
                            }
                          },
                        );
                      }
                      if (ready && _messages.length == 1 && !_isTyping) {
                        return _Starters(
                          isDark: isDark,
                          items: [
                            context.l10n.paulStarter1,
                            context.l10n.paulStarter2,
                            context.l10n.paulStarter3,
                            context.l10n.paulStarter4,
                          ],
                          onPick: _send,
                        );
                      }
                      return const SizedBox.shrink();
                    }
                    final acts = _actions[i];
                    Widget bubble = _MessageBubble(msg: _messages[i], isDark: isDark);
                    if (i == _messages.lastIndexWhere((m) => m.role == 'user')) {
                      bubble = KeyedSubtree(key: _lastQuestionKey, child: bubble);
                    }
                    if (acts == null) return bubble;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bubble,
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: [
                              for (final a in acts)
                                if (_actionLabel(a) != null)
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
                                    onPressed: () => _runAction(a),
                                    child: Text(_actionLabel(a)!),
                                  ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              if (_isTyping) _TypingIndicator(isDark: isDark),
              if (ready)
                _InputBar(
                  controller: _controller,
                  isDark: isDark,
                  enabled: true,
                  onSend: _send,
                )
              else if (!_largeText(context))
                _OfflineBar(
                  isDark: isDark,
                  onKey: _openSetup,
                  onProblem: _openSymptomChecker,
                ),
            ],
          ),
        );
      },
    );
  }
}

bool _largeText(BuildContext context) => MediaQuery.textScalerOf(context).scale(16) > 16 * 1.3;

class _PaulAvatar extends StatelessWidget {
  const _PaulAvatar();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.accentLight : AppColors.accent;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: accent.withOpacity(0.14),
        shape: BoxShape.circle,
      ),
      child: Icon(PhosphorFill.leaf, color: accent, size: 22),
    );
  }
}

class _Starters extends StatelessWidget {
  final bool isDark;
  final List<String> items;
  final ValueChanged<String> onPick;
  const _Starters({
    required this.isDark,
    required this.items,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDark ? AppColors.accentLight : AppColors.accent;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final q in items)
            Semantics(
              button: true,
              label: q,
              child: Material(
                color: Colors.transparent,
                shape: StadiumBorder(side: BorderSide(color: accent.withOpacity(0.5))),
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  onTap: () => onPick(q),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    child: Text(q, style: AppTypography.callout.copyWith(color: accent)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage msg;
  final bool isDark;

  const _MessageBubble({required this.msg, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final isUser = msg.role == 'user';
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: AppSpacing.md,
          left: isUser ? 48 : 0,
          right: isUser ? 0 : 48,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? (isDark ? AppColors.accentLight : AppColors.forest)
              : (isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary),
          border: isUser
              ? null
              : Border.all(
                  color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtle,
                ),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(AppRadii.lg),
            topRight: const Radius.circular(AppRadii.lg),
            bottomLeft: Radius.circular(isUser ? AppRadii.lg : AppRadii.sm),
            bottomRight: Radius.circular(isUser ? AppRadii.sm : AppRadii.lg),
          ),
        ),
        child: isUser
            ? Text(
                msg.text,
                style: AppTypography.body.copyWith(
                  color: isDark ? AppColors.bgPrimaryDark : Colors.white,
                  height: 1.4,
                ),
              )
            : MarkdownBody(
                data: msg.text,
                styleSheet: MarkdownStyleSheet(
                  p: AppTypography.body.copyWith(color: ink, height: 1.4),
                  strong: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ink,
                    height: 1.4,
                  ),
                  listBullet: AppTypography.body.copyWith(
                    color: isDark ? AppColors.accentLight : AppColors.accent,
                  ),
                ),
              ),
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  final bool isDark;
  const _TypingIndicator({required this.isDark});

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = widget.isDark ? AppColors.textTertiaryDark : AppColors.textTertiary;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: AppSpacing.lg, bottom: AppSpacing.md),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: widget.isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(
            color: widget.isDark ? AppColors.borderSubtleDark : AppColors.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            return AnimatedBuilder(
              animation: _ctrl,
              builder: (context, child) {
                final t = (_ctrl.value + i * 0.33) % 1.0;
                final bounce = t < 0.5 ? t * 2 : (1 - t) * 2;
                return Transform.translate(
                  offset: Offset(0, -5 * bounce),
                  child: Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    decoration: BoxDecoration(
                      color: dot.withOpacity(0.5 + 0.5 * bounce),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isDark;
  final bool enabled;
  final VoidCallback onSend;

  const _InputBar({
    required this.controller,
    required this.isDark,
    required this.enabled,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDark ? AppColors.accentLight : AppColors.accent;
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.md,
        right: AppSpacing.md,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.md,
        top: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtle,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              enabled: enabled,
              textCapitalization: TextCapitalization.sentences,
              minLines: 1,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: enabled ? context.l10n.askPaul : context.l10n.connectAiToChat,
                filled: true,
                fillColor: isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 12,
                ),
              ),
              onSubmitted: (_) => onSend(),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Semantics(
            button: true,
            label: context.l10n.sendLabel,
            child: Material(
              color: enabled ? accent : accent.withOpacity(0.35),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: enabled ? onSend : null,
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(
                    PhosphorFill.arrowUpRight,
                    size: 20,
                    color: isDark ? AppColors.bgPrimaryDark : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


/// What the person picked in the plant sheet.
class _PlantPick {
  final String label;
  final CareEntry? entry;
  const _PlantPick(this.label, this.entry);
}

/// "Choose a plant" chip above the offline chat.
class _PlantChipRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final bool chosen;
  final VoidCallback onTap;
  const _PlantChipRow({
    required this.isDark,
    required this.label,
    required this.chosen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, 0),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: ActionChip(
          avatar: Icon(PhosphorRegular.plant, size: 18, color: ink),
          label: Text(label,
              style: AppTypography.callout
                  .copyWith(color: ink, fontWeight: chosen ? FontWeight.w600 : FontWeight.w400)),
          onPressed: onTap,
          materialTapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
    );
  }
}

/// Bottom bar with no AI key: the two ways forward, and no dead input field.
class _OfflineBar extends StatelessWidget {
  final bool isDark;
  final bool stacked;
  final VoidCallback onKey;
  final VoidCallback onProblem;
  const _OfflineBar({required this.isDark, this.stacked = false, required this.onKey, required this.onProblem});

  // Rounded corners, not a pill, so wrapped labels stay inside the button.
  static final _shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));

  Widget _keyButton(AppLocalizations l) => SizedBox(
        width: double.infinity,
        child: FilledButton(
          style: FilledButton.styleFrom(
              minimumSize: const Size(48, 52), padding: const EdgeInsets.all(12), shape: _shape),
          onPressed: onKey,
          child: Text(l.offUseKey, textAlign: TextAlign.center),
        ),
      );

  Widget _problemButton(AppLocalizations l) => SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
              minimumSize: const Size(48, 52), padding: const EdgeInsets.all(12), shape: _shape),
          onPressed: onProblem,
          child: Text(l.paulCheckProblem, textAlign: TextAlign.center),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l.offUseKeySub,
              textAlign: TextAlign.center,
              style: AppTypography.footnote.copyWith(
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (stacked) ...[
              _keyButton(l),
              const SizedBox(height: AppSpacing.sm),
              _problemButton(l),
            ] else
              Row(
                children: [
                  Expanded(child: _keyButton(l)),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: _problemButton(l)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Pick a saved plant, or search the care guide by name.
class _PlantPickerSheet extends StatefulWidget {
  final List<Plant> plants;
  final String lang;
  const _PlantPickerSheet({required this.plants, required this.lang});

  @override
  State<_PlantPickerSheet> createState() => _PlantPickerSheetState();
}

class _PlantPickerSheetState extends State<_PlantPickerSheet> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final matches = _query.trim().isEmpty
        ? const <CareEntry>[]
        : CareGuide.instance.search(_query, limit: 8, lang: widget.lang);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
            children: [
              Text(l.paulPickPlantTitle, style: AppTypography.title2),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _search,
                // With no saved plants the search is the only way in, so it is ready to type.
                autofocus: widget.plants.isEmpty,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: l.paulSearchPlants,
                  prefixIcon: const Icon(PhosphorRegular.magnifyingGlass),
                ),
              ),
              for (final e in matches)
                ListTile(
                  minVerticalPadding: 12,
                  title: Text(e.commonIn(widget.lang)),
                  subtitle: Text(e.species,
                      style: const TextStyle(fontStyle: FontStyle.italic)),
                  onTap: () => Navigator.pop(
                      context, _PlantPick(e.commonIn(widget.lang), e)),
                ),
              if (widget.plants.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Text(l.paulYourGarden, style: AppTypography.caption),
                for (final plant in widget.plants)
                  ListTile(
                    minVerticalPadding: 12,
                    title: Text(plant.name),
                    subtitle: (plant.species == null || plant.species!.isEmpty)
                        ? null
                        : Text(plant.species!,
                            style: const TextStyle(fontStyle: FontStyle.italic)),
                    onTap: () => Navigator.pop(
                      context,
                      _PlantPick(plant.name, CareGuide.instance.lookupLatin(plant.species)),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
