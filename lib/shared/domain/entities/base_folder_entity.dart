/// Base interface for folder entities across all features (Quran, Hadith, Dua).
///
/// This interface provides a common contract for bookmark and pin folders,
/// standardizing properties and behavior while allowing feature-specific extensions.
///
/// Design decisions:
/// - Uses `int colorValue` instead of `Color` to keep domain entities framework-agnostic
/// - Provides common properties: id, name, colorValue, bookmarkCount, createdAt, isSelected
/// - Each feature can extend this with additional properties and methods
abstract class BaseFolderEntity {
  /// Unique identifier for the folder
  int get id;

  /// Name of the folder
  String get name;

  /// Color value of the folder icon (ARGB format)
  ///
  /// Use `.toColor()` extension in presentation layer to convert to Flutter Color.
  /// This keeps the domain layer framework-agnostic.
  int get colorValue;

  /// Number of bookmarks or pins in this folder
  int get bookmarkCount;

  /// Creation timestamp
  DateTime get createdAt;

  /// Whether this folder is currently selected in the UI
  bool get isSelected;

  /// Creates a copy of this entity with the given fields replaced
  BaseFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  });
}
