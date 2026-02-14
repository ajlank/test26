import 'package:equatable/equatable.dart';

/// Entity representing a Tafsir source/book
class TafsirSourceEntity extends Equatable {
  /// Unique identifier for the tafsir source
  final String id;

  /// Name of the tafsir (e.g., "Tafsir Ibn Kathir", "Tafsir Maariful Quran")
  final String name;

  /// Language code of the tafsir (e.g., "EN", "BN", "AR")
  final String languageCode;

  /// Full language name (e.g., "English", "Bengali", "Arabic")
  final String languageName;

  /// Whether this tafsir source is currently selected/active
  final bool isSelected;

  /// Author or scholar name
  final String? authorName;

  const TafsirSourceEntity({
    required this.id,
    required this.name,
    required this.languageCode,
    required this.languageName,
    this.isSelected = false,
    this.authorName,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    languageCode,
    languageName,
    isSelected,
    authorName,
  ];

  TafsirSourceEntity copyWith({
    String? id,
    String? name,
    String? languageCode,
    String? languageName,
    bool? isSelected,
    String? authorName,
  }) {
    return TafsirSourceEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      languageCode: languageCode ?? this.languageCode,
      languageName: languageName ?? this.languageName,
      isSelected: isSelected ?? this.isSelected,
      authorName: authorName ?? this.authorName,
    );
  }

  /// Display label for tabs: "LanguageCode: TafsirName"
  String get displayLabel => '$languageCode: $name';
}
