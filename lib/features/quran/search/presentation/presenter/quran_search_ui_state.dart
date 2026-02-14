import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_enums.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_result_entity.dart';
import 'package:one_ummah/features/quran/search/domain/entities/recent_search_entity.dart';

/// UI state for the Quran search feature
class QuranSearchUiState extends BaseUiState {
  final String searchQuery;
  final SearchCategory searchCategory;
  final SearchType searchType;
  final List<String> selectedTranslations;
  final List<SearchResultEntity> searchResults;
  final List<RecentSearchEntity> recentSearches;
  final bool isSearching;
  final bool hasSearched;
  final String? errorMessage;
  final bool isAdvancedSearchVisible;

  const QuranSearchUiState({
    super.isLoading = false,
    super.userMessage,
    this.searchQuery = '',
    this.searchCategory = SearchCategory.translation,
    this.searchType = SearchType.normal,
    this.selectedTranslations = const ['en'],
    this.searchResults = const [],
    this.recentSearches = const [],
    this.isSearching = false,
    this.hasSearched = false,
    this.errorMessage,
    this.isAdvancedSearchVisible = false,
  });

  /// Factory constructor for initial state
  factory QuranSearchUiState.initial() => const QuranSearchUiState();

  /// Returns true if there are search results
  bool get hasResults => searchResults.isNotEmpty;

  /// Returns true if a search was performed but returned no results
  bool get hasNoResults => hasSearched && searchResults.isEmpty;

  /// Returns the total number of search results
  int get resultCount => searchResults.length;

  @override
  QuranSearchUiState copyWith({
    bool? isLoading,
    String? userMessage,
    String? searchQuery,
    SearchCategory? searchCategory,
    SearchType? searchType,
    List<String>? selectedTranslations,
    List<SearchResultEntity>? searchResults,
    List<RecentSearchEntity>? recentSearches,
    bool? isSearching,
    bool? hasSearched,
    String? errorMessage,
    bool? isAdvancedSearchVisible,
  }) {
    return QuranSearchUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      searchCategory: searchCategory ?? this.searchCategory,
      searchType: searchType ?? this.searchType,
      selectedTranslations: selectedTranslations ?? this.selectedTranslations,
      searchResults: searchResults ?? this.searchResults,
      recentSearches: recentSearches ?? this.recentSearches,
      isSearching: isSearching ?? this.isSearching,
      hasSearched: hasSearched ?? this.hasSearched,
      errorMessage: errorMessage,
      isAdvancedSearchVisible:
          isAdvancedSearchVisible ?? this.isAdvancedSearchVisible,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    searchQuery,
    searchCategory,
    searchType,
    selectedTranslations,
    searchResults,
    recentSearches,
    isSearching,
    hasSearched,
    errorMessage,
    isAdvancedSearchVisible,
  ];
}
