import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a bookmark folder for organizing Dua bookmarks
class BookmarkFolderEntity extends Equatable implements BaseFolderEntity {
  /// Unique identifier for the folder
  @override
  final int id;

  /// Name of the folder
  @override
  final String name;

  /// Color value of the folder icon (ARGB format)
  @override
  final int colorValue;

  /// Number of bookmarks in this folder
  @override
  final int bookmarkCount;

  /// Creation timestamp
  @override
  final DateTime createdAt;

  /// Whether this folder is currently selected (for UI state)
  @override
  final bool isSelected;

  const BookmarkFolderEntity({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.bookmarkCount,
    required this.createdAt,
    this.isSelected = false,
  });

  /// Legacy constructor for backward compatibility with Color parameter
  /// This will be deprecated in future versions
  factory BookmarkFolderEntity.fromColor({
    required int id,
    required String name,
    required Color color,
    required int bookmarkCount,
    required DateTime createdAt,
    bool isSelected = false,
  }) {
    return BookmarkFolderEntity(
      id: id,
      name: name,
      colorValue: color.toARGB32(),
      bookmarkCount: bookmarkCount,
      createdAt: createdAt,
      isSelected: isSelected,
    );
  }

  /// Convenience getter for accessing color as a Flutter Color object
  Color get color => Color(colorValue);

  @override
  List<Object?> get props => [
    id,
    name,
    colorValue,
    bookmarkCount,
    createdAt,
    isSelected,
  ];

  /// Creates a copy of this entity with the given fields replaced
  @override
  BookmarkFolderEntity copyWith({
    int? id,
    String? name,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  }) {
    return BookmarkFolderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      bookmarkCount: bookmarkCount ?? this.bookmarkCount,
      createdAt: createdAt ?? this.createdAt,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  /// Check if this is the default Favourite folder
  bool get isFavorite => name.toLowerCase() == 'favourite';

  /// Check if the folder has no bookmarks
  bool get isEmpty => bookmarkCount <= 0;
}
