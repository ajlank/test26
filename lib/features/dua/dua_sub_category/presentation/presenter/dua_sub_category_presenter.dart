import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'dua_sub_category_ui_state.dart';

/// Presenter for Dua Sub Category feature
/// Fetches data from DuaRepository
class DuaSubCategoryPresenter extends BasePresenter<DuaSubCategoryUiState>
    with CommonPresenterMixin<DuaSubCategoryUiState> {
  final DuaRepository _repository;
  final SettingsPresenter _settingsPresenter;

  DuaSubCategoryPresenter(this._repository, this._settingsPresenter);

  @override
  final Obs<DuaSubCategoryUiState> uiState = Obs(
    DuaSubCategoryUiState.initial(),
  );

  @override
  DuaSubCategoryUiState get currentUiState => uiState.value;

  /// Search controller
  final TextEditingController searchController = TextEditingController();

  /// Current category being displayed
  CategoryEntity _currentCategory = const CategoryEntity(id: 0, name: '');
  CategoryEntity get currentCategory => _currentCategory;

  /// Subcategories list
  List<SubcategoryEntity> _subCategories = [];

  /// Cached duas for subcategories
  final Map<int, List<DuaEntity>> _subCategoryDuas = {};

  /// Get current language code
  String get _languageCode {
    try {
      final language = _settingsPresenter.currentUiState.selectedDuaLanguage;
      return LanguageCodeService.toCode(language);
    } catch (e) {
      return 'bn';
    }
  }

  @override
  void onInit() {
    super.onInit();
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
      _loadSubcategories();
    }
  }

  /// Initialize the presenter with a category
  void initWithCategory(CategoryEntity category) {
    _currentCategory = category;
    _loadSubcategories();
  }

  /// Load subcategories from repository
  Future<void> _loadSubcategories() async {
    if (isClosed) return;

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final subcategories = await _repository.getSubcategoriesWithCounts(
        _currentCategory.id,
        languageCode: _languageCode,
      );

      if (isClosed) return;

      _subCategories = subcategories;
      uiState.value = currentUiState.copyWith(isLoading: false);
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load subcategories',
      );
    }
  }

  /// Load duas for a specific subcategory
  Future<void> _loadDuasForSubCategory(int subCategoryId) async {
    if (isClosed) return;
    if (_subCategoryDuas.containsKey(subCategoryId)) return;

    final loadingIds = Set<int>.from(currentUiState.loadingSubCategoryIds);
    loadingIds.add(subCategoryId);
    uiState.value = currentUiState.copyWith(loadingSubCategoryIds: loadingIds);

    try {
      final duas = await _repository.getDuasBySubcategoryId(
        subCategoryId,
        languageCode: _languageCode,
      );

      if (isClosed) return;

      _subCategoryDuas[subCategoryId] = duas;

      final updatedLoadingIds = Set<int>.from(
        currentUiState.loadingSubCategoryIds,
      );
      updatedLoadingIds.remove(subCategoryId);
      uiState.value = currentUiState.copyWith(
        loadingSubCategoryIds: updatedLoadingIds,
      );
    } catch (e) {
      if (isClosed) return;
      final updatedLoadingIds = Set<int>.from(
        currentUiState.loadingSubCategoryIds,
      );
      updatedLoadingIds.remove(subCategoryId);
      uiState.value = currentUiState.copyWith(
        loadingSubCategoryIds: updatedLoadingIds,
      );
    }
  }

  /// Get duas for a specific subcategory
  List<DuaEntity>? getDuasForSubCategory(int subCategoryId) {
    return _subCategoryDuas[subCategoryId];
  }

  /// Computed: Filtered subcategories based on search query
  List<SubcategoryEntity> get filteredSubCategories {
    final String searchQuery = currentUiState.searchQuery;
    if (searchQuery.isEmpty) return _subCategories;
    return _subCategories.where((subCategory) {
      return subCategory.name.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  /// Computed: Check if search has no results
  bool get isSearchResultEmpty {
    return currentUiState.searchQuery.isNotEmpty &&
        filteredSubCategories.isEmpty;
  }

  /// Computed: Check if there are subcategories to display
  bool get hasSubCategories {
    return filteredSubCategories.isNotEmpty;
  }

  /// Check if a subcategory is expanded
  bool isSubCategoryExpanded(int subCategoryId) {
    return currentUiState.expandedSubCategoryIds.contains(subCategoryId);
  }

  /// Check if duas are loading for a subcategory
  bool isDuasLoading(int subCategoryId) {
    return currentUiState.loadingSubCategoryIds.contains(subCategoryId);
  }

  /// Toggle subcategory expansion and load duas if needed
  /// Only one subcategory can be expanded at a time (matches dua-flutter-v4 behavior)
  void toggleSubCategoryExpansion(int subCategoryId) {
    final expandedIds = Set<int>.from(currentUiState.expandedSubCategoryIds);
    if (expandedIds.contains(subCategoryId)) {
      expandedIds.remove(subCategoryId);
      uiState.value = currentUiState.copyWith(
        expandedSubCategoryIds: expandedIds,
      );
      return;
    }

    // Clear all existing expansions and add the new one (single expansion only)
    expandedIds
      ..clear()
      ..add(subCategoryId);
    uiState.value = currentUiState.copyWith(
      expandedSubCategoryIds: expandedIds,
    );

    // Load duas when expanding if not already loaded
    if (!_subCategoryDuas.containsKey(subCategoryId)) {
      _loadDuasForSubCategory(subCategoryId);
    }
  }

  /// Collapse all subcategories
  void collapseAllSubcategories() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(expandedSubCategoryIds: <int>{});
  }

  /// Reset expansion state (called when leaving the page)
  void resetExpansionState() {
    collapseAllSubcategories();
  }

  /// Search subcategories
  void searchSubCategories(String query) {
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Clear search
  void clearSearch() {
    searchController.clear();
    uiState.value = currentUiState.copyWith(searchQuery: '');
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
