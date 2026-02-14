import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a bookmark folder for organizing Quran bookmarks
class BookmarkFolderEntity extends Equatable implements BaseFolderEntity {
  /// Reserved ID for the default Favourites folder
  static const int favouritesFolderId = 0;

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

  /// Whether this folder is currently selected
  @override
  final bool isSelected;

  const BookmarkFolderEntity({
    required this.id,
    required this.name,
    required this.colorValue,
    this.bookmarkCount = 0,
    required this.createdAt,
    this.isSelected = false,
  });

  /// Legacy constructor for backward compatibility with Color parameter
  /// This will be deprecated in future versions
  factory BookmarkFolderEntity.fromColor({
    required int id,
    required String name,
    required Color color,
    int bookmarkCount = 0,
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

  /// Creates the default Favourites folder
  factory BookmarkFolderEntity.favourites({String? localizedName}) {
    return BookmarkFolderEntity(
      id: favouritesFolderId,
      name: localizedName ?? 'Favourites',
      colorValue: 0xff17B686,
      bookmarkCount: 0,
      createdAt: DateTime.now(),
    );
  }

  /// Convenience getter for accessing color as a Flutter Color object
  Color get color => Color(colorValue);

  /// Whether this folder is the default Favourites folder
  bool get isFavouritesFolder => id == favouritesFolderId;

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
}
