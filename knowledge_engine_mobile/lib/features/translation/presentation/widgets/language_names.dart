import 'package:intl/intl.dart' show Bidi;

import '../../../../core/config/constants.dart';
import '../../../../l10n/l10n.dart';

/// Name of a language in the language of the interface.
String languageName(AppLocalizations l10n, String code) => switch (code) {
      'en' => l10n.languageEn,
      'ar' => l10n.languageAr,
      'es' => l10n.languageEs,
      'fr' => l10n.languageFr,
      'de' => l10n.languageDe,
      'zh' => l10n.languageZh,
      'ru' => l10n.languageRu,
      'ja' => l10n.languageJa,
      'pt' => l10n.languagePt,
      'ko' => l10n.languageKo,
      _ => LanguageCodes.getLanguageName(code),
    };

/// "From → to", with the arrow following the reading direction.
String languagePair(AppLocalizations l10n, String source, String target) {
  final arrow = Bidi.isRtlLanguage(l10n.localeName) ? '←' : '→';
  return '${languageName(l10n, source)} $arrow ${languageName(l10n, target)}';
}
