import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';

/// UI state for hadith search results page
class HadithSearchResultsUiState extends BaseUiState {
  /// The list of search results
  final List<HadithSearchResultEntity> results;

  /// The search query that was executed
  final String searchQuery;

  /// Whether search is currently in progress
  final bool isSearching;

  /// Total count of results found (may differ from results.length if paginated)
  final int totalCount;

  /// Error message if search failed
  final String? errorMessage;

  const HadithSearchResultsUiState({
    super.isLoading = false,
    super.userMessage,
    this.results = const [],
    this.searchQuery = '',
    this.isSearching = false,
    this.totalCount = 0,
    this.errorMessage,
  });

  factory HadithSearchResultsUiState.initial() {
    return const HadithSearchResultsUiState(isLoading: true);
  }

  /// Check if there are results to display
  bool get hasResults => results.isNotEmpty;

  /// Check if the search resulted in no matches
  bool get isEmpty => !isLoading && !isSearching && results.isEmpty;

  @override
  HadithSearchResultsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<HadithSearchResultEntity>? results,
    String? searchQuery,
    bool? isSearching,
    int? totalCount,
    String? errorMessage,
  }) {
    return HadithSearchResultsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      results: results ?? this.results,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
      totalCount: totalCount ?? this.totalCount,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    results,
    searchQuery,
    isSearching,
    totalCount,
    errorMessage,
  ];
}
