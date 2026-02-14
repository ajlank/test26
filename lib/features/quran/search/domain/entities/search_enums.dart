/// Enum representing the category of search
enum SearchCategory {
  /// Search in translation text
  translation,

  /// Search in tafsir/commentary
  tafsir,

  /// Search in Arabic text
  arabic,
}

/// Enum representing the type of search matching
enum SearchType {
  /// All words must match (AND)
  normal,

  /// Exact phrase match
  exact,

  /// Any word matches (OR)
  partial,
}
