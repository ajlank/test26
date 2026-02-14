import 'package:equatable/equatable.dart';

/// Entity representing a Section within a Hadith Chapter
class HadithSectionEntity extends Equatable {
  final int chapterId;
  final int sectionId;
  final String title;
  final String? preface;
  final String? number;

  const HadithSectionEntity({
    required this.chapterId,
    required this.sectionId,
    required this.title,
    this.preface,
    this.number,
  });

  @override
  List<Object?> get props => [chapterId, sectionId, title, preface, number];
}
