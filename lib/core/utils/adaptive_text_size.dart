import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Enumeration of all text styles used in the app
enum TextStyleType {
  displayLarge,
  displayMedium,
  displaySmall,
  headlineLarge,
  headlineMedium,
  headlineSmall,
  headlineExtraSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  titleLarge,
  titleMedium,
  titleSmall,
  labelLarge,
  labelMedium,
  labelSmall,
  labelExtraSmall,
  buttonText,
  arabicAyah,
  labelALittleSmall,
  subheadline,
}

/// Font size manager that handles language-specific font sizes
class AdaptiveTextSize {
  // Private constructor to prevent instantiation
  AdaptiveTextSize._();

  // Cache for storing computed font sizes
  static final Map<String, Map<TextStyleType, double>> _fontSizeCache = {};

  // Font sizes for English and other languages (example hardcoded values)
  static final Map<TextStyleType, double> _defaultFontSizes = {
    TextStyleType.displayLarge: 57,
    TextStyleType.displayMedium: 45,
    TextStyleType.displaySmall: 33,
    TextStyleType.headlineLarge: 23,
    TextStyleType.headlineMedium: 18,
    TextStyleType.headlineSmall: 17,
    TextStyleType.headlineExtraSmall: 15,
    TextStyleType.bodyLarge: 17,
    TextStyleType.bodyMedium: 14,
    TextStyleType.bodySmall: 13,
    TextStyleType.titleLarge: 17,
    TextStyleType.titleMedium: 15,
    TextStyleType.titleSmall: 13,
    TextStyleType.labelLarge: 17,
    TextStyleType.labelMedium: 15,
    TextStyleType.labelSmall: 13,
    TextStyleType.labelALittleSmall: 12,
    TextStyleType.labelExtraSmall: 11,
    TextStyleType.buttonText: 15,
    TextStyleType.arabicAyah: 22,
    TextStyleType.subheadline: 16,
  };

  // Font sizes for Bangla
  static final Map<TextStyleType, double> _banglaFontSizes = {
    TextStyleType.displayLarge: 57,
    TextStyleType.displayMedium: 45,
    TextStyleType.displaySmall: 33,
    TextStyleType.headlineLarge: 23,
    TextStyleType.headlineMedium: 20,
    TextStyleType.headlineSmall: 17,
    TextStyleType.headlineExtraSmall: 17,
    TextStyleType.bodyLarge: 17,
    TextStyleType.bodyMedium: 17,
    TextStyleType.bodySmall: 15,
    TextStyleType.titleLarge: 18,
    TextStyleType.titleMedium: 17,
    TextStyleType.titleSmall: 15,
    TextStyleType.labelLarge: 17,
    TextStyleType.labelMedium: 15,
    TextStyleType.labelSmall: 15,
    TextStyleType.labelALittleSmall: 13,
    TextStyleType.labelExtraSmall: 11,
    TextStyleType.buttonText: 15,
    TextStyleType.arabicAyah: 22,
    TextStyleType.subheadline: 18,
  };

  // Language-specific font size maps
  static final Map<String, Map<TextStyleType, double>> _languageFontSizes = {
    'default': _defaultFontSizes,
    LanguageConstants.english: _defaultFontSizes, // English uses default sizes
    LanguageConstants.bengali: _banglaFontSizes, // Bengali uses larger sizes
    // Add more languages as needed
  };

  /// Get font size for a specific style and language
  static double getFontSize(TextStyleType styleType, BuildContext context) {
    final String currentLanguage = _getCurrentLanguage(context);

    // Check cache first
    if (_fontSizeCache.containsKey(currentLanguage) &&
        _fontSizeCache[currentLanguage]!.containsKey(styleType)) {
      return _fontSizeCache[currentLanguage]![styleType]!;
    }

    // Calculate font size
    double fontSize;

    // Check if we have specific sizes for this language
    if (_languageFontSizes.containsKey(currentLanguage)) {
      fontSize =
          _languageFontSizes[currentLanguage]![styleType] ??
          _defaultFontSizes[styleType]!;
    } else {
      // Fallback to default sizes
      fontSize = _defaultFontSizes[styleType]!;
    }

    // Cache the result
    _fontSizeCache.putIfAbsent(
      currentLanguage,
      () => <TextStyleType, double>{},
    );
    _fontSizeCache[currentLanguage]![styleType] = fontSize;

    return fontSize;
  }

  static void clearCache() {
    _fontSizeCache.clear();
  }

  /// Get current language from context
  static String _getCurrentLanguage(BuildContext context) {
    try {
      final AppLocalizations? localizations = AppLocalizations.of(context);
      return localizations?.localeName ?? LanguageConstants.english;
    } catch (_) {}

    final Locale deviceLocale = Localizations.localeOf(context);
    return deviceLocale.languageCode;
  }
}

/// Extension for BuildContext to make it easier to access font sizes
extension FontSizeExtension on BuildContext {
  double get displayLargeFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.displayLarge, this);
  double get displayMediumFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.displayMedium, this);
  double get displaySmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.displaySmall, this);
  double get headlineLargeFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.headlineLarge, this);
  double get headlineMediumFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.headlineMedium, this);
  double get headlineSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.headlineSmall, this);
  double get headlineExtraSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.headlineExtraSmall, this);
  double get bodyLargeFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.bodyLarge, this);
  double get bodyMediumFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.bodyMedium, this);
  double get bodySmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.bodySmall, this);
  double get titleLargeFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.titleLarge, this);
  double get titleMediumFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.titleMedium, this);
  double get titleSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.titleSmall, this);
  double get labelLargeFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.labelLarge, this);
  double get labelMediumFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.labelMedium, this);
  double get labelSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.labelSmall, this);
  double get labelALittleSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.labelALittleSmall, this);
  double get labelExtraSmallFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.labelExtraSmall, this);
  double get buttonTextFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.buttonText, this);
  double get arabicAyahFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.arabicAyah, this);
  double get subheadlineFontSize =>
      AdaptiveTextSize.getFontSize(TextStyleType.subheadline, this);
}
