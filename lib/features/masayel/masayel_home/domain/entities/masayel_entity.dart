import 'package:equatable/equatable.dart';

/// Entity representing a single Masayel item
class MasayelEntity extends Equatable {
  final int id;
  final String title;
  final String? description;
  final int categoryId;
  final bool isBookmarked;

  const MasayelEntity({
    required this.id,
    required this.title,
    this.description,
    required this.categoryId,
    this.isBookmarked = false,
  });

  @override
  List<Object?> get props => [id, title, description, categoryId, isBookmarked];
}
