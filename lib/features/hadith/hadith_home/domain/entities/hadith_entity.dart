import 'package:equatable/equatable.dart';

class HadithEntity extends Equatable {
  final int id;
  final String name;
  final String? arabicText;
  final String? transliteration;
  final String? translation;
  final String? reference;
  final String? note;
  final int categoryId;
  final int subcategoryId;
  final String? narrator;
  final String? bookName;

  /// English book name or abbreviation code for language-independent display (e.g., hexagon icon letter)
  final String? bookNameEn;

  /// Hex color code for the book (e.g., "#FF5733")
  final String? colorCode;
  final String? chapterName;
  final String? grade;

  /// Hex color code for the grade badge (e.g., "#2E7D32") from database.
  final String? gradeColorHex;

  const HadithEntity({
    required this.id,
    required this.name,
    this.arabicText,
    this.transliteration,
    this.translation,
    this.reference,
    this.note,
    required this.categoryId,
    required this.subcategoryId,
    this.narrator,
    this.bookName,
    this.bookNameEn,
    this.colorCode,
    this.chapterName,
    this.grade,
    this.gradeColorHex,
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

  @override
  List<Object?> get props => [
    id,
    name,
    arabicText,
    transliteration,
    translation,
    reference,
    note,
    categoryId,
    subcategoryId,
    narrator,
    bookName,
    bookNameEn,
    colorCode,
    chapterName,
    grade,
    gradeColorHex,
  ];
}
