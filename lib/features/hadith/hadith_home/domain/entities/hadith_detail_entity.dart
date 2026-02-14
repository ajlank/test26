import 'package:equatable/equatable.dart';

import 'hadith_grade_entity.dart';

/// Entity representing a single Hadith from the database
class HadithDetailEntity extends Equatable {
  final int chapterId;
  final int sectionId;
  final int hadithId;
  final String? narrator;
  final String? content;
  final String? arabicText;
  final String? arabicTextWithoutDiacritics;
  final String? note;
  final int? gradeId;
  final HadithGradeEntity? grade;

  // Additional metadata
  final String? bookName;

  /// English book name or abbreviation code for language-independent display (e.g., hexagon icon letter)
  final String? bookNameEn;

  /// Internal database book name (e.g., "bukhari") for data lookups
  final String? internalBookName;

  /// Hex color code for the book (e.g., "#FF5733")
  final String? colorCode;
  final String? chapterName;
  final String? sectionName;

  const HadithDetailEntity({
    required this.chapterId,
    required this.sectionId,
    required this.hadithId,
    this.narrator,
    this.content,
    this.arabicText,
    this.arabicTextWithoutDiacritics,
    this.note,
    this.gradeId,
    this.grade,
    this.bookName,
    this.bookNameEn,
    this.internalBookName,
    this.colorCode,
    this.chapterName,
    this.sectionName,
  });

  /// Get the icon text for hexagon display (language-independent).
  ///
  /// Prefer `bookNameEn` (typically book `abvr_code`), otherwise fall back to
  /// the first letter of the localized `bookName` if the text is too long.
  String get iconText {
    final String source =
        (bookNameEn?.trim().isNotEmpty == true
                ? bookNameEn!
                : (bookName ?? 'H'))
            .trim();
    if (source.isEmpty) return 'H';
    if (source.length <= 3) return source.toUpperCase();
    return source[0].toUpperCase();
  }

  /// Backwards compatible alias (first character of [iconText]).
  String get iconLetter => iconText.isNotEmpty ? iconText[0] : 'H';

  /// Get reference string
  String get reference {
    if (bookName != null && hadithId > 0) {
      return '$bookName - Hadith $hadithId';
    }
    return 'Hadith $hadithId';
  }

  /// Check if hadith has valid content
  bool get hasContent => content != null && content!.isNotEmpty;

  /// Check if hadith has Arabic text
  bool get hasArabicText => arabicText != null && arabicText!.isNotEmpty;

  @override
  List<Object?> get props => [
    chapterId,
    sectionId,
    hadithId,
    narrator,
    content,
    arabicText,
    arabicTextWithoutDiacritics,
    note,
    gradeId,
    grade,
    bookName,
    bookNameEn,
    internalBookName,
    colorCode,
    chapterName,
    sectionName,
  ];
}
