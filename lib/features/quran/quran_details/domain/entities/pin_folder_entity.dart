import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Entity representing a pin folder for organizing Quran pins
class PinFolderEntity extends Equatable implements BaseFolderEntity {
  /// Reserved ID for the default Favourites folder
  static const int favouritesFolderId = 0;

  /// Unique identifier for the folder
  @override
  final int id;

  /// Name of the folder
  @override
  final String name;

  /// Color of the folder icon
  final Color color;

  /// Number of pins in this folder
  @override
  final int bookmarkCount;

  /// Creation timestamp
  @override
  final DateTime createdAt;

  /// Whether this folder is currently selected
  @override
  final bool isSelected;

  const PinFolderEntity({
    required this.id,
    required this.name,
    required this.color,
    this.bookmarkCount = 0,
    required this.createdAt,
    this.isSelected = false,
  });

  /// Legacy getter for backward compatibility
  int get pinCount => bookmarkCount;

  @override
  int get colorValue => color.toARGB32();

  /// Creates the default Favourites folder for pins
  factory PinFolderEntity.favourites({String? localizedName}) {
    return PinFolderEntity(
      id: favouritesFolderId,
      name: localizedName ?? 'Favourites',
      color: const Color(0xff17B686),
      bookmarkCount: 0,
      createdAt: DateTime.now(),
    );
  }

  /// Whether this folder is the default Favourites folder
  bool get isFavouritesFolder => id == favouritesFolderId;

  @override
  List<Object?> get props => [
    id,
    name,
    color,
    bookmarkCount,
    createdAt,
    isSelected,
  ];

  /// Creates a copy of this entity with the given fields replaced
  @override
  PinFolderEntity copyWith({
    int? id,
    String? name,
    Color? color,
    int? colorValue,
    int? bookmarkCount,
    DateTime? createdAt,
    bool? isSelected,
  }) {
    return PinFolderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      bookmarkCount: bookmarkCount ?? this.bookmarkCount,
      createdAt: createdAt ?? this.createdAt,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
