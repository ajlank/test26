/// Base interface for folder entities (Bookmark and Pin folders)
///
/// This interface provides a common contract for all folder types,
/// enabling generic use case implementations.
abstract class BaseFolderEntity {
  /// Unique identifier for the folder
  int get id;

  /// Name of the folder
  String get name;

  /// Color value of the folder icon
  int get colorValue;

  /// Creation timestamp
  DateTime get createdAt;

  /// Whether this folder is currently selected
  bool get isSelected;

  /// Creates a copy of this entity with the given fields replaced
  BaseFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    bool? isSelected,
  });
}
