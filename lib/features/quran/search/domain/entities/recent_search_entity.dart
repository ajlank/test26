import 'package:equatable/equatable.dart';

import 'search_enums.dart';

/// Entity representing a recent search query for persistence
class RecentSearchEntity extends Equatable {
  /// The search query string
  final String query;

  /// The type of search performed
  final SearchType searchType;

  /// The category of search (translation, tafsir, arabic)
  final SearchCategory searchCategory;

  /// When the search was performed
  final DateTime timestamp;

  /// List of translation codes that were selected during the search
  final List<String> selectedTranslations;

  const RecentSearchEntity({
    required this.query,
    required this.searchType,
    required this.searchCategory,
    required this.timestamp,
    required this.selectedTranslations,
  });

  @override
  List<Object?> get props => [
    query,
    searchType,
    searchCategory,
    timestamp,
    selectedTranslations,
  ];

  RecentSearchEntity copyWith({
    String? query,
    SearchType? searchType,
    SearchCategory? searchCategory,
    DateTime? timestamp,
    List<String>? selectedTranslations,
  }) {
    return RecentSearchEntity(
      query: query ?? this.query,
      searchType: searchType ?? this.searchType,
      searchCategory: searchCategory ?? this.searchCategory,
      timestamp: timestamp ?? this.timestamp,
      selectedTranslations: selectedTranslations ?? this.selectedTranslations,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'query': query,
      'searchType': searchType.name,
      'searchCategory': searchCategory.name,
      'timestamp': timestamp.toIso8601String(),
      'selectedTranslations': selectedTranslations,
    };
  }

  factory RecentSearchEntity.fromJson(Map<String, dynamic> json) {
    return RecentSearchEntity(
      query: json['query'] as String,
      searchType: SearchType.values.firstWhere(
        (e) => e.name == json['searchType'],
        orElse: () => SearchType.normal,
      ),
      searchCategory: SearchCategory.values.firstWhere(
        (e) => e.name == json['searchCategory'],
        orElse: () => SearchCategory.translation,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
      selectedTranslations: (json['selectedTranslations'] as List<dynamic>)
          .cast<String>(),
    );
  }
}
