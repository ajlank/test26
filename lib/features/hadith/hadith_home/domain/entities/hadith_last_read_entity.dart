import 'package:equatable/equatable.dart';

class HadithLastReadEntity extends Equatable {
  final int bookId;
  final String bookName;
  final int chapterId;
  final String chapterTitle;
  final int hadithNumber;
  final int? sectionId;

  const HadithLastReadEntity({
    required this.bookId,
    required this.bookName,
    required this.chapterId,
    required this.chapterTitle,
    required this.hadithNumber,
    this.sectionId,
  });

  factory HadithLastReadEntity.fromJson(Map<String, dynamic> json) {
    return HadithLastReadEntity(
      bookId: json['bookId'] as int,
      bookName: json['bookName'] as String,
      chapterId: json['chapterId'] as int,
      chapterTitle: json['chapterTitle'] as String,
      hadithNumber: json['hadithNumber'] as int,
      sectionId: json['sectionId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookId': bookId,
      'bookName': bookName,
      'chapterId': chapterId,
      'chapterTitle': chapterTitle,
      'hadithNumber': hadithNumber,
      'sectionId': sectionId,
    };
  }

  @override
  List<Object?> get props => [
    bookId,
    bookName,
    chapterId,
    chapterTitle,
    hadithNumber,
    sectionId,
  ];
}
