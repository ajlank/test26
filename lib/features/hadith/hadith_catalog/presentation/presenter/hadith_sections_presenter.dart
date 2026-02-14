import 'dart:ui';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'hadith_sections_ui_state.dart';

/// Presenter for Hadith Sections screen
class HadithSectionsPresenter extends BasePresenter<HadithSectionsUiState>
    with CommonPresenterMixin<HadithSectionsUiState> {
  HadithBookEntity? _book;
  HadithChapterEntity? _chapter;

  @override
  final Obs<HadithSectionsUiState> uiState = Obs(
    HadithSectionsUiState.initial(),
  );

  @override
  HadithSectionsUiState get currentUiState => uiState.value;

  /// Initialize the presenter with a book and chapter
  void initWithBookAndChapter(
    HadithBookEntity book,
    HadithChapterEntity chapter,
  ) {
    _book = book;
    _chapter = chapter;
    uiState.value = currentUiState.copyWith(book: book, chapter: chapter);
    _loadSections();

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
      _loadSections();
    }
  }

  String _getLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  /// Load sections from database
  Future<void> _loadSections() async {
    if (_book == null || _chapter == null) {
      return;
    }

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();

      final sections = await repository.getSectionsByChapterId(
        _book!.bookName,
        _chapter!.chapterId,
        languageCode: languageCode,
      );

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        sections: sections,
        filteredSections: sections,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load sections',
      );
    }
  }

  /// Search/filter sections by title
  void searchSections(String query) {
    final searchQuery = query.toLowerCase().trim();

    if (searchQuery.isEmpty) {
      uiState.value = currentUiState.copyWith(
        searchQuery: '',
        filteredSections: currentUiState.sections,
      );
      return;
    }

    final filtered = currentUiState.sections
        .where((section) => section.title.toLowerCase().contains(searchQuery))
        .toList();

    uiState.value = currentUiState.copyWith(
      searchQuery: searchQuery,
      filteredSections: filtered,
    );
  }

  /// Get the current book
  HadithBookEntity? get book => _book;

  /// Get the current chapter
  HadithChapterEntity? get chapter => _chapter;

  /// Get the book name
  String get bookName => _book?.bookName ?? '';

  /// Pre-load hadiths for the entire chapter before navigation
  /// This prevents ANR by loading data before the page transition
  Future<void> preLoadHadiths({
    required HadithSectionEntity section,
    required VoidCallback onLoaded,
  }) async {
    if (_book == null || _chapter == null) {
      onLoaded();
      return;
    }

    uiState.value = currentUiState.copyWith(isNavigating: true);

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();
      // Pre-load ALL hadiths for the chapter (with sections) - this warms up the database
      // and ensures smooth navigation to HadithListPage which shows all sections
      await repository.getHadithsWithSectionsByChapterId(
        _book!.bookName,
        _chapter!.chapterId,
        languageCode: languageCode,
      );
    } catch (e) {
      // Ignore errors - the HadithListPage will handle them
    } finally {
      uiState.value = currentUiState.copyWith(isNavigating: false);
      onLoaded();
    }
  }

  /// Refresh sections
  @override
  Future<void> refresh() async {
    await _loadSections();
  }
}
