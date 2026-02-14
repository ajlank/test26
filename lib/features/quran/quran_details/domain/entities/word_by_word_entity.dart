import 'package:equatable/equatable.dart';

/// Entity representing a single word in an Ayah with its translation.
///
/// Contains the Arabic text and its corresponding English translation
/// for word-by-word display in the Quran Details screen.
class WordByWordEntity extends Equatable {
  /// Position of the word in the ayah (0-indexed)
  final int position;

  /// Arabic text of the word in Uthmani script
  final String arabicText;

  /// English translation of the word
  final String translation;

  /// Optional transliteration of the word
  final String? transliteration;

  /// Optional annotation JSON for tajweed coloring
  final String? annotationJson;

  const WordByWordEntity({
    required this.position,
    required this.arabicText,
    required this.translation,
    this.transliteration,
    this.annotationJson,
  });

  @override
  List<Object?> get props => [
    position,
    arabicText,
    translation,
    transliteration,
    annotationJson,
  ];

  /// Creates a copy of this entity with the given fields replaced
  WordByWordEntity copyWith({
    int? position,
    String? arabicText,
    String? translation,
    String? transliteration,
    String? annotationJson,
  }) {
    return WordByWordEntity(
      position: position ?? this.position,
      arabicText: arabicText ?? this.arabicText,
      translation: translation ?? this.translation,
      transliteration: transliteration ?? this.transliteration,
      annotationJson: annotationJson ?? this.annotationJson,
    );
  }
}
