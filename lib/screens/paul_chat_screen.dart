import '../services/interstitial_service.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../models/plant_model.dart';
import '../models/scan_record.dart';
import '../services/offline/offline_model_service.dart';
import '../services/scan_service.dart';
import '../utils/image_prep.dart';
import '../utils/image_sizes.dart';
import '../widgets/identifier_gate_sheet.dart';
import 'camera_screen.dart';
import '../providers/plant_provider.dart';
import '../services/ai/ai_client.dart';
import '../services/ai/ai_settings.dart';
import '../services/paul_ai_service.dart';
import '../l10n/l10n_ext.dart';
import '../utils/constants.dart';
import '../utils/phosphor_icons.dart';
import '../services/offline/care_guide.dart';
import '../services/offline/identify_math.dart';
import '../services/offline/paul_offline.dart';
import '../services/offline/symptom_checker.dart';
import 'ai_setup_screen.dart';
import 'symptom_checker_screen.dart';

class PaulChatScreen extends StatefulWidget {
  final PlantProvider plantProvider;
  final Plant? plant;

  /// Set when Paul is opened from a scan result, so he knows what was found.
  final ScanRecord? scan;

  const PaulChatScreen({
    super.key,
    required this.plantProvider,
    this.plant,
    this.scan,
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

  /// A few tips, shown after the greeting or a photo result until the person writes.
  bool _showTips = true;

  /// The scan the tips are about, when there is one.
  ScanRecord? _scan;

  /// Closest matches to pick from when an offline identification is unsure.
  List<SpeciesGuess> _choices = const [];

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
      if (!mounted) return;
      if (widget.plant != null) _choosePlant(widget.plant!);
      final scan = _scan;
      if (scan != null) _careEntry = CareGuide.instance.lookupLatin(scan.latinName);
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
      final scan = widget.scan;
      if (scan != null && scan.isPlant) _showScan(scan);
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
      _showTips = false;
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
      _showTips = true;
      _scan = null;
      _choices = const [];
      _plantLabel = null;
      _careEntry = null;
      _keyButtonAt = null;
    });
    if (widget.plant != null) _choosePlant(widget.plant!);
    _addPaulMessage(_greeting());
  }

  // ---- Photos ---------------------------------------------------------------------------

  /// Says what a scan found and keeps it for follow-up questions.
  void _showScan(ScanRecord r) {
    _scan = r;
    _plantLabel = r.commonName;
    _careEntry = CareGuide.instance.lookupLatin(r.latinName);
    _aiService.setScanNote(r);
    _messages.add(ChatMessage(role: 'model', text: _scanText(r)));
    _showTips = true;
  }

  String _scanText(ScanRecord r) {
    final l = context.l10n;
    final health = switch (r.health) {
      ScanHealth.healthy => l.healthHealthy,
      ScanHealth.watch => l.healthWatch,
      ScanHealth.attention => l.healthAttention,
    };
    final b = StringBuffer('**${r.commonName}**');
    if (r.latinName != null) b.write(' (*${r.latinName}*)');
    b.write('\n\n$health');
    if (r.hasIssue) b.write(': ${r.issue}');
    if (r.summary.isNotEmpty) b.write('\n\n${r.summary}');
    if (r.treatment.isNotEmpty) {
      b.write('\n\n**${l.whatToDo}**\n');
      b.write(r.treatment.toSet().map((t) => '- $t').join('\n'));
    }
    if (r.incomplete) b.write('\n\n${l.scanDetailsMissing}');
    return b.toString();
  }

  Future<void> _addPhoto() async {
    if (_isTyping) return;
    // Drop the field's focus itself, or the keyboard comes back after the camera closes.
    FocusManager.instance.primaryFocus?.unfocus();
    // Without a key only the downloaded model can look at a photo.
    if (!AiSettings.instance.isConfigured && !OfflineModelService.instance.isInstalled) {
      final ok = await showIdentifierGate(context);
      if (!ok || !mounted) return;
    }
    final shot = await Navigator.push<CameraResult>(
      context,
      MaterialPageRoute(fullscreenDialog: true, builder: (_) => const CameraScreen()),
    );
    if (shot == null || !mounted) return;
    final ai = AiSettings.instance;
    final offline = OfflineModelService.instance.isInstalled;
    setState(() {
      _showTips = false;
      _choices = const [];
      _messages.add(ChatMessage(role: 'user', text: '', imagePath: shot.path));
      _isTyping = true;
    });
    _scrollToBottom();
    if (ai.isConfigured && ai.supportsVision) {
      await _askAiAboutPhoto(shot.path);
    } else if (offline) {
      await _identifyOffline(shot.path);
    } else {
      // A key whose model cannot see pictures, and no downloaded model to fall back on.
      _reply(ai.isConfigured
          ? const AiException('', kind: AiErrorKind.noVision).localized(context.l10n)
          : context.l10n.offIdentifyError);
    }
  }

  void _reply(String text, {List<PaulAction>? actions}) {
    if (!mounted) return;
    setState(() {
      _messages.add(ChatMessage(role: 'model', text: text));
      if (actions != null) _actions[_messages.length - 1] = actions;
      _isTyping = false;
    });
    _scrollToBottom();
  }

  Future<void> _askAiAboutPhoto(String path) async {
    final languageName = appLanguageName(context);
    try {
      final bytes = await compute(prepareImageForAi, path);
      var rec = await ScanService.analyze(
        bytes,
        id: 'chat',
        imagePath: path,
        languageName: languageName,
      );
      if (!rec.isPlant) {
        if (mounted) _reply('${context.l10n.notAPlantTitle}. ${context.l10n.notAPlantMessage}');
        return;
      }
      String? deviceTop;
      if (OfflineModelService.instance.isInstalled) {
        try {
          final r = await OfflineModelService.instance.identify(path);
          if (r.accepted) deviceTop = r.guesses.first.species;
        } catch (e) {
          debugPrint('Paul photo device check failed: $e');
        }
      }
      rec = ScanService.finalConfidence(rec, deviceTop);
      if (!mounted) return;
      setState(() {
        _isTyping = false;
        _showScan(rec);
      });
      _scrollToLastQuestion();
    } on AiException catch (e) {
      if (mounted) _reply(context.l10n.paulCouldNotAnswer(e.localized(context.l10n)));
    } catch (e) {
      debugPrint('Paul photo error: $e');
      if (mounted) _reply(context.l10n.scanFailedGeneric);
    }
  }

  Future<void> _identifyOffline(String path) async {
    try {
      await CareGuide.instance.load();
      final r = await OfflineModelService.instance.identify(path);
      if (!mounted) return;
      if (!r.accepted) {
        _reply('${context.l10n.offNotSure}. ${context.l10n.offNotSureHint}');
      } else if (r.confident) {
        _describe(r.guesses.first.species, r.guesses.first.probability);
      } else {
        _choices = r.guesses.take(3).toList();
        _reply('${context.l10n.offWhichOne} ${context.l10n.offPickSub}');
      }
    } catch (e) {
      debugPrint('Paul offline identify error: $e');
      if (mounted) _reply(context.l10n.offIdentifyError);
    }
  }

  String _speciesName(String species) =>
      CareGuide.instance.lookup(species)?.commonIn(Localizations.localeOf(context).languageCode) ??
      species;

  /// Name, how sure (for a photo) and the care guide's starting points.
  void _describe(String species, [double? probability]) {
    final l = context.l10n;
    final entry = CareGuide.instance.lookup(species);
    final name = _speciesName(species);
    _careEntry = entry;
    _plantLabel = name;
    final b = StringBuffer('**$name** (*$species*)');
    if (probability != null) b.write('\n\n${l.offLikely('${(probability * 100).round()}')}');
    if (entry != null) {
      b.write('\n\n${l.offCareWater('${entry.waterDays}')}');
      if (entry.feedDays != null) b.write('\n\n${l.offCareFeed('${entry.feedDays}')}');
    }
    _showTips = true;
    _choices = const [];
    _reply(b.toString());
    _scrollToLastQuestion();
  }

  // ---- Offline answers ------------------------------------------------------------------

  /// Answers a typed question or tapped tip without a key.
  void _askOffline(String text) {
    if (text.trim().isEmpty) return;
    HapticFeedback.selectionClick();
    _controller.clear();
    final lang = Localizations.localeOf(context).languageCode;
    final q = PaulOffline.classify(text);
    var named = PaulOffline.plantIn(text, CareGuide.instance.entries, lang);
    String? label = named?.commonIn(lang);
    // A plant from the garden can be asked about by the name the person gave it.
    for (final p in widget.plantProvider.activePlants) {
      if (p.name.length > 2 && text.toLowerCase().contains(p.name.toLowerCase())) {
        named = CareGuide.instance.lookupLatin(p.species);
        label = p.name;
      }
    }
    setState(() {
      _showTips = false;
      _choices = const [];
      _messages.add(ChatMessage(role: 'user', text: text));
      if (label != null) {
        _plantLabel = label;
        _careEntry = named;
      }
    });
    if (q == null) {
      if (named != null) {
        _describe(named.species);
      } else {
        _reply('${context.l10n.paulAnsCantOffline}\n\n${context.l10n.offUseKeySub}',
            actions: const []);
        setState(() => _keyButtonAt = _messages.length - 1);
      }
      return;
    }
    final a = PaulOffline.answer(q, entry: _careEntry, hasPlant: _plantLabel != null);
    _reply(_answerText(a), actions: a.actions);
    if (_largeText(context)) _scrollToLastQuestion();
  }

  /// The reply that offers the person's own key.
  int? _keyButtonAt;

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
      case PaulAnswerKind.problem:
        return l.paulAnsProblem;
      case PaulAnswerKind.needPlant:
        return l.paulAnsNeedPlant;
      case PaulAnswerKind.noData:
        return l.paulAnsNoData(name);
    }
  }

  /// Whether the last question was about yellow leaves.
  bool get _yellow {
    final i = _messages.lastIndexWhere((m) => m.role == 'user');
    return i >= 0 && PaulOffline.classify(_messages[i].text) == PaulQuestion.yellow;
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
              initialSelected: _yellow ? const {PaulOffline.yellowingOptionId} : const {},
            ),
          ),
        );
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

  /// The few tips under the last message, fitted to what Paul knows.
  List<String> _tips(bool ready) {
    final l = context.l10n;
    if (!ready) {
      return [l.paulStarter1, l.paulStarter5, l.paulStarter3, l.paulStarter4];
    }
    final scan = _scan;
    if (scan == null) {
      return [l.paulStarter1, l.paulStarter2, l.paulStarter3, l.paulStarter4];
    }
    if (scan.health == ScanHealth.healthy) {
      return [l.paulTipKeep, l.paulStarter1, l.paulStarter3, l.paulStarter4];
    }
    return [l.paulTipTreat, l.paulTipCause, l.paulStarter1, l.paulStarter3];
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
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  // Keeps the last photo or question built so it can be scrolled to.
                  cacheExtent: 2000,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.md,
                  ),
                  itemCount: _messages.length + 1,
                  itemBuilder: (context, i) {
                    if (i == _messages.length) {
                      if (_choices.isNotEmpty) {
                        return _Starters(
                          isDark: isDark,
                          items: [for (final g in _choices) _speciesName(g.species)],
                          onPick: (name) {
                            for (final g in _choices) {
                              if (_speciesName(g.species) == name) {
                                _describe(g.species);
                                return;
                              }
                            }
                          },
                        );
                      }
                      if (_showTips && !_isTyping) {
                        return _Starters(
                          isDark: isDark,
                          items: _tips(ready),
                          onPick: (text) {
                            if (ready) {
                              _send(text);
                            } else {
                              _askOffline(text);
                            }
                          },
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
                              if (!ready && i == _keyButtonAt)
                                FilledButton(
                                  style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
                                  onPressed: _openSetup,
                                  child: Text(context.l10n.offUseKey),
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
              _InputBar(
                controller: _controller,
                isDark: isDark,
                enabled: true,
                onSend: () {
                  if (ready) {
                    _send();
                  } else {
                    _askOffline(_controller.text);
                  }
                },
                onPhoto: _addPhoto,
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
        child: msg.imagePath != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.sm),
                child: Image.file(
                  File(msg.imagePath!),
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  cacheWidth: ImageSizes.thumb,
                ),
              )
            : isUser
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
  final VoidCallback onPhoto;

  const _InputBar({
    required this.controller,
    required this.isDark,
    required this.enabled,
    required this.onSend,
    required this.onPhoto,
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
          IconButton(
            tooltip: context.l10n.addAPhoto,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            icon: Icon(PhosphorRegular.camera, color: accent),
            onPressed: onPhoto,
          ),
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
