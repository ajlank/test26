import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final int id;
  final String name;
  final String? icon;
  final int duaCount;
  final int subcategoryCount;
  final List<SubcategoryEntity>? subcategories;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.icon,

    this.duaCount = 0,
    this.subcategoryCount = 0,
    this.subcategories,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    icon,
    duaCount,
    subcategoryCount,
    subcategories,
  ];
}

class SubcategoryEntity extends Equatable {
  final int id;
  final String name;
  final int? categoryId;
  final int duaCount;
  final List<SubcategoryEntity>? subcategories;

  const SubcategoryEntity({
    required this.id,
    required this.name,
    this.categoryId,
    this.duaCount = 0,
    this.subcategories,
  });

  @override
  List<Object?> get props => [id, name, categoryId, duaCount, subcategories];
}
