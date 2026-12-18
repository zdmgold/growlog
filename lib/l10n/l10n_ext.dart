import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/care_log_model.dart';
import '../services/ai/ai_client.dart';
import 'app_localizations.dart';

/// Short access to the generated translations: `context.l10n.navHome`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  /// The care type as a noun (Watering, Fertilizing, ...), for phrases like "Watering overdue".
  /// The plain label is a verb in several languages and reads wrong inside those phrases.
  String careNoun(CareType t) {
    final l = l10n;
    switch (t) {
      case CareType.water:
        return l.careNounWater;
      case CareType.fertilize:
        return l.careNounFertilize;
      case CareType.mist:
        return l.careNounMist;
      case CareType.repot:
        return l.careNounRepot;
      case CareType.prune:
        return l.careNounPrune;
      case CareType.treat:
        return l.careNounTreat;
    }
  }

  /// The translated name of a care type (Water, Fertilize, ...).
  String careLabel(CareType t) {
    final l = l10n;
    switch (t) {
      case CareType.water:
        return l.careTypeWater;
      case CareType.fertilize:
        return l.careTypeFertilize;
      case CareType.mist:
        return l.careTypeMist;
      case CareType.repot:
        return l.careTypeRepot;
      case CareType.prune:
        return l.careTypePrune;
      case CareType.treat:
        return l.careTypeTreat;
    }
  }
}

/// The app language as an English name, used to ask the AI to answer in it.
String appLanguageName(BuildContext c) {
  switch (Localizations.localeOf(c).languageCode) {
    case 'es':
      return 'Spanish';
    case 'fr':
      return 'French';
    case 'de':
      return 'German';
    case 'pt':
      return 'Portuguese';
    case 'ar':
      return 'Arabic';
    case 'hi':
      return 'Hindi';
    case 'ja':
      return 'Japanese';
    case 'ko':
      return 'Korean';
    case 'zh':
      return 'Chinese';
    case 'he':
      return 'Hebrew';
    default:
      return 'English';
  }
}

/// The message for an AI failure, in the app language. The provider's own wording is
/// never shown; it only goes to the log.
extension AiExceptionL10n on AiException {
  String localized(AppLocalizations l) {
    switch (kind) {
      case AiErrorKind.noKey:
        return l.addApiKeyToScan;
      case AiErrorKind.noVision:
        return l.aiErrNoVision;
      case AiErrorKind.pasteKey:
        return l.aiErrPasteKey;
      case AiErrorKind.noModels:
        return l.aiErrNoModels;
      case AiErrorKind.keyRejected:
        return l.aiErrKeyRejected;
      case AiErrorKind.quota:
        return l.aiErrQuota;
      case AiErrorKind.busy:
        return l.aiErrBusy;
      case AiErrorKind.timeout:
        return l.aiErrTimeout;
      case AiErrorKind.network:
        return l.aiErrNetwork;
      case AiErrorKind.empty:
        return l.aiErrEmpty;
      case AiErrorKind.cutOff:
        return l.aiErrCutOff;
      case AiErrorKind.other:
        return l.aiErrOther(status?.toString() ?? '?');
    }
  }
}

/// The app's own text in the person's language, for code that has no screen (reminders).
/// Uses the language chosen in the app, else the phone's, else English.
Future<AppLocalizations> loadAppStrings() async {
  var code = 'en';
  try {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('locale_code');
    code = (saved != null && saved.isNotEmpty) ? saved : PlatformDispatcher.instance.locale.languageCode;
  } catch (_) {}
  final supported = AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
  if (!supported.contains(code)) code = 'en';
  return AppLocalizations.delegate.load(Locale(code));
}
