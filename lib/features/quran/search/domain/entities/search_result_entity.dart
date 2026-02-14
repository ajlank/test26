import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';

import 'search_enums.dart';

/// Entity representing a search result from Quran search
class SearchResultEntity extends Equatable {
  /// Surah number (1-indexed)
  final int surahId;

  /// Ayah number (1-indexed)
  final int ayahId;

  /// Name of the Surah in English/transliteration
  final String surahName;

  /// Name of the Surah in Arabic
  final String surahNameArabic;

  /// Arabic text of the ayah
  final String arabicText;

  /// The text where the match was found (translation, tafsir, or Arabic)
  final String matchedText;

  /// Pre-computed highlighted text for display
  final TextSpan? highlightedText;

  /// The source category where the match was found
  final SearchCategory matchSource;

  const SearchResultEntity({
    required this.surahId,
    required this.ayahId,
    required this.surahName,
    required this.surahNameArabic,
    required this.arabicText,
    required this.matchedText,
    this.highlightedText,
    required this.matchSource,
  });

  @override
  List<Object?> get props => [
    surahId,
    ayahId,
    surahName,
    surahNameArabic,
    arabicText,
    matchedText,
    highlightedText,
    matchSource,
  ];

  SearchResultEntity copyWith({
    int? surahId,
    int? ayahId,
    String? surahName,
    String? surahNameArabic,
    String? arabicText,
    String? matchedText,
    TextSpan? highlightedText,
    SearchCategory? matchSource,
  }) {
    return SearchResultEntity(
      surahId: surahId ?? this.surahId,
      ayahId: ayahId ?? this.ayahId,
      surahName: surahName ?? this.surahName,
      surahNameArabic: surahNameArabic ?? this.surahNameArabic,
      arabicText: arabicText ?? this.arabicText,
      matchedText: matchedText ?? this.matchedText,
      highlightedText: highlightedText ?? this.highlightedText,
      matchSource: matchSource ?? this.matchSource,
    );
  }
}
