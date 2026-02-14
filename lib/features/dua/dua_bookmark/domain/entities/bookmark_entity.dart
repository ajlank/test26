import 'package:equatable/equatable.dart';

/// Entity representing a single bookmark
class BookmarkEntity extends Equatable {
  final int id;
  final int duaId;
  final int folderId;
  final DateTime createdAt;
  final String? folderName;
  final String? duaTitle;
  final String? categoryName;
  final String? subcategoryName;
  final DateTime? updatedAt;
  final String? color;

  const BookmarkEntity({
    required this.id,
    required this.duaId,
    required this.folderId,
    required this.createdAt,
    this.folderName,
    this.duaTitle,
    this.categoryName,
    this.subcategoryName,
    this.updatedAt,
    this.color,
  });

  @override
  List<Object?> get props => [
    id,
    duaId,
    folderId,
    createdAt,
    folderName,
    duaTitle,
    categoryName,
    subcategoryName,
    updatedAt,
    color,
  ];

  BookmarkEntity copyWith({
    int? id,
    int? duaId,
    int? folderId,
    DateTime? createdAt,
    String? folderName,
    String? duaTitle,
    String? categoryName,
    String? subcategoryName,
    DateTime? updatedAt,
    String? color,
  }) {
    return BookmarkEntity(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
      folderName: folderName ?? this.folderName,
      duaTitle: duaTitle ?? this.duaTitle,
      categoryName: categoryName ?? this.categoryName,
      subcategoryName: subcategoryName ?? this.subcategoryName,
      updatedAt: updatedAt ?? this.updatedAt,
      color: color ?? this.color,
    );
  }
}
