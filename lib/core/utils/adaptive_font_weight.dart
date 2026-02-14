import 'package:flutter/material.dart';
import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Enumeration of semantic font weight types used in the app.
/// These represent visual intent rather than raw weight values.
enum FontWeightType {
  /// Regular/normal text weight (w400)
  regular,

  /// Medium emphasis weight (w500)
  medium,

  /// Semi-bold for moderate emphasis (w600)
  semiBold,

  /// Bold for strong emphasis (w700)
  bold,

  /// Extra bold for maximum emphasis (w800)
  extraBold,
}

/// Font weight manager that handles language-specific font weights.
///
/// Kalpurush (Bangla font) has no weight variants, so Flutter synthesizes
/// faux bold which appears thinner than Poppins. This class compensates
/// by mapping weights to heavier values for Bangla.
class AdaptiveFontWeight {
  // Private constructor to prevent instantiation
  AdaptiveFontWeight._();

  // Cache for storing computed font weights
  static final Map<String, Map<FontWeightType, FontWeight>> _fontWeightCache =
      {};

  // Font weights for English and other languages with proper font variants
  static final Map<FontWeightType, FontWeight> _defaultFontWeights = {
    FontWeightType.regular: FontWeight.w400,
    FontWeightType.medium: FontWeight.w500,
    FontWeightType.semiBold: FontWeight.w600,
    FontWeightType.bold: FontWeight.w700,
    FontWeightType.extraBold: FontWeight.w800,
  };

  // Font weights for Bangla (Kalpurush) - shifted up to compensate for thinner rendering
  static final Map<FontWeightType, FontWeight> _banglaFontWeights = {
    FontWeightType.regular: FontWeight.w500, // w400 -> w500
    FontWeightType.medium: FontWeight.w600, // w500 -> w600
    FontWeightType.semiBold: FontWeight.w700, // w600 -> w700
    FontWeightType.bold: FontWeight.w800, // w700 -> w800
    FontWeightType.extraBold: FontWeight.w900, // w800 -> w900
  };

  // Language-specific font weight maps
  static final Map<String, Map<FontWeightType, FontWeight>>
      _languageFontWeights = {
    'default': _defaultFontWeights,
    LanguageConstants.english: _defaultFontWeights,
    LanguageConstants.bengali: _banglaFontWeights,
  };

  /// Get font weight for a specific weight type and language.
  static FontWeight getFontWeight(
    FontWeightType weightType,
    BuildContext context,
  ) {
    final String currentLanguage = _getCurrentLanguage(context);

    // Check cache first
    if (_fontWeightCache.containsKey(currentLanguage) &&
        _fontWeightCache[currentLanguage]!.containsKey(weightType)) {
      return _fontWeightCache[currentLanguage]![weightType]!;
    }

    // Calculate font weight
    FontWeight fontWeight;

    if (_languageFontWeights.containsKey(currentLanguage)) {
      fontWeight =
          _languageFontWeights[currentLanguage]![weightType] ??
          _defaultFontWeights[weightType]!;
    } else {
      fontWeight = _defaultFontWeights[weightType]!;
    }

    // Cache the result
    _fontWeightCache.putIfAbsent(
      currentLanguage,
      () => <FontWeightType, FontWeight>{},
    );
    _fontWeightCache[currentLanguage]![weightType] = fontWeight;

    return fontWeight;
  }

  /// Convert a raw FontWeight to its adaptive equivalent.
  static FontWeight adaptWeight(FontWeight weight, BuildContext context) {
    final FontWeightType? weightType = _rawWeightToType(weight);
    if (weightType == null) return weight;

    return getFontWeight(weightType, context);
  }

  /// Helper to map raw FontWeight to FontWeightType
  static FontWeightType? _rawWeightToType(FontWeight weight) {
    if (weight == FontWeight.w400 || weight == FontWeight.normal) {
      return FontWeightType.regular;
    }
    if (weight == FontWeight.w500) return FontWeightType.medium;
    if (weight == FontWeight.w600) return FontWeightType.semiBold;
    if (weight == FontWeight.w700 || weight == FontWeight.bold) {
      return FontWeightType.bold;
    }
    if (weight == FontWeight.w800) return FontWeightType.extraBold;
    return null;
  }

  /// Clear the cache (useful when language changes)
  static void clearCache() {
    _fontWeightCache.clear();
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

/// Extension for BuildContext to make it easier to access font weights
extension FontWeightExtension on BuildContext {
  /// Get regular (w400) font weight, adapted for current language
  FontWeight get regularFontWeight =>
      AdaptiveFontWeight.getFontWeight(FontWeightType.regular, this);

  /// Get medium (w500) font weight, adapted for current language
  FontWeight get mediumFontWeight =>
      AdaptiveFontWeight.getFontWeight(FontWeightType.medium, this);

  /// Get semi-bold (w600) font weight, adapted for current language
  FontWeight get semiBoldFontWeight =>
      AdaptiveFontWeight.getFontWeight(FontWeightType.semiBold, this);

  /// Get bold (w700) font weight, adapted for current language
  FontWeight get boldFontWeight =>
      AdaptiveFontWeight.getFontWeight(FontWeightType.bold, this);

  /// Get extra-bold (w800) font weight, adapted for current language
  FontWeight get extraBoldFontWeight =>
      AdaptiveFontWeight.getFontWeight(FontWeightType.extraBold, this);

  /// Adapt any FontWeight to current language
  FontWeight adaptFontWeight(FontWeight weight) =>
      AdaptiveFontWeight.adaptWeight(weight, this);
}
