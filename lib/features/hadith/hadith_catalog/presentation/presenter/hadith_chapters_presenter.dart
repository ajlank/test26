import 'package:flutter/foundation.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'hadith_chapters_ui_state.dart';

/// Presenter for Hadith Chapters screen
class HadithChaptersPresenter extends BasePresenter<HadithChaptersUiState>
    with CommonPresenterMixin<HadithChaptersUiState> {
  HadithBookEntity? _book;

  @override
  final Obs<HadithChaptersUiState> uiState = Obs(
    HadithChaptersUiState.initial(),
  );

  @override
  HadithChaptersUiState get currentUiState => uiState.value;

  /// Initialize the presenter with a book
  void initWithBook(HadithBookEntity book) {
    _book = book;
    uiState.value = currentUiState.copyWith(book: book);
    _loadChapters();

    // Listen to hadith language changes
    final settingsPresenter = locate<SettingsPresenter>();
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
      _loadChapters();
    }
  }

  String _getLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  /// Load chapters from database
  Future<void> _loadChapters() async {
    if (_book == null) return;

    uiState.value = currentUiState.copyWith(
      isLoading: true,
      requiresDownload: false,
    );

    try {
      final languageCode = _getLanguageCode();

      // Check if book is downloaded for current language before loading
      final downloadService = locate<HadithDownloadService>();
      final isDownloaded = await downloadService.isBookDownloaded(
        _book!.bookName,
        languageCode,
      );

      if (!isDownloaded) {
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          requiresDownload: true,
        );
        return;
      }

      final repository = locate<HadithRepository>();
      final chapters = await repository.getChaptersByBookName(
        _book!.bookName,
        languageCode: languageCode,
      );

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        chapters: chapters,
        filteredChapters: chapters,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load chapters',
      );
    }
  }

  /// Search/filter chapters by title
  void searchChapters(String query) {
    final searchQuery = query.toLowerCase().trim();

    if (searchQuery.isEmpty) {
      uiState.value = currentUiState.copyWith(
        searchQuery: '',
        filteredChapters: currentUiState.chapters,
      );
      return;
    }

    final filtered = currentUiState.chapters
        .where((chapter) => chapter.title.toLowerCase().contains(searchQuery))
        .toList();

    uiState.value = currentUiState.copyWith(
      searchQuery: searchQuery,
      filteredChapters: filtered,
    );
  }

  /// Check if a chapter has sections
  Future<bool> chapterHasSections(int chapterId) async {
    if (_book == null) return false;

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();
      return await repository.chapterHasSections(
        _book!.bookName,
        chapterId,
        languageCode: languageCode,
      );
    } catch (e) {
      return false;
    }
  }

  /// Get the current book
  HadithBookEntity? get book => _book;

  /// Get the book name
  String get bookName => _book?.bookName ?? '';

  /// Reload chapters after download completes
  void reloadChapters() {
    _loadChapters();
  }

  /// Pre-load hadiths for a chapter before navigation
  /// This prevents ANR by loading data before the page transition
  Future<void> preLoadHadiths({
    required HadithChapterEntity chapter,
    required VoidCallback onLoaded,
  }) async {
    if (_book == null) {
      onLoaded();
      return;
    }

    uiState.value = currentUiState.copyWith(isNavigating: true);

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();
      // Pre-load hadiths for the chapter - this warms up the database connection
      await repository.getHadithsByChapterId(
        _book!.bookName,
        chapter.chapterId,
        languageCode: languageCode,
      );
    } catch (e) {
      // Ignore errors - the HadithListPage will handle them
    } finally {
      uiState.value = currentUiState.copyWith(isNavigating: false);
      onLoaded();
    }
  }
}
