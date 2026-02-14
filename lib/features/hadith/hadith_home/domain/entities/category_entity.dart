import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final int id;
  final String name;

  /// English name or abbreviation code for language-independent display (e.g., hexagon icon letter)
  final String? nameEn;

  /// Subtitle text for display (e.g., writer name for hadith books)
  final String? subtitle;

  /// Hex color code for the item (e.g., "#70bb65"). Used for hadith book hexagon colors.
  final String? colorCode;
  final String? icon;
  final int duaCount;
  final int subcatCount;

  final bool isDownloaded;
  final bool isDownloading;
  final double downloadProgress;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.nameEn,
    this.subtitle,
    this.colorCode,
    this.icon,
    this.duaCount = 0,
    this.subcatCount = 0,
    this.isDownloaded = true,
    this.isDownloading = false,
    this.downloadProgress = 0.0,
  });

  /// Get the icon text for hexagon display (language-independent).
  ///
  /// Matches al-hadith behavior:
  /// - Prefer `nameEn` (e.g., `abvr_code` like "B", "MU", "TI")
  /// - Fallback to the first letter of `name` if the text is too long
  String get iconText {
    final String source = (nameEn?.trim().isNotEmpty == true ? nameEn! : name)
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
    nameEn,
    subtitle,
    colorCode,
    icon,
    duaCount,
    subcatCount,
    isDownloaded,
    isDownloading,
    downloadProgress,
  ];
}

class SubcategoryEntity extends Equatable {
  final int id;
  final String name;
  final int? catId;
  final int duaCount;

  const SubcategoryEntity({
    required this.id,
    required this.name,
    this.catId,
    this.duaCount = 0,
  });

  @override
  List<Object?> get props => [id, name, catId, duaCount];
}
