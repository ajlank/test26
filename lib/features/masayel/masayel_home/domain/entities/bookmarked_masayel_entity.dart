import 'package:equatable/equatable.dart';

/// Entity representing a bookmarked Masayel subject
class BookmarkedMasayelEntity extends Equatable {
  final int id;
  final String subjectName;
  final int bookmarkedCount;
  final String? icon;

  const BookmarkedMasayelEntity({
    required this.id,
    required this.subjectName,
    this.bookmarkedCount = 0,
    this.icon,
  });

  @override
  List<Object?> get props => [id, subjectName, bookmarkedCount, icon];
}
