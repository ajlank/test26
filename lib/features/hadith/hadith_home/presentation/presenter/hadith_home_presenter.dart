import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/search_type_enum.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_all_hadith_books_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_last_read_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/search_hadiths_use_case.dart';
import 'package:one_ummah/features/hadith/shared/helpers/hadith_relevance_helper.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/hadith/shared/utils/book_writer_map.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'hadith_home_ui_state.dart';

/// Presenter for Hadith Home screen
/// Loads hadith books from database
class HadithHomePresenter extends BasePresenter<HadithHomeUiState>
    with CommonPresenterMixin<HadithHomeUiState>, GetTickerProviderStateMixin {
  late TabController tabController;
  final TextEditingController searchTextController = TextEditingController();

  Timer? _homeSearchDebounce;

  /// Map of book ID to CancelToken for active downloads
  final Map<int, CancelToken> _downloadCancelTokens = {};

  /// Timer for search throttling (1 second delay between searches)
  Timer? _searchThrottleTimer;

  /// CancelToken for cancelling ongoing search operations
  CancelToken? _searchCancelToken;

  /// Last search timestamp for throttling
  DateTime? _lastSearchTime;

  /// Throttle duration for search (1 second)
  static const Duration _searchThrottleDuration = Duration(seconds: 1);

  HadithLastReadEntity? _lastRead;
  bool _isLastReadDismissed = false;

  /// Get the last read entity
  HadithLastReadEntity? get lastRead => _lastRead;

  /// Check if last read should be shown (exists and not dismissed)
  bool get showLastRead => hasLastRead && !_isLastReadDismissed;

  /// Dismiss the last read widget (hide only, don't clear data)
  void dismissLastRead() {
    _isLastReadDismissed = true;
    uiState.refresh();
  }

  /// Check if there's a valid last read
  bool get hasLastRead => _lastRead != null;

  /// Get last read hadith number for display
  int get lastReadHadithNumber => _lastRead?.hadithNumber ?? 0;

  /// Get last read book name for display
  String get lastReadBookName => _lastRead?.bookName ?? '';

  @override
  final Obs<HadithHomeUiState> uiState = Obs<HadithHomeUiState>(
    HadithHomeUiState.initial(),
  );

  @override
  HadithHomeUiState get currentUiState => uiState.value;

  /// Check if current language requires download
  /// All languages now require on-demand download (no bundled databases)
  bool get requiresDownload => true;

  /// Get hadith books as CategoryEntity for display
  List<CategoryEntity> get hadithBookCategories {
    return currentUiState.books.map((book) {
      final isDownloading = currentUiState.downloadingBookIds.contains(book.id);
      final progress = currentUiState.downloadProgress[book.id] ?? 0.0;

      // Use abvrCode if available, otherwise use English title for icon letter
      // Following al-hadith-flutter pattern: icon letter always remains in English
      final iconSource = book.abvrCode.trim().isNotEmpty
          ? book.abvrCode
          : book.titleEn;

      return CategoryEntity(
        id: book.id,
        name: book.getTitle(getCurrentLanguageCode()),
        nameEn: iconSource,
        subtitle: getWriterNameByBookId(book.id, getCurrentLanguageCode()),
        colorCode: book.colorCode,
        duaCount: book.getNumberOfHadis(getCurrentLanguageCode()),
        subcatCount: book.numberOfChapters,
        icon: SvgPath.iconBook2,
        isDownloaded: book.isDownloaded,
        isDownloading: isDownloading,
        downloadProgress: progress,
      );
    }).toList();
  }

  /// Get subjectwise categories as CategoryEntity for display
  List<CategoryEntity> get subjectwiseCategories {
    return currentUiState.subjectwiseCategories.asMap().entries.map((entry) {
      final int index = entry.key;
      final category = entry.value;
      return CategoryEntity(
        id: category.id,
        name: category.title,
        // Use position number (1, 2, 3...) for icon letter since subjectwise
        // categories don't have English titles in the database
        nameEn: '${index + 1}',
        duaCount: category.hadithCount,
        subcatCount: category.subcategoryCount,
        icon: SvgPath.iconDuaImportance,
      );
    }).toList();
  }

  /// Get the actual book entities
  List<HadithBookEntity> get books => currentUiState.books;

  /// Get a book by ID
  HadithBookEntity? getBookById(int id) {
    try {
      return currentUiState.books.firstWhere((book) => book.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<HadithChapterEntity?> getChapterById(
    String bookName,
    int chapterId,
  ) async {
    try {
      final repository = locate<HadithRepository>();
      return await repository.getChapterById(bookName, chapterId);
    } catch (_) {
      return null;
    }
  }

  String getCurrentLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );

    tabController.addListener(_onTabChanged);

    // Load books from database
    _loadBooks();
    // Load subjectwise categories
    _loadSubjectwiseCategories();
    // Load last read
    _loadLastRead();

    // Listen to hadith language changes
    final settingsPresenter = locate<SettingsPresenter>();
    _lastHadithLanguage =
        settingsPresenter.currentUiState.selectedHadithLanguage;
    addSubscription(
      settingsPresenter.uiState.listen((_) => _onSettingsChanged()),
    );
  }

  String _lastHadithLanguage = '';
  void _onSettingsChanged() {
    final settingsPresenter = locate<SettingsPresenter>();
    final currentLanguage =
        settingsPresenter.currentUiState.selectedHadithLanguage;
    if (_lastHadithLanguage != currentLanguage) {
      _lastHadithLanguage = currentLanguage;
      _loadBooks();
      _loadSubjectwiseCategories();
    }
  }

  /// Load last read using GetLastReadUseCase
  void _loadLastRead() {
    try {
      final getLastRead = locate<GetLastReadUseCase>();
      _lastRead = getLastRead();
    } catch (_) {
      _lastRead = null;
    }
  }

  /// Refresh last read data
  void refreshLastRead() {
    _isLastReadDismissed = false; // Reset dismiss state on refresh
    _loadLastRead();
    uiState.refresh();
  }

  /// Load books using GetAllHadithBooksUseCase
  Future<void> _loadBooks() async {
    uiState.value = currentUiState.copyWith(isBooksLoading: true);

    try {
      final getAllBooks = locate<GetAllHadithBooksUseCase>();
      final languageCode = getCurrentLanguageCode();
      final books = await getAllBooks(languageCode: languageCode);

      uiState.value = currentUiState.copyWith(
        books: books,
        allBooks: books,
        isBooksLoading: false,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isBooksLoading: false,
        userMessage: 'Failed to load books',
      );
    }
  }

  /// Load subjectwise categories from database
  Future<void> _loadSubjectwiseCategories() async {
    try {
      final repository = locate<HadithRepository>();
      final languageCode = getCurrentLanguageCode();
      final categories = await repository.getAllSubjectwiseCategories(
        languageCode: languageCode,
      );
      uiState.value = currentUiState.copyWith(
        subjectwiseCategories: categories,
        allSubjectwiseCategories: categories,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        subjectwiseCategories: [],
        allSubjectwiseCategories: [],
      );
    }
  }

  /// Refresh books
  Future<void> refreshBooks() async {
    await _loadBooks();
  }

  /// Silently refresh a single book's download status without showing loading state
  Future<void> _refreshSingleBookStatus(int bookId) async {
    try {
      final getAllBooks = locate<GetAllHadithBooksUseCase>();
      final languageCode = getCurrentLanguageCode();
      final updatedBooks = await getAllBooks(languageCode: languageCode);

      // Update books without setting loading state
      uiState.value = currentUiState.copyWith(books: updatedBooks);
    } catch (_) {
      // Silently fail - book list will refresh on next load
    }
  }

  /// Listen to tab controller changes and update UI state
  void _onTabChanged() {
    if (!tabController.indexIsChanging && !isClosed) {
      final HadithTabType tabType = tabController.index == 0
          ? HadithTabType.hadithBooks
          : HadithTabType.subjectwiseHadith;
      uiState.value = currentUiState.copyWith(
        selectedHadithTab: tabType,
        selectedTabIndex: tabController.index,
      );
    }
  }

  /// Handle tab change from UI (essential for UI functionality)
  void onTabChanged(int index) {
    if (isClosed) return;
    if (tabController.index != index) {
      tabController.animateTo(index);
    }
    final HadithTabType tabType = index == 0
        ? HadithTabType.hadithBooks
        : HadithTabType.subjectwiseHadith;
    uiState.value = currentUiState.copyWith(
      selectedTabIndex: index,
      selectedHadithTab: tabType,
    );
  }

  /// Start downloading a book directly from the card
  Future<bool> startBookDownload(int bookId) async {
    final book = getBookById(bookId);
    if (book == null || book.isDownloaded) return false;

    final languageCode = getCurrentLanguageCode();

    // Create cancel token for this download
    final cancelToken = CancelToken();
    _downloadCancelTokens[bookId] = cancelToken;

    // Mark as downloading
    final newDownloadingIds = Set<int>.from(currentUiState.downloadingBookIds)
      ..add(bookId);
    uiState.value = currentUiState.copyWith(
      downloadingBookIds: newDownloadingIds,
    );

    try {
      final downloader = locate<HadithDownloadService>();
      await downloader.downloadAndExtractBook(
        bookName: book.bookName,
        languageCode: languageCode,
        onProgress: (progress) => _updateDownloadProgress(bookId, progress),
        cancelToken: cancelToken,
      );

      // Download complete - update book status silently and clear progress
      await _refreshSingleBookStatus(bookId);
      _clearDownloadState(bookId);
      return true;
    } catch (e) {
      _clearDownloadState(bookId);
      // Don't show error message if cancelled by user
      if (e is DioException && e.type == DioExceptionType.cancel) {
        return false;
      }
      addUserMessage('Download failed: ${book.getTitle(languageCode)}');
      return false;
    }
  }

  /// Cancel an ongoing book download
  void cancelBookDownload(int bookId) {
    final cancelToken = _downloadCancelTokens[bookId];
    if (cancelToken != null && !cancelToken.isCancelled) {
      cancelToken.cancel('Download cancelled by user');
    }
    _downloadCancelTokens.remove(bookId);
    _clearDownloadState(bookId);
  }

  void _updateDownloadProgress(int bookId, double progress) {
    if (isClosed) return;
    final newProgress = Map<int, double>.from(currentUiState.downloadProgress);
    newProgress[bookId] = progress;
    uiState.value = currentUiState.copyWith(downloadProgress: newProgress);
  }

  void _clearDownloadState(int bookId) {
    if (isClosed) return;
    final newDownloadingIds = Set<int>.from(currentUiState.downloadingBookIds)
      ..remove(bookId);
    final newProgress = Map<int, double>.from(currentUiState.downloadProgress)
      ..remove(bookId);
    uiState.value = currentUiState.copyWith(
      downloadingBookIds: newDownloadingIds,
      downloadProgress: newProgress,
    );
  }

  void searchHome(String value) {
    if (_homeSearchDebounce?.isActive ?? false) _homeSearchDebounce!.cancel();
    _homeSearchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (isClosed) return;

      final String query = value.trim().toLowerCase();

      if (query.isEmpty) {
        uiState.value = currentUiState.copyWith(
          books: currentUiState.allBooks,
          subjectwiseCategories: currentUiState.allSubjectwiseCategories,
        );
        return;
      }

      final String normalizedQuery = _translateBengaliToEnglish(query);

      // Filter books
      final List<HadithBookEntity> filteredBooks = currentUiState.allBooks
          .where((b) {
            return b.titleEn.toLowerCase().contains(query) ||
                b.titleBn.toLowerCase().contains(query) ||
                b.bookName.toLowerCase().contains(query) ||
                b.id.toString().contains(normalizedQuery);
          })
          .toList();

      // Filter subjectwise categories
      final List<SubjectwiseCategoryEntity> filteredCategories = currentUiState
          .allSubjectwiseCategories
          .where((c) {
            return c.title.toLowerCase().contains(query) ||
                c.id.toString().contains(normalizedQuery);
          })
          .toList();

      uiState.value = currentUiState.copyWith(
        books: filteredBooks,
        subjectwiseCategories: filteredCategories,
      );
    });
  }

  String _translateBengaliToEnglish(String input) {
    const Map<String, String> bnToEn = {
      '০': '0',
      '১': '1',
      '২': '2',
      '৩': '3',
      '৪': '4',
      '৫': '5',
      '৬': '6',
      '৭': '7',
      '৮': '8',
      '৯': '9',
    };
    String output = input;
    bnToEn.forEach((bn, en) => output = output.replaceAll(bn, en));
    return output;
  }

  // ============== Search Methods ==============

  /// Get selected book IDs for search
  Set<int> get selectedSearchBookIds => currentUiState.selectedSearchBookIds;

  /// Get the selected search type as string ('normal', 'full', 'partial')
  String get selectedSearchType => currentUiState.selectedSearchType;

  /// Get search type index for radio buttons (0=normal, 1=full, 2=partial)
  int get searchTypeIndex {
    switch (currentUiState.selectedSearchType) {
      case 'full':
        return 1;
      case 'partial':
        return 2;
      default:
        return 0;
    }
  }

  /// Check if search is loading
  bool get isSearchLoading => currentUiState.isSearchLoading;

  /// Check if all books are selected
  bool get allBooksSelected => currentUiState.allBooksSelected;

  /// Get the current search query
  String get searchQuery => currentUiState.searchQuery;

  /// Get search results
  List<HadithSearchResultEntity> get searchResults =>
      currentUiState.searchResults;

  /// Check if currently searching
  bool get isSearching => currentUiState.isSearching;

  /// Get total search result count
  int get totalSearchResultCount => currentUiState.totalSearchResultCount;

  /// Get search suggestions
  List<String> get searchSuggestions => currentUiState.searchSuggestions;

  /// Open search mode - Set isSearching = true
  void openSearch() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isSearching: true);
  }

  /// Close search mode - Set isSearching = false, clear results
  void closeSearch() {
    if (isClosed) return;
    _cancelSearch();
    uiState.value = currentUiState.copyWith(
      isSearching: false,
      searchQuery: '',
      searchResults: [],
      totalSearchResultCount: 0,
      isSearchLoading: false,
      searchSuggestions: [],
    );
  }

  /// Toggle a book's selection for search
  void toggleBookSelection(int bookId) {
    if (isClosed) return;
    final currentIds = Set<int>.from(currentUiState.selectedSearchBookIds);
    if (currentIds.contains(bookId)) {
      currentIds.remove(bookId);
    } else {
      currentIds.add(bookId);
    }
    uiState.value = currentUiState.copyWith(selectedSearchBookIds: currentIds);
  }

  /// Select all books for search
  void selectAllBooks() {
    if (isClosed) return;
    final allBookIds = currentUiState.books.map((b) => b.id).toSet();
    uiState.value = currentUiState.copyWith(selectedSearchBookIds: allBookIds);
  }

  /// Clear book selection (empty = all books)
  void clearBookSelection() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedSearchBookIds: <int>{});
  }

  /// Toggle between selecting all and clearing selection
  void toggleSelectAllBooks() {
    if (currentUiState.allBooksSelected) {
      clearBookSelection();
    } else {
      selectAllBooks();
    }
  }

  /// Set the search type using string value
  /// Valid values: 'normal', 'full', 'partial'
  void setSearchType(String type) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedSearchType: type);
  }

  /// Set the search type using index (0=normal, 1=full, 2=partial)
  void setSearchTypeByIndex(int index) {
    final types = ['normal', 'full', 'partial'];
    if (index >= 0 && index < types.length) {
      setSearchType(types[index]);
    }
  }

  /// Update the search query
  void updateSearchQuery(String query) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Clear search results and query
  void clearSearch() {
    if (isClosed) return;
    _cancelSearch();
    uiState.value = currentUiState.copyWith(
      searchQuery: '',
      searchResults: [],
      totalSearchResultCount: 0,
      isSearchLoading: false,
      searchSuggestions: [],
    );
  }

  /// Cancel any ongoing search operation
  void _cancelSearch() {
    _searchThrottleTimer?.cancel();
    _searchThrottleTimer = null;
    if (_searchCancelToken != null && !_searchCancelToken!.isCancelled) {
      _searchCancelToken!.cancel('Search cancelled');
    }
    _searchCancelToken = null;
  }

  /// Convert string search type to HadithSearchType enum
  HadithSearchType _getSearchTypeEnum(String type) {
    switch (type) {
      case 'full':
        return HadithSearchType.full;
      case 'partial':
        return HadithSearchType.partial;
      case 'number':
        return HadithSearchType.number;
      default:
        return HadithSearchType.normal;
    }
  }

  /// Search hadiths across selected books with throttling and relevance scoring
  ///
  /// This method:
  /// - Sets isSearchLoading = true during search
  /// - Uses SearchHadithsUseCase for each selected book
  /// - If no books selected, searches all downloaded books
  /// - Applies relevance scoring using HadithRelevanceHelper
  /// - Sorts results by relevance score, then density
  /// - Handles throttling (1 second delay between searches)
  Future<void> searchHadiths(String query) async {
    if (isClosed) return;
    if (query.trim().isEmpty) {
      clearSearch();
      return;
    }

    // Handle throttling - wait if we searched recently
    final now = DateTime.now();
    if (_lastSearchTime != null) {
      final elapsed = now.difference(_lastSearchTime!);
      if (elapsed < _searchThrottleDuration) {
        // Schedule search after throttle period
        _searchThrottleTimer?.cancel();
        final delay = _searchThrottleDuration - elapsed;
        _searchThrottleTimer = Timer(delay, () => _executeSearch(query));
        return;
      }
    }

    // Execute search immediately
    await _executeSearch(query);
  }

  /// Internal method to execute the actual search
  Future<void> _executeSearch(String query) async {
    if (isClosed) return;

    // Cancel any previous search
    _cancelSearch();

    // Create new cancel token for this search
    _searchCancelToken = CancelToken();

    final languageCode = getCurrentLanguageCode();
    final selectedIds = currentUiState.selectedSearchBookIds;
    final searchTypeStr = currentUiState.selectedSearchType;
    final searchType = _getSearchTypeEnum(searchTypeStr);

    // If no books selected, search all downloaded books
    final booksToSearch = selectedIds.isEmpty
        ? currentUiState.books
        : currentUiState.books
              .where((b) => selectedIds.contains(b.id))
              .toList();

    // Only search downloaded books
    final downloadedBooks = booksToSearch
        .where((b) => b.isDownloaded)
        .toList();

    if (downloadedBooks.isEmpty) {
      uiState.value = currentUiState.copyWith(
        searchQuery: query,
        searchResults: [],
        totalSearchResultCount: 0,
        isSearchLoading: false,
      );
      return;
    }

    // Set loading state
    uiState.value = currentUiState.copyWith(
      searchQuery: query,
      isSearchLoading: true,
    );

    _lastSearchTime = DateTime.now();

    try {
      final searchUseCase = locate<SearchHadithsUseCase>();
      final List<HadithSearchResultEntity> allResults = [];
      const int maxResultsPerBook = 200;

      for (final book in downloadedBooks) {
        // Check if search was cancelled
        if (_searchCancelToken?.isCancelled ?? false) {
          return;
        }

        // Search this book
        final hadiths = await searchUseCase(
          bookName: book.bookName,
          query: query,
          languageCode: languageCode,
        );

        // Apply relevance scoring and create result entities
        for (final hadith in hadiths.take(maxResultsPerBook)) {
          // Calculate relevance score
          final relevanceScore = HadithRelevanceHelper.calculateRelevance(
            hadith,
            query,
            searchType,
          );

          // Calculate density based on content
          final textForDensity = hadith.content ?? hadith.arabicText ?? '';
          final density = HadithRelevanceHelper.calculateDensity(
            textForDensity,
            query,
          );

          // Find matched ranges for highlighting
          final matchedRanges = HadithRelevanceHelper.findMatchedRanges(
            textForDensity,
            query,
          );

          allResults.add(
            HadithSearchResultEntity(
              hadith: hadith,
              book: book,
              relevanceScore: relevanceScore,
              density: density,
              matchedRanges: matchedRanges,
            ),
          );
        }

        // Cap total results at 1000
        if (allResults.length >= 1000) break;
      }

      // Check if search was cancelled during processing
      if (_searchCancelToken?.isCancelled ?? false) {
        return;
      }

      // Sort results by relevance score (desc), then density (desc)
      allResults.sort((a, b) {
        return HadithRelevanceHelper.compareResults(
          a.relevanceScore,
          a.density,
          a.book.id,
          a.hadith.hadithId,
          b.relevanceScore,
          b.density,
          b.book.id,
          b.hadith.hadithId,
        );
      });

      uiState.value = currentUiState.copyWith(
        searchResults: allResults.take(1000).toList(),
        totalSearchResultCount: allResults.length,
        isSearchLoading: false,
      );
    } catch (e) {
      // Don't update state if cancelled
      if (_searchCancelToken?.isCancelled ?? false) {
        return;
      }

      uiState.value = currentUiState.copyWith(
        searchResults: [],
        totalSearchResultCount: 0,
        isSearchLoading: false,
      );
    }
  }

  /// Get display text for selected books
  String getSelectedBooksDisplayText(String allBooksLabel) {
    final selectedIds = currentUiState.selectedSearchBookIds;
    if (selectedIds.isEmpty) {
      return allBooksLabel;
    }

    final selectedBooks = currentUiState.books
        .where((b) => selectedIds.contains(b.id))
        .toList();
    if (selectedBooks.length == currentUiState.books.length) {
      return allBooksLabel;
    }

    if (selectedBooks.length == 1) {
      return selectedBooks.first.getTitle(getCurrentLanguageCode());
    }

    return '${selectedBooks.length} books selected';
  }

  @override
  void onClose() {
    // Clean up search resources
    _cancelSearch();

    _homeSearchDebounce?.cancel();
    searchTextController.dispose();
    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    super.onClose();
  }
}
