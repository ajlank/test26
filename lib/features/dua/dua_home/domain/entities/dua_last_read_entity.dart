import 'package:equatable/equatable.dart';

/// Entity representing the last read position in Dua
class DuaLastReadEntity extends Equatable {
  final int duaId;
  final int categoryId;
  final int subcategoryId;
  final String categoryName;
  final String subcategoryName;
  final String duaTitle;

  const DuaLastReadEntity({
    required this.duaId,
    required this.categoryId,
    required this.subcategoryId,
    required this.categoryName,
    required this.subcategoryName,
    required this.duaTitle,
  });

  factory DuaLastReadEntity.fromJson(Map<String, dynamic> json) {
    return DuaLastReadEntity(
      duaId: json['duaId'] as int,
      categoryId: json['categoryId'] as int,
      subcategoryId: json['subcategoryId'] as int,
      categoryName: json['categoryName'] as String,
      subcategoryName: json['subcategoryName'] as String,
      duaTitle: json['duaTitle'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'duaId': duaId,
      'categoryId': categoryId,
      'subcategoryId': subcategoryId,
      'categoryName': categoryName,
      'subcategoryName': subcategoryName,
      'duaTitle': duaTitle,
    };
  }

  @override
  List<Object?> get props => [
    duaId,
    categoryId,
    subcategoryId,
    categoryName,
    subcategoryName,
    duaTitle,
  ];
}
