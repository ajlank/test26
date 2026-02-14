/// A utility service for converting language names to their respective ISO codes.
///
/// This service provides a centralized way to handle language code conversions
/// throughout the Dua feature, ensuring consistency in language handling.
///
/// Example usage:
/// ```dart
/// final code = LanguageCodeService.toCode('Bengali'); // Returns 'bn'
/// final code = LanguageCodeService.toCode('English'); // Returns 'en'
/// ```
class LanguageCodeService {
  LanguageCodeService._();

  /// Converts a language name to its corresponding ISO 639-1 language code.
  ///
  /// Currently supported languages:
  /// - 'Bengali' -> 'bn'
  /// - All other languages default to 'en' (English)
  ///
  /// [languageName] The full name of the language (e.g., 'Bengali', 'English')
  ///
  /// Returns the ISO 639-1 language code as a [String].
  static String toCode(String languageName) {
    switch (languageName) {
      case 'Bengali':
        return 'bn';
      default:
        return 'en';
    }
  }
}
