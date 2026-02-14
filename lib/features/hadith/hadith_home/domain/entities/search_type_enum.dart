/// Enum representing the different types of hadith search operations.
///
/// Each search type provides different matching behavior:
/// - [normal]: All words must be present in the text (AND logic)
/// - [full]: Exact phrase match - the query must appear as-is
/// - [partial]: Any word from the query present (OR logic)
/// - [number]: Search by hadith number
enum HadithSearchType {
  /// All words must be present (AND)
  normal,

  /// Exact phrase match
  full,

  /// Any word present (OR)
  partial,

  /// Hadith number search
  number,
}
