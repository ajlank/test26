import 'package:equatable/equatable.dart';

class SubjectwiseCategoryEntity extends Equatable {
  final int id;
  final String title;
  final int subcategoryCount;
  final int hadithCount;

  const SubjectwiseCategoryEntity({
    required this.id,
    required this.title,
    this.subcategoryCount = 0,
    this.hadithCount = 0,
  });

  @override
  List<Object?> get props => [id, title, subcategoryCount, hadithCount];
}
