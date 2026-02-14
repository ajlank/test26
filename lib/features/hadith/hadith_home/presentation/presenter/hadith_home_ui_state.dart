import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_category_entity.dart';

enum HadithTabType { hadithBooks, subjectwiseHadith }

class HadithHomeUiState extends BaseUiState {
  final int selectedTabIndex;
  final HadithTabType selectedHadithTab;
  final List<HadithBookEntity> books;
  final List<HadithBookEntity> allBooks;
  final List<SubjectwiseCategoryEntity> subjectwiseCategories;
  final List<SubjectwiseCategoryEntity> allSubjectwiseCategories;
  final bool isBooksLoading;
  final HadithLastReadEntity? lastRead;
  final Map<int, double> downloadProgress;
  final Set<int> downloadingBookIds;

  // Search state fields
  /// The current search query string
  final String searchQuery;

  /// List of search results with relevance scoring
  final List<HadithSearchResultEntity> searchResults;

  /// True when search mode is active (search UI is shown)
  final bool isSearching;

  /// True while executing search (loading state)
  final bool isSearchLoading;

  /// Total count of search results across all books
  final int totalSearchResultCount;

  /// Book IDs selected for search (empty = all books)
  final Set<int> selectedSearchBookIds;

  /// Search type: 'normal', 'full', 'partial' (as String for simplicity)
  final String selectedSearchType;

  /// Search suggestions based on history or autocomplete
  final List<String> searchSuggestions;

  const HadithHomeUiState({
    super.isLoading = false,
    super.userMessage,
    this.selectedTabIndex = 0,
    this.selectedHadithTab = HadithTabType.hadithBooks,
    this.books = const [],
    this.allBooks = const [],
    this.subjectwiseCategories = const [],
    this.allSubjectwiseCategories = const [],
    this.isBooksLoading = false,
    this.lastRead,
    this.downloadProgress = const {},
    this.downloadingBookIds = const {},
    // Search defaults
    this.searchQuery = '',
    this.searchResults = const [],
    this.isSearching = false,
    this.isSearchLoading = false,
    this.totalSearchResultCount = 0,
    this.selectedSearchBookIds = const {},
    this.selectedSearchType = 'normal',
    this.searchSuggestions = const [],
  });

  factory HadithHomeUiState.initial() {
    return const HadithHomeUiState(isLoading: false, isBooksLoading: true);
  }

  bool get hasLastRead => lastRead != null;

  /// Check if all books are selected for search
  bool get allBooksSelected =>
      allBooks.isNotEmpty && selectedSearchBookIds.length == allBooks.length;

  /// Check if some (but not all) books are selected
  bool get someBooksSelected =>
      selectedSearchBookIds.isNotEmpty && !allBooksSelected;

  @override
  HadithHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? selectedTabIndex,
    HadithTabType? selectedHadithTab,
    List<HadithBookEntity>? books,
    List<HadithBookEntity>? allBooks,
    List<SubjectwiseCategoryEntity>? subjectwiseCategories,
    List<SubjectwiseCategoryEntity>? allSubjectwiseCategories,
    bool? isBooksLoading,
    HadithLastReadEntity? lastRead,
    Map<int, double>? downloadProgress,
    Set<int>? downloadingBookIds,
    // Search fields
    String? searchQuery,
    List<HadithSearchResultEntity>? searchResults,
    bool? isSearching,
    bool? isSearchLoading,
    int? totalSearchResultCount,
    Set<int>? selectedSearchBookIds,
    String? selectedSearchType,
    List<String>? searchSuggestions,
  }) {
    return HadithHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedHadithTab: selectedHadithTab ?? this.selectedHadithTab,
      books: books ?? this.books,
      allBooks: allBooks ?? this.allBooks,
      subjectwiseCategories:
          subjectwiseCategories ?? this.subjectwiseCategories,
      allSubjectwiseCategories:
          allSubjectwiseCategories ?? this.allSubjectwiseCategories,
      isBooksLoading: isBooksLoading ?? this.isBooksLoading,
      lastRead: lastRead ?? this.lastRead,
      downloadProgress: downloadProgress ?? this.downloadProgress,
      downloadingBookIds: downloadingBookIds ?? this.downloadingBookIds,
      // Search fields
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: searchResults ?? this.searchResults,
      isSearching: isSearching ?? this.isSearching,
      isSearchLoading: isSearchLoading ?? this.isSearchLoading,
      totalSearchResultCount:
          totalSearchResultCount ?? this.totalSearchResultCount,
      selectedSearchBookIds:
          selectedSearchBookIds ?? this.selectedSearchBookIds,
      selectedSearchType: selectedSearchType ?? this.selectedSearchType,
      searchSuggestions: searchSuggestions ?? this.searchSuggestions,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedTabIndex,
    selectedHadithTab,
    books,
    allBooks,
    subjectwiseCategories,
    allSubjectwiseCategories,
    isBooksLoading,
    lastRead,
    downloadProgress,
    downloadingBookIds,
    // Search fields
    searchQuery,
    searchResults,
    isSearching,
    isSearchLoading,
    totalSearchResultCount,
    selectedSearchBookIds,
    selectedSearchType,
    searchSuggestions,
  ];
}
