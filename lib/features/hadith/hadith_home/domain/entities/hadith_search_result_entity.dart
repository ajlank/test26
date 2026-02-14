import 'dart:ui' show TextRange;

import 'package:equatable/equatable.dart';

import 'hadith_book_entity.dart';
import 'hadith_detail_entity.dart';

/// Entity representing a search result for a hadith.
///
/// This entity wraps a [HadithDetailEntity] along with its associated
/// [HadithBookEntity] and includes search-specific metadata such as
/// relevance score, text density, and matched text ranges for highlighting.
class HadithSearchResultEntity extends Equatable {
  /// The hadith that matched the search query
  final HadithDetailEntity hadith;

  /// The book this hadith belongs to
  final HadithBookEntity book;

  /// Relevance score calculated based on match quality
  ///
  /// Higher scores indicate better matches. Score is calculated based on:
  /// - Exact phrase matches (highest weight)
  /// - Token matches in Bangla and Arabic text
  /// - Consecutive token bonuses
  /// - Early match position bonuses
  final double relevanceScore;

  /// Density of matched characters in the text
  ///
  /// Calculated as: matched characters / total characters
  /// Values range from 0.0 to 1.0
  final double density;

  /// Text ranges that matched the search query
  ///
  /// Used for highlighting matched portions of text in the UI
  final List<TextRange> matchedRanges;

  const HadithSearchResultEntity({
    required this.hadith,
    required this.book,
    required this.relevanceScore,
    required this.density,
    required this.matchedRanges,
  });

  /// Creates a copy of this entity with the given fields replaced
  HadithSearchResultEntity copyWith({
    HadithDetailEntity? hadith,
    HadithBookEntity? book,
    double? relevanceScore,
    double? density,
    List<TextRange>? matchedRanges,
  }) {
    return HadithSearchResultEntity(
      hadith: hadith ?? this.hadith,
      book: book ?? this.book,
      relevanceScore: relevanceScore ?? this.relevanceScore,
      density: density ?? this.density,
      matchedRanges: matchedRanges ?? this.matchedRanges,
    );
  }

  @override
  List<Object?> get props => [
    hadith,
    book,
    relevanceScore,
    density,
    matchedRanges,
  ];
}
