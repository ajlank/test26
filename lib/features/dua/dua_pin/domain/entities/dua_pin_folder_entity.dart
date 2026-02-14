import 'package:equatable/equatable.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a pin folder for organizing Dua pins
class DuaPinFolderEntity extends Equatable implements BaseFolderEntity {
  /// Unique identifier for the folder
  @override
  final int id;

  /// Name of the folder
  @override
  final String name;

  /// Color value of the folder icon (stored as int, convert to Color in presentation layer)
  @override
  final int colorValue;

  /// Number of pins in this folder
  @override
  final int bookmarkCount;

  /// Creation timestamp
  @override
  final DateTime createdAt;

  /// Whether this folder is currently selected
  @override
  final bool isSelected;

  const DuaPinFolderEntity({
    required this.id,
    required this.name,
    required this.colorValue,
    this.bookmarkCount = 0,
    required this.createdAt,
    this.isSelected = false,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    colorValue,
    bookmarkCount,
    createdAt,
    isSelected,
  ];

  /// Legacy getter for backward compatibility
  int get pinCount => bookmarkCount;

  /// Creates a copy of this entity with the given fields replaced
  @override
  DuaPinFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  }) {
    return DuaPinFolderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      bookmarkCount: bookmarkCount ?? this.bookmarkCount,
      createdAt: createdAt ?? this.createdAt,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
