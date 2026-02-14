import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Helper to access localization without BuildContext.
/// Useful for background services, repositories, and non-UI code.
class LocalizationHelper {
  LocalizationHelper(this._languageService);

  final LanguageService _languageService;

  /// Returns the current AppLocalizations instance.
  AppLocalizations get l10n {
    return lookupAppLocalizations(_languageService.locale);
  }

  /// Returns the current language code (e.g., "en", "bn").
  String get currentLanguageCode {
    return _languageService.locale.languageCode;
  }
}
