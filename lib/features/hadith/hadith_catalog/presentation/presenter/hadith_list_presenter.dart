import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/save_last_read_use_case.dart';
import 'package:one_ummah/features/hadith/shared/constants/hadith_constants.dart';
import 'package:one_ummah/features/hadith/shared/mixins/hadith_scroll_mixin.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'hadith_list_ui_state.dart';

/// Presenter for Hadith List screen
/// Displays hadiths from a chapter or section
class HadithListPresenter extends BasePresenter<HadithListUiState>
    with CommonPresenterMixin<HadithListUiState>, HadithScrollMixin {
  HadithBookEntity? _book;
  HadithChapterEntity? _chapter;
  HadithSectionEntity? _section;
  int? _scrollToSectionId;
  int? _scrollToHadithId;

  @override
  final Obs<HadithListUiState> uiState = Obs(HadithListUiState.initial());

  @override
  HadithListUiState get currentUiState => uiState.value;

  // ItemScrollController for positioned list scrolling (vertical view)
  final ItemScrollController hadithScrollController = ItemScrollController();
  final ItemPositionsListener hadithItemPositionsListener =
      ItemPositionsListener.create();

  // PageController for slide/swipe view
  @override
  final PageController pageController = PageController();

  // HadithScrollMixin implementation
  @override
  ItemScrollController get itemScrollController => hadithScrollController;

  @override
  bool get isVerticalViewMode =>
      locate<SettingsPresenter>().currentUiState.isVerticalViewMode;

  /// Initialize with book, chapter, and optional section
  /// If [scrollToSectionId] is provided, loads all sections and scrolls to the specified one
  /// If [scrollToHadithId] is provided, scrolls to the exact hadith (more precise than section)
  void initWithParams({
    required HadithBookEntity book,
    required HadithChapterEntity chapter,
    HadithSectionEntity? section,
    int? scrollToSectionId,
    int? scrollToHadithId,
  }) {
    _book = book;
    _chapter = chapter;
    _section = section;
    _scrollToSectionId = scrollToSectionId;
    _scrollToHadithId = scrollToHadithId;
    uiState.value = currentUiState.copyWith(
      book: book,
      chapter: chapter,
      section: section,
    );
    _setupScrollListener();
    _loadHadiths();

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
      _loadHadiths();
    }
  }

  String _getLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  /// Setup listener for vertical scroll mode to track last read
  void _setupScrollListener() {
    hadithItemPositionsListener.itemPositions.addListener(
      _onScrollPositionChanged,
    );
  }

  /// Called when scroll position changes in vertical mode
  void _onScrollPositionChanged() {
    final positions = hadithItemPositionsListener.itemPositions.value;
    if (positions.isEmpty) return;

    // Find the first fully or mostly visible item (excluding header at index 0)
    final visibleItems = positions
        .where((pos) => pos.index > 0 && pos.itemLeadingEdge < 0.5)
        .toList();

    if (visibleItems.isEmpty) return;

    // Get the topmost visible content item
    visibleItems.sort((a, b) => a.index.compareTo(b.index));
    final topIndex = visibleItems.first.index - 1; // -1 to account for header

    // Only save if index changed
    if (topIndex >= 0 && topIndex != currentUiState.currentIndex) {
      uiState.value = currentUiState.copyWith(currentIndex: topIndex);
      _saveLastRead(topIndex);
    }
  }

  /// Load hadiths from database
  /// Always loads ALL hadiths for the chapter with their section data
  Future<void> _loadHadiths() async {
    if (_book == null || _chapter == null) {
      return;
    }

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();

      final rawHadithSectionPairs = await repository
          .getHadithsWithSectionsByChapterId(
            _book!.bookName,
            _chapter!.chapterId,
            languageCode: languageCode,
          );

      // Get English book name for language-independent icon letter
      // Prefer abvrCode (short code like "B" for Bukhari), fallback to titleEn
      final bookNameEn = _book!.abvrCode.isNotEmpty
          ? _book!.abvrCode
          : _book!.titleEn;
      // Get localized book name for display
      final localizedBookName = _book!.getTitle(languageCode);
      // Get color code for hexagon color
      final colorCode = _book!.colorCode;

      // Get internal book name for database lookups (e.g., "bukhari")
      final internalBookName = _book!.bookName;

      // Post-process hadiths to add bookNameEn, colorCode, and localized bookName
      final hadithSectionPairs = rawHadithSectionPairs.map((pair) {
        final (section, hadith) = pair;
        final updatedHadith = HadithDetailEntity(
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
          bookName: localizedBookName,
          bookNameEn: bookNameEn,
          internalBookName: internalBookName,
          colorCode: colorCode,
          chapterName: hadith.chapterName,
          sectionName: hadith.sectionName,
        );
        return (section, updatedHadith);
      }).toList();

      final hadiths = hadithSectionPairs.map((pair) => pair.$2).toList();

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        hadiths: hadiths,
        hadithSectionPairs: hadithSectionPairs,
      );

      // Scroll to the specified hadith or section after loading (if provided)
      // Prefer hadithId over sectionId for more precise scrolling
      if (_scrollToHadithId != null) {
        _scrollToHadith(_scrollToHadithId!, hadithSectionPairs);
      } else if (_scrollToSectionId != null) {
        _scrollToSection(_scrollToSectionId!, hadithSectionPairs);
      }

      // Save as last read
      _saveLastRead(0);
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load hadiths',
      );
    }
  }

  /// Scroll to the exact hadith by hadith ID with smooth animation
  void _scrollToHadith(
    int hadithId,
    List<(HadithSectionEntity, HadithDetailEntity)> hadithSectionPairs,
  ) {
    // Find the exact index of the hadith by hadithId
    final index = hadithSectionPairs.indexWhere(
      (pair) => pair.$2.hadithId == hadithId,
    );

    if (index >= 0) {
      uiState.value = currentUiState.copyWith(currentIndex: index);
      // Use the mixin's scroll method with the list-specific alignment
      scrollToIndex(
        index,
        alignment: HadithScrollConstants.listScrollAlignment,
      );
    }
  }

  /// Scroll to the first hadith of the specified section with smooth animation
  void _scrollToSection(
    int sectionId,
    List<(HadithSectionEntity, HadithDetailEntity)> hadithSectionPairs,
  ) {
    // Find the index of the first hadith in the target section
    final index = hadithSectionPairs.indexWhere(
      (pair) => pair.$1.sectionId == sectionId,
    );

    if (index >= 0) {
      uiState.value = currentUiState.copyWith(currentIndex: index);
      // Use the mixin's scroll method with the list-specific alignment
      scrollToIndex(
        index,
        alignment: HadithScrollConstants.listScrollAlignment,
      );
    }
  }

  /// Get current hadith based on index
  HadithDetailEntity? getCurrentHadith() {
    final hadiths = currentUiState.hadiths;
    if (hadiths.isEmpty) return null;

    final index = currentUiState.currentIndex.clamp(0, hadiths.length - 1);
    return hadiths[index];
  }

  /// Update current index when page changes
  void onPageChanged(int index) {
    uiState.value = currentUiState.copyWith(
      currentIndex: index,
      currentSlideIndex: index,
    );
    _saveLastRead(index);
  }

  /// Show or hide the slider overlay
  void setSliderOverlayVisibility(bool show) {
    if (currentUiState.showSliderOverlay == show) return;

    uiState.value = currentUiState.copyWith(
      showSliderOverlay: show,
      currentlyViewedSliderHadith: show
          ? currentUiState.currentlyViewedSliderHadith
          : null,
    );
  }

  /// Update the currently viewed slider hadith based on page position
  void updateCurrentlyViewedSliderHadith(double? pagePosition) {
    if (pagePosition == null) return;
    if (!currentUiState.showSliderOverlay) return;

    final hadiths = currentUiState.hadiths;
    if (hadiths.isEmpty) return;

    final int targetIndex = pagePosition.round().clamp(0, hadiths.length - 1);
    final selectedHadith = hadiths[targetIndex];

    if (currentUiState.currentlyViewedSliderHadith?.hadithId ==
        selectedHadith.hadithId) {
      return;
    }

    uiState.value = currentUiState.copyWith(
      currentlyViewedSliderHadith: selectedHadith,
    );
  }

  /// Save the current hadith as last read
  Future<void> _saveLastRead(int index) async {
    if (_book == null || _chapter == null) return;

    final hadiths = currentUiState.hadiths;
    if (hadiths.isEmpty || index < 0 || index >= hadiths.length) return;

    final hadith = hadiths[index];
    int? sectionId;

    // Get section ID if available
    final pairs = currentUiState.hadithSectionPairs;
    if (pairs.isNotEmpty && index < pairs.length) {
      sectionId = pairs[index].$1.sectionId;
    }

    final lastRead = HadithLastReadEntity(
      bookId: _book!.id,
      bookName: _book!.getTitle('en'),
      chapterId: _chapter!.chapterId,
      chapterTitle: _chapter!.title,
      hadithNumber: hadith.hadithId,
      sectionId: sectionId,
    );

    try {
      final saveLastRead = locate<SaveLastReadUseCase>();
      await saveLastRead(lastRead);
    } catch (_) {}
  }

  /// Toggle settings panel
  void toggleSettings() {
    uiState.value = currentUiState.copyWith(
      isSettingsOpen: !currentUiState.isSettingsOpen,
    );
  }

  /// Get the page title
  String get title {
    return _chapter?.title ?? '';
  }

  /// Get the book
  HadithBookEntity? get book => _book;

  /// Get the chapter
  HadithChapterEntity? get chapter => _chapter;

  /// Get the section
  HadithSectionEntity? get section => _section;

  @override
  Future<void> refresh() async {
    await _loadHadiths();
  }

  @override
  void onClose() {
    hadithItemPositionsListener.itemPositions.removeListener(
      _onScrollPositionChanged,
    );
    pageController.dispose();
    super.onClose();
  }
}
