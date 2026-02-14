import 'package:equatable/equatable.dart';

/// Entity representing a Masayel category for Subjectwise view
class MasayelCategoryEntity extends Equatable {
  final int id;
  final String name;
  final String? icon;
  final int masayelCount;

  const MasayelCategoryEntity({
    required this.id,
    required this.name,
    this.icon,
    this.masayelCount = 0,
  });

  @override
  List<Object?> get props => [id, name, icon, masayelCount];
}
