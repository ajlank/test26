import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/search/domain/entities/recent_search_entity.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_enums.dart';
import 'package:one_ummah/features/quran/search/domain/repositories/search_repository.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/highlight_search_text_use_case.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/search_ayahs_use_case.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/validate_search_query_use_case.dart';
import 'quran_search_ui_state.dart';

/// Presenter for Quran search feature
/// Handles search operations, recent searches, and text highlighting
class QuranSearchPresenter extends BasePresenter<QuranSearchUiState>
    with CommonPresenterMixin<QuranSearchUiState> {
  @override
  final Obs<QuranSearchUiState> uiState = Obs(QuranSearchUiState.initial());

  @override
  QuranSearchUiState get currentUiState => uiState.value;

  // Dependencies
  final SearchRepository _searchRepository;
  final ValidateSearchQueryUseCase _validateQueryUseCase;
  final HighlightSearchTextUseCase _highlightUseCase;
  final SearchAyahsUseCase _searchAyahsUseCase;
  final SurahRepository _surahRepository;

  /// Text controller for the search query input
  final TextEditingController queryController = TextEditingController();

  QuranSearchPresenter()
    : _searchRepository = locate<SearchRepository>(),
      _validateQueryUseCase = locate<ValidateSearchQueryUseCase>(),
      _highlightUseCase = locate<HighlightSearchTextUseCase>(),
      _searchAyahsUseCase = locate<SearchAyahsUseCase>(),
      _surahRepository = locate<SurahRepository>();

  @override
  void onInit() {
    super.onInit();
    loadRecentSearches();
  }

  @override
  void onClose() {
    queryController.dispose();
    super.onClose();
  }

  /// Performs a search with the current query and settings
  Future<void> performSearch() async {
    final query = queryController.text.trim();

    // Validate the query
    final validation = _validateQueryUseCase.execute(query);
    if (!validation.isValid) {
      addUserMessage(validation.errorMessage!);
      return;
    }

    if (isClosed) return;

    uiState.value = currentUiState.copyWith(
      isSearching: true,
      searchQuery: query,
      searchResults: [],
      errorMessage: null,
    );

    try {
      final results = await _searchAyahsUseCase.execute(
        query: query,
        category: currentUiState.searchCategory,
        searchType: currentUiState.searchType,
        translationCodes: currentUiState.selectedTranslations,
      );

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        searchResults: results,
        hasSearched: true,
        isSearching: false,
      );

      // Save to recent searches
      await _saveRecentSearch(query);
    } catch (e) {
      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        isSearching: false,
        hasSearched: true,
        errorMessage: 'Search failed: $e',
      );
    }
  }

  /// Updates the search category (translation, tafsir, arabic)
  void updateSearchCategory(SearchCategory category) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchCategory: category);
  }

  /// Updates the search type (normal, exact, partial)
  void updateSearchType(SearchType type) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchType: type);
  }

  /// Updates the selected translations for search
  void updateSelectedTranslations(List<String> translations) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedTranslations: translations);
  }

  /// Toggles the visibility of advanced search options
  void toggleAdvancedSearch() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      isAdvancedSearchVisible: !currentUiState.isAdvancedSearchVisible,
    );
  }

  /// Loads recent searches from storage
  Future<void> loadRecentSearches() async {
    if (isClosed) return;

    try {
      final recentSearches = await _searchRepository.getRecentSearches();

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(recentSearches: recentSearches);
    } catch (e) {
      // Silently fail for recent searches loading
    }
  }

  /// Executes a search using a recent search entry
  Future<void> searchWithRecentSearch(RecentSearchEntity recent) async {
    if (isClosed) return;

    // Update the UI state with recent search parameters
    queryController.text = recent.query;
    uiState.value = currentUiState.copyWith(
      searchQuery: recent.query,
      searchCategory: recent.searchCategory,
      searchType: recent.searchType,
      selectedTranslations: recent.selectedTranslations,
    );

    // Perform the search
    await performSearch();
  }

  /// Clears all recent searches
  Future<void> clearRecentSearches() async {
    if (isClosed) return;

    try {
      await _searchRepository.clearRecentSearches();

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(recentSearches: []);
    } catch (e) {
      addUserMessage('Failed to clear recent searches');
    }
  }

  /// Deletes a single recent search from the list
  void deleteRecentSearch(RecentSearchEntity search) {
    if (isClosed) return;

    final updatedSearches = currentUiState.recentSearches
        .where((s) => s != search)
        .toList();

    uiState.value = currentUiState.copyWith(recentSearches: updatedSearches);

    // Note: Actual persistence deletion would need to be implemented
    // in the repository if required
  }

  /// Returns a TextSpan with highlighted search terms
  ///
  /// [text] - The text to highlight
  /// [normalStyle] - Style for non-highlighted text
  /// [highlightStyle] - Style for highlighted matches
  TextSpan getHighlightedText(
    String text, {
    TextStyle? normalStyle,
    TextStyle? highlightStyle,
  }) {
    return _highlightUseCase.execute(
      text: text,
      query: currentUiState.searchQuery,
      searchType: currentUiState.searchType,
      baseStyle: normalStyle ?? const TextStyle(),
      highlightStyle: highlightStyle ?? const TextStyle(),
    );
  }

  /// Clears the current search and results
  void clearSearch() {
    if (isClosed) return;

    queryController.clear();
    uiState.value = currentUiState.copyWith(
      searchQuery: '',
      searchResults: [],
      hasSearched: false,
      errorMessage: null,
    );
  }

  /// Saves a search query to recent searches
  Future<void> _saveRecentSearch(String query) async {
    try {
      final recentSearch = RecentSearchEntity(
        query: query,
        searchType: currentUiState.searchType,
        searchCategory: currentUiState.searchCategory,
        timestamp: DateTime.now(),
        selectedTranslations: currentUiState.selectedTranslations,
      );

      await _searchRepository.saveRecentSearch(recentSearch);

      // Reload recent searches to update the list
      await loadRecentSearches();
    } catch (e) {
      // Silently fail for saving recent search
    }
  }

  /// Gets surah name by serial number
  String? getSurahName(int surahSerial) {
    return _surahRepository.getSurahBySerialSync(surahSerial)?.name;
  }

  /// Gets surah Arabic name by serial number
  String? getSurahArabicName(int surahSerial) {
    return _surahRepository.getSurahBySerialSync(surahSerial)?.name;
  }
}
