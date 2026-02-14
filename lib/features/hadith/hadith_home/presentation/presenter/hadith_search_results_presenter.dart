import 'dart:ui' show TextRange;

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/search_type_enum.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_all_hadith_books_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/search_hadiths_use_case.dart';
import 'package:one_ummah/features/hadith/shared/helpers/text_highlighter.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';

import 'hadith_search_results_ui_state.dart';

/// Presenter for hadith search results page
///
/// Handles:
/// - Executing search queries across selected books
/// - Computing relevance scores for results
/// - Managing search state and loading
class HadithSearchResultsPresenter
    extends BasePresenter<HadithSearchResultsUiState>
    with CommonPresenterMixin<HadithSearchResultsUiState> {
  @override
  final Obs<HadithSearchResultsUiState> uiState =
      Obs<HadithSearchResultsUiState>(HadithSearchResultsUiState.initial());

  @override
  HadithSearchResultsUiState get currentUiState => uiState.value;

  /// Initialize the presenter with search parameters
  Future<void> initWithParams({
    required String searchQuery,
    List<int>? selectedBookIds,
    HadithSearchType searchType = HadithSearchType.normal,
  }) async {
    uiState.value = currentUiState.copyWith(
      isLoading: true,
      searchQuery: searchQuery,
    );

    await _executeSearch(
      query: searchQuery,
      selectedBookIds: selectedBookIds,
      searchType: searchType,
    );
  }

  /// Execute the search across selected books
  Future<void> _executeSearch({
    required String query,
    List<int>? selectedBookIds,
    required HadithSearchType searchType,
  }) async {
    if (query.trim().isEmpty) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        results: [],
        totalCount: 0,
      );
      return;
    }

    try {
      uiState.value = currentUiState.copyWith(isSearching: true);

      final languageCode = locate<HadithLanguageService>().getLanguageCode();
      final getAllBooks = locate<GetAllHadithBooksUseCase>();
      final searchHadiths = locate<SearchHadithsUseCase>();

      // Get all books to filter by selected IDs
      final List<HadithBookEntity> allBooks = await getAllBooks(
        languageCode: languageCode,
      );

      // Filter to only downloaded books
      final List<HadithBookEntity> downloadedBooks = allBooks
          .where((book) => book.isDownloaded)
          .toList();

      // Filter by selected book IDs if provided
      final List<HadithBookEntity> booksToSearch;
      if (selectedBookIds != null && selectedBookIds.isNotEmpty) {
        booksToSearch = downloadedBooks
            .where((book) => selectedBookIds.contains(book.id))
            .toList();
      } else {
        booksToSearch = downloadedBooks;
      }

      // Execute search across all selected books
      final List<HadithSearchResultEntity> allResults = [];

      for (final HadithBookEntity book in booksToSearch) {
        try {
          final List<HadithDetailEntity> hadiths = await searchHadiths(
            bookName: book.bookName,
            query: query,
            languageCode: languageCode,
          );

          // Convert to search result entities with scoring
          for (final hadith in hadiths) {
            final result = _createSearchResult(
              hadith: hadith,
              book: book,
              query: query,
            );
            allResults.add(result);
          }
        } catch (_) {
          // Skip books that fail to search
          continue;
        }
      }

      // Sort by relevance score (highest first)
      allResults.sort((a, b) => b.relevanceScore.compareTo(a.relevanceScore));

      // Limit results to prevent performance issues
      const int maxResults = 1000;
      final List<HadithSearchResultEntity> limitedResults =
          allResults.length > maxResults
          ? allResults.sublist(0, maxResults)
          : allResults;

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        isSearching: false,
        results: limitedResults,
        totalCount: allResults.length,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        isSearching: false,
        results: [],
        errorMessage: 'Search failed. Please try again.',
      );
    }
  }

  /// Create a search result entity with relevance scoring
  HadithSearchResultEntity _createSearchResult({
    required HadithDetailEntity hadith,
    required HadithBookEntity book,
    required String query,
  }) {
    // Calculate relevance score
    final double score = _calculateRelevanceScore(hadith, query);

    // Calculate density
    final double density = _calculateDensity(hadith, query);

    // Find matched ranges for highlighting
    final List<TextRange> matchedRanges = _findMatchedRanges(hadith, query);

    // Enrich hadith with book info if not already present
    final enrichedHadith = HadithDetailEntity(
      chapterId: hadith.chapterId,
      sectionId: hadith.sectionId,
      hadithId: hadith.hadithId,
      narrator: hadith.narrator,
      content: hadith.content,
      arabicText: hadith.arabicText,
      arabicTextWithoutDiacritics: hadith.arabicTextWithoutDiacritics,
      note: hadith.note,
      gradeId: hadith.gradeId,
      grade: hadith.grade,
      bookName: hadith.bookName ?? book.getTitle('en'),
      bookNameEn: hadith.bookNameEn ?? book.abvrCode,
      internalBookName: hadith.internalBookName ?? book.bookName,
      colorCode: hadith.colorCode ?? book.colorCode,
      chapterName: hadith.chapterName,
      sectionName: hadith.sectionName,
    );

    return HadithSearchResultEntity(
      hadith: enrichedHadith,
      book: book,
      relevanceScore: score,
      density: density,
      matchedRanges: matchedRanges,
    );
  }

  /// Calculate relevance score for a hadith based on query matches
  ///
  /// Scoring weights:
  /// - Exact match in content: 1200 points
  /// - Exact match in Arabic: 1100 points
  /// - Token match in content: 80 points per token
  /// - Token match in Arabic: 65 points per token
  /// - Early match bonus: +100 points if match is in first 100 chars
  double _calculateRelevanceScore(HadithDetailEntity hadith, String query) {
    double score = 0.0;
    final String queryLower = query.toLowerCase();
    final List<String> queryTokens = queryLower.split(RegExp(r'\s+'));

    // Check content/translation text
    final String? content = hadith.content;
    if (content != null && content.isNotEmpty) {
      final String contentLower = content.toLowerCase();

      // Exact phrase match bonus
      if (contentLower.contains(queryLower)) {
        score += 1200;
        // Early match bonus
        if (contentLower.indexOf(queryLower) < 100) {
          score += 100;
        }
      }

      // Token matches
      for (final String token in queryTokens) {
        if (token.isNotEmpty && contentLower.contains(token)) {
          score += 80;
        }
      }
    }

    // Check Arabic text
    final String? arabicText = hadith.arabicText;
    if (arabicText != null && arabicText.isNotEmpty) {
      // Exact phrase match bonus
      if (arabicText.contains(query)) {
        score += 1100;
        if (arabicText.indexOf(query) < 100) {
          score += 100;
        }
      }

      // Token matches (for Arabic, match individual tokens)
      for (final String token in queryTokens) {
        if (token.isNotEmpty && arabicText.contains(token)) {
          score += 65;
        }
      }
    }

    // Check narrator for bonus points
    final String? narrator = hadith.narrator;
    if (narrator != null && narrator.toLowerCase().contains(queryLower)) {
      score += 50;
    }

    return score;
  }

  /// Calculate density of matched characters in the text
  double _calculateDensity(HadithDetailEntity hadith, String query) {
    final String content = hadith.content ?? hadith.arabicText ?? '';
    if (content.isEmpty) return 0.0;

    final List<TextRange> ranges = TextHighlighter.findMatchRanges(
      content,
      query,
    );

    if (ranges.isEmpty) return 0.0;

    int matchedChars = 0;
    for (final range in ranges) {
      matchedChars += range.end - range.start;
    }

    return matchedChars / content.length;
  }

  /// Find text ranges that match the query for highlighting
  List<TextRange> _findMatchedRanges(HadithDetailEntity hadith, String query) {
    // Prefer content/translation for highlighting
    final String text = hadith.content ?? hadith.arabicText ?? '';
    if (text.isEmpty) return [];

    // Find all matching ranges
    return TextHighlighter.findMatchRanges(text, query);
  }

  /// Clear search results
  void clearResults() {
    uiState.value = const HadithSearchResultsUiState(
      isLoading: false,
      results: [],
      totalCount: 0,
    );
  }
}
