import 'package:equatable/equatable.dart';

class SubjectwiseSubcategoryEntity extends Equatable {
  final int id;
  final int categoryId;
  final String title;
  final int hadithCount;

  const SubjectwiseSubcategoryEntity({
    required this.id,
    required this.categoryId,
    required this.title,
    this.hadithCount = 0,
  });

  @override
  List<Object?> get props => [id, categoryId, title, hadithCount];
}
