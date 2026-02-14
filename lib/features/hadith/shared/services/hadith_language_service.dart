import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

/// Service for handling hadith language code conversion
///
/// Provides a centralized way to get the current hadith language code
/// based on user settings. This eliminates duplicate `_getLanguageCode()`
/// methods across multiple presenters.
///
/// Usage:
/// ```dart
/// final languageService = locate<HadithLanguageService>();
/// final languageCode = languageService.getLanguageCode();
/// ```
class HadithLanguageService {
  /// Default language code when settings cannot be accessed
  static const String defaultLanguageCode = LanguageConstants.bengali;

  /// Get the current hadith language code based on user settings
  ///
  /// Returns 'bn' for Bengali, 'en' for English.
  /// Falls back to [defaultLanguageCode] ('bn') if settings cannot be accessed.
  String getLanguageCode() {
    try {
      final settingsPresenter = locate<SettingsPresenter>();
      final language = settingsPresenter.currentUiState.selectedHadithLanguage;
      return language == 'Bengali'
          ? LanguageConstants.bengali
          : LanguageConstants.english;
    } catch (_) {
      return defaultLanguageCode;
    }
  }

  /// Check if the current language is Bengali
  bool get isBengali => getLanguageCode() == LanguageConstants.bengali;

  /// Check if the current language is English
  bool get isEnglish => getLanguageCode() == LanguageConstants.english;
}
