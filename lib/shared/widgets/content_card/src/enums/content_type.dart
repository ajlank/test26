/// Defines the type of content being displayed in a ContentCard
///
/// This enum is used to enforce distinct layouts for different content types:
/// - [dua]: Display with Dua-specific layout (transliteration, reference, action bar)
/// - [hadith]: Display with Hadith-specific layout (narrator, footer, grade badge)
/// - [quran]: Display with Quran-specific layout (ayah badge, Arabic text, translation)
/// - [masayelQuestion]: Display with Masayel question layout (HTML content, bookmark)
/// - [masayelAnswer]: Display with Masayel answer layout (HTML content, actions)
/// - [generic]: Display with flexible layout based on available data
enum ContentType {
  /// Dua content with transliteration, reference, and action buttons
  dua,

  /// Hadith content with narrator, grade badge, and footer
  hadith,

  /// Quran content with ayah number badge, Arabic text, and translation
  quran,

  /// Masayel question content with HTML rendering and bookmark action
  masayelQuestion,

  /// Masayel answer content with HTML rendering and copy/share actions
  masayelAnswer,

  /// Generic content that displays based on configuration flags
  generic,
}
