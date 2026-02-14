/// Enum for hadith collection sort options.
/// This is placed in the domain layer to be accessible by both
/// data and presentation layers without violating dependency rules.
enum HadithSortOptionType {
  /// Sort by folder name alphabetically
  name,

  /// Sort by creation date
  createdDate,

  /// Sort by last updated date
  updatedDate,
}
