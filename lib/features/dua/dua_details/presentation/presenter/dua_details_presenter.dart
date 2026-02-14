import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_last_read_repository.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_last_read_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'dua_details_ui_state.dart';

/// Presenter for Dua Details screen
/// Handles navigation, bookmark status, and view state management
class DuaDetailsPresenter extends BasePresenter<DuaDetailsUiState>
    with CommonPresenterMixin<DuaDetailsUiState> {
  final DuaLastReadRepository _lastReadRepository;
  final DuaRepository _repository;
  final SettingsPresenter _settingsPresenter;

  DuaDetailsPresenter(
    this._lastReadRepository,
    this._repository,
    this._settingsPresenter,
  );

  @override
  final Obs<DuaDetailsUiState> uiState = Obs(DuaDetailsUiState.initial());

  @override
  DuaDetailsUiState get currentUiState => uiState.value;

  final ScrollController scrollController = ScrollController();
  final PageController pageController = PageController();

  /// Item scroll controller for ScrollablePositionedList (vertical mode)
  final ItemScrollController itemScrollController = ItemScrollController();
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();

  double _scrollAlignment = 0.0;

  /// Update scroll alignment to account for top padding (e.g., AppBar + safe area).
  void updateScrollAlignment({
    required double topPadding,
    required double viewportHeight,
  }) {
    if (viewportHeight <= 0) {
      _scrollAlignment = 0.0;
      return;
    }
    _scrollAlignment = (topPadding / viewportHeight).clamp(0.0, 1.0);
  }

  /// Loaded duas from repository
  List<DuaEntity> _loadedDuas = [];

  /// Getter for loaded duas
  List<DuaEntity> get duas => _loadedDuas.isNotEmpty ? _loadedDuas : [];

  /// Map of subcategory ID to SubcategoryEntity
  final Map<int, SubcategoryEntity> _subcategoriesMap = {};

  /// Order of sections (subcategory IDs)
  final List<int> _sectionOrder = [];

  /// Map of subcategory ID to list of duas
  final Map<int, List<DuaEntity>> _duasBySubcategory = {};

  /// Flat list of all duas (for horizontal mode)
  List<DuaEntity> _flatDuasList = [];

  @override
  void onInit() {
    super.onInit();
    pageController.addListener(_onPageChanged);

    // Listen to dua language changes
    _lastDuaLanguage = _settingsPresenter.currentUiState.selectedDuaLanguage;
    addSubscription(
      _settingsPresenter.uiState.listen((_) => _onSettingsChanged()),
    );
  }

  String _lastDuaLanguage = '';
  void _onSettingsChanged() {
    final currentLanguage =
        _settingsPresenter.currentUiState.selectedDuaLanguage;
    if (_lastDuaLanguage != currentLanguage) {
      _lastDuaLanguage = currentLanguage;

      // Reload based on current state
      final categoryId = currentUiState.categoryId;
      final subcategoryId = currentUiState.subcategoryId;

      if (categoryId != null) {
        loadDuasByCategoryId(
          categoryId: categoryId,
          languageCode: _languageCode,
          initialDuaId: currentUiState.currentVerticalDuaId,
        );
      } else if (subcategoryId != null) {
        loadDuasBySubcategoryId(
          subcategoryId: subcategoryId,
          languageCode: _languageCode,
        );
      }
    }
  }

  /// Get current language code
  String get _languageCode {
    try {
      final language = _settingsPresenter.currentUiState.selectedDuaLanguage;
      return LanguageCodeService.toCode(language);
    } catch (e) {
      return 'bn';
    }
  }

  void _onPageChanged() {
    if (!pageController.hasClients) return;
    final currentPage = pageController.page?.round() ?? 0;
    if (currentPage != currentUiState.currentSlideIndex) {
      uiState.value = uiState.value.copyWith(
        currentSlideIndex: currentPage,
        currentHorizontalIndex: currentPage,
      );
    }
  }

  /// Load duas by subcategory ID from repository
  Future<void> loadDuasBySubcategoryId({
    required int subcategoryId,
    required String languageCode,
  }) async {
    uiState.value = uiState.value.copyWith(
      isLoading: true,
      subcategoryId: subcategoryId,
      categoryId: null,
    );

    try {
      final duas = await _repository.getDuasBySubcategoryId(
        subcategoryId,
        languageCode: languageCode,
      );
      _loadedDuas = duas;
      _flatDuasList = duas;

      uiState.value = uiState.value.copyWith(isLoading: false);
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isLoading: false,
        userMessage: 'Failed to load duas: $e',
      );
    }
  }

  /// Load all duas by category ID from repository (grouped by subcategories)
  Future<void> loadDuasByCategoryId({
    required int categoryId,
    required String languageCode,
    int? initialDuaId,
  }) async {
    uiState.value = uiState.value.copyWith(
      isLoading: true,
      categoryId: categoryId,
      subcategoryId: null,
    );

    try {
      // Load all duas for this category
      final allDuas = await _repository.getDuasByCategoryId(
        categoryId,
        languageCode: languageCode,
      );

      // Load subcategories for this category
      final subcategories = await _repository.getSubcategoriesByCategoryId(
        categoryId,
        languageCode: languageCode,
      );

      // Clear previous data
      _subcategoriesMap.clear();
      _sectionOrder.clear();
      _duasBySubcategory.clear();
      _flatDuasList = [];

      // Group duas by subcategory
      for (final subcategory in subcategories) {
        _subcategoriesMap[subcategory.id] = subcategory;
        _sectionOrder.add(subcategory.id);
        _duasBySubcategory[subcategory.id] = [];
      }

      // Assign duas to their subcategories
      for (final dua in allDuas) {
        if (_duasBySubcategory.containsKey(dua.subcategoryId)) {
          _duasBySubcategory[dua.subcategoryId]!.add(dua);
        }
      }

      // Build flat list
      for (final subcategoryId in _sectionOrder) {
        _flatDuasList.addAll(_duasBySubcategory[subcategoryId] ?? []);
      }

      _loadedDuas = _flatDuasList;

      uiState.value = uiState.value.copyWith(
        isLoading: false,
        initialDuaId: initialDuaId,
      );

      // Scroll to initial dua after a short delay to let the list build
      if (initialDuaId != null) {
        Future.delayed(const Duration(milliseconds: 100), () {
          scrollToSpecificDua(initialDuaId);
        });
      }
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isLoading: false,
        userMessage: 'Failed to load duas: $e',
      );
    }
  }

  /// Initialize with subcategories and duas data
  void initializeWithData({
    required List<SubcategoryEntity> subcategories,
    required Map<int, List<DuaEntity>> duasBySubcategory,
  }) {
    _subcategoriesMap.clear();
    _sectionOrder.clear();
    _duasBySubcategory.clear();
    _flatDuasList = [];

    for (final subcategory in subcategories) {
      _subcategoriesMap[subcategory.id] = subcategory;
      _sectionOrder.add(subcategory.id);
      _duasBySubcategory[subcategory.id] =
          duasBySubcategory[subcategory.id] ?? [];
      _flatDuasList.addAll(_duasBySubcategory[subcategory.id]!);
    }

    _loadedDuas = _flatDuasList;
  }

  /// Build list data for vertical view (alternating sections and duas)
  List<dynamic> buildListData() {
    final List<dynamic> listData = [];

    for (final subcategoryId in _sectionOrder) {
      final subcategory = _subcategoriesMap[subcategoryId];
      if (subcategory == null) continue;

      // Add section header
      listData.add(subcategory);

      // Add duas for this section
      final duas = _duasBySubcategory[subcategoryId] ?? [];
      listData.addAll(duas);
    }

    return listData;
  }

  /// Get flat list of all duas (for horizontal mode)
  List<DuaEntity> getFlatDuasList() {
    if (_flatDuasList.isNotEmpty) {
      return _flatDuasList;
    }
    return _loadedDuas;
  }

  /// Get section name for a given horizontal index
  String getCurrentSectionName(int horizontalIndex) {
    final duaList = getFlatDuasList();
    if (horizontalIndex < 0 || horizontalIndex >= duaList.length) {
      return '';
    }

    final dua = duaList[horizontalIndex];
    final subcategoryId = dua.subcategoryId;
    return _subcategoriesMap[subcategoryId]?.name ?? '';
  }

  /// Find vertical index for a dua ID
  int findVerticalIndexForDuaId(int duaId) {
    final listData = buildListData();
    for (int i = 0; i < listData.length; i++) {
      final item = listData[i];
      if (item is DuaEntity && item.id == duaId) {
        return i;
      }
    }
    return 0;
  }

  /// Scroll to specific dua by ID (for vertical mode)
  /// Ensures section header is visible when navigating to a dua
  void scrollToSpecificDua(int duaId) {
    updateCurrentVerticalDuaId(duaId);

    final duaIndex = findVerticalIndexForDuaId(duaId);
    if (duaIndex <= 0) return;

    // Use ItemScrollController if attached
    if (itemScrollController.isAttached) {
      final listData = buildListData();
      int scrollIndex = duaIndex;
      double alignment = _scrollAlignment;

      // Check if the previous item is a section header (SubcategoryEntity)
      // If so, scroll to the section header instead so it remains visible
      if (duaIndex > 0 && duaIndex < listData.length) {
        final targetItem = listData[duaIndex];
        if (targetItem is DuaEntity) {
          final previousIndex = duaIndex - 1;
          if (previousIndex >= 0 &&
              listData[previousIndex] is SubcategoryEntity) {
            scrollIndex = previousIndex;
            alignment = _scrollAlignment;
          }
        }
      }

      itemScrollController.scrollTo(
        index: scrollIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        alignment: alignment,
      );
    }
  }

  /// Update current vertical dua ID
  void updateCurrentVerticalDuaId(int duaId) {
    uiState.value = uiState.value.copyWith(currentVerticalDuaId: duaId);
  }

  /// Update horizontal index (for slide view)
  void updateHorizontalIndex(int index) {
    uiState.value = uiState.value.copyWith(currentHorizontalIndex: index);
  }

  /// Toggle settings drawer visibility
  void toggleSettings() {
    uiState.value = uiState.value.copyWith(
      isSettingsOpen: !uiState.value.isSettingsOpen,
    );
  }

  /// Reset settings drawer to closed state
  void resetSettingsDrawer() {
    if (uiState.value.isSettingsOpen) {
      uiState.value = uiState.value.copyWith(isSettingsOpen: false);
    }
  }

  /// Show or hide the slider overlay
  void setSliderOverlayVisibility(bool show) {
    if (currentUiState.showSliderOverlay == show) return;

    uiState.value = uiState.value.copyWith(
      showSliderOverlay: show,
      showHorizontalSliderOverlay: show,
      currentlyViewedSliderDua: show
          ? currentUiState.currentlyViewedSliderDua
          : null,
    );
  }

  /// Update the currently viewed slider dua based on page position
  void updateCurrentlyViewedSliderDua(double? pagePosition) {
    if (pagePosition == null) return;
    if (!currentUiState.showSliderOverlay) return;

    final duaList = getFlatDuasList();
    if (duaList.isEmpty) return;

    final int targetIndex = pagePosition.round().clamp(0, duaList.length - 1);
    final selectedDua = duaList[targetIndex];

    if (currentUiState.currentlyViewedSliderDua?.id == selectedDua.id) {
      return;
    }

    uiState.value = uiState.value.copyWith(
      currentlyViewedSliderDua: selectedDua,
    );
  }

  /// Get current dua in horizontal mode
  DuaEntity? getCurrentDuaInHorizontalMode() {
    final duaList = getFlatDuasList();
    if (duaList.isEmpty) return null;

    final index = currentUiState.currentHorizontalIndex.clamp(
      0,
      duaList.length - 1,
    );
    return duaList[index];
  }

  DuaEntity? getCurrentDua() {
    if (_loadedDuas.isEmpty) return null;

    final index = currentUiState.currentSlideIndex.clamp(
      0,
      _loadedDuas.length - 1,
    );
    return _loadedDuas[index];
  }

  /// Check if a dua is bookmarked
  bool isDuaBookmarked(int duaId) {
    return currentUiState.isDuaBookmarked(duaId);
  }

  /// Get bookmark folder count for a dua
  int getBookmarkFolderCount(int duaId) {
    return currentUiState.getBookmarkFolderCount(duaId);
  }

  /// Update bookmark status for duas
  void updateBookmarkStatus(Map<int, List<int>> bookmarkStatus) {
    uiState.value = uiState.value.copyWith(duaBookmarkStatus: bookmarkStatus);
  }

  /// Refresh bookmark status (to be called after bookmark changes)
  void refreshBookmarkStatus() {
    // Trigger UI refresh by copying the current state
    uiState.value = uiState.value.copyWith(
      duaBookmarkStatus: Map<int, List<int>>.from(
        currentUiState.duaBookmarkStatus,
      ),
    );
  }

  /// Save last read dua position
  Future<void> saveLastRead({
    required DuaEntity dua,
    required String categoryName,
    required String subcategoryName,
  }) async {
    final lastRead = DuaLastReadEntity(
      duaId: dua.id,
      categoryId: dua.categoryId,
      subcategoryId: dua.subcategoryId,
      categoryName: categoryName,
      subcategoryName: subcategoryName,
      duaTitle: dua.name,
    );
    await _lastReadRepository.saveLastRead(lastRead);
  }

  @override
  void onClose() {
    scrollController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
