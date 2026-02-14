import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/utility.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'ruqyah_sub_category_ui_state.dart';

/// Presenter for Ruqyah Sub Category feature
/// Matches dua-flutter-v4 RuqyahPresenter implementation
class RuqyahSubCategoryPresenter extends BasePresenter<RuqyahSubCategoryUiState>
    with CommonPresenterMixin<RuqyahSubCategoryUiState> {
  final DuaRepository _repository;
  final SettingsPresenter _settingsPresenter;

  RuqyahSubCategoryPresenter(this._repository, this._settingsPresenter);

  @override
  final Obs<RuqyahSubCategoryUiState> uiState = Obs(
    RuqyahSubCategoryUiState.initial(),
  );

  @override
  RuqyahSubCategoryUiState get currentUiState => uiState.value;

  /// Search controller
  final TextEditingController searchController = TextEditingController();

  /// Current category being displayed
  RuqyahCategoryEntity _currentCategory = const RuqyahCategoryEntity(
    id: 0,
    type: '',
    name: '',
  );
  RuqyahCategoryEntity get currentCategory => _currentCategory;

  /// Subcategories list (internal cache)
  List<RuqyahSubcategoryEntity> _subCategories = [];

  /// Cached ruqyah instants for subcategories
  final Map<int, List<RuqyahInstantEntity>> _subCategoryInstants = {};

  /// Cached details for subcategories (topics)
  final Map<int, List<DuaEntity>> _subcategoryDetails = {};

  /// Last failed operation for retry
  _LastFailedOperation? _lastFailedOperation;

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
    _setupDatabaseListener();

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
      _subCategoryInstants.clear();
      _subcategoryDetails.clear();
      loadSubcategories();
    }
  }

  void _setupDatabaseListener() {
    try {
      locate<DuaDatabaseService>().registerOnDatabaseChanged(
        _onDatabaseChanged,
      );
    } catch (_) {}
  }

  Future<void> _onDatabaseChanged() async {
    if (isClosed || _currentCategory.id == 0) return;
    _subCategoryInstants.clear();
    _subcategoryDetails.clear();
    await loadSubcategories(categoryId: _currentCategory.id);
  }

  /// Initialize the presenter with a category
  void initWithCategory(RuqyahCategoryEntity category) {
    _currentCategory = category;
    _loadSubcategories();
  }

  /// Load subcategories from repository (matches loadSubcategories in dua-flutter-v4)
  Future<void> loadSubcategories({int? categoryId}) async {
    final catId = categoryId ?? _currentCategory.id;
    if (isClosed) return;

    uiState.value = currentUiState.copyWith(
      isLoading: true,
      selectedCategoryId: catId,
      clearError: true,
    );

    await catchFutureOrVoid(
      () async {
        final subcategories = await _repository
            .getRuqyahSubcategoriesWithCounts(
              catId,
              languageCode: _languageCode,
            );

        if (isClosed) return;

        _subCategories = subcategories;
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          subcategories: subcategories,
          filteredSubcategories: subcategories,
          expandedTopics: <int>{},
          expandedSubCategoryIds: <int>{},
          subcategoryDuas: <int, List<DuaEntity>>{},
          loadingTopics: <int>{},
          loadingSubCategoryIds: <int>{},
        );
      },
      onError: (error, stackTrace) {
        if (isClosed) return;
        _lastFailedOperation = _LastFailedOperation(
          type: _OperationType.loadSubcategories,
          categoryId: catId,
        );
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          errorState: RuqyahErrorState(
            errorContext: RuqyahErrorContext.loadingSubcategories,
            localizedMessage: 'Failed to load subcategories',
            helpMessage: 'Please check your connection and try again',
            canRetry: true,
          ),
        );
      },
    );
  }

  /// Internal load subcategories
  Future<void> _loadSubcategories() async {
    await loadSubcategories(categoryId: _currentCategory.id);
  }

  /// Load subcategory details (topics) - matches loadSubcategoryDetails in dua-flutter-v4
  Future<void> loadSubcategoryDetails({
    required int categoryId,
    required int subcategoryId,
  }) async {
    if (isClosed) return;
    if (_subcategoryDetails.containsKey(subcategoryId)) return;

    final loadingTopics = Set<int>.from(currentUiState.loadingTopics);
    loadingTopics.add(subcategoryId);
    uiState.value = currentUiState.copyWith(loadingTopics: loadingTopics);

    await catchFutureOrVoid(
      () async {
        final instants = await _repository.getRuqyahInstantsBySubcategoryId(
          subcategoryId,
          languageCode: _languageCode,
        );

        if (isClosed) return;

        final details = instants
            .map(
              (instant) => DuaEntity(
                id: instant.id,
                name: instant.name,
                topNote: instant.topicName,
                arabicText: instant.arabicText,
                transliteration: instant.transliteration,
                translation: instant.translation,
                reference: instant.reference,
                categoryId: instant.categoryId ?? 0,
                subcategoryId: instant.subcategoryId ?? 0,
              ),
            )
            .toList();

        _subcategoryDetails[subcategoryId] = details;
        _subCategoryInstants[subcategoryId] = instants;

        final updatedLoadingTopics = Set<int>.from(
          currentUiState.loadingTopics,
        );
        updatedLoadingTopics.remove(subcategoryId);

        final allDetails = List<DuaEntity>.from(
          currentUiState.allRuqyahDetails,
        );
        for (final detail in details) {
          if (!allDetails.any((d) => d.id == detail.id)) {
            allDetails.add(detail);
          }
        }

        uiState.value = currentUiState.copyWith(
          loadingTopics: updatedLoadingTopics,
          allRuqyahDetails: allDetails,
        );
      },
      onError: (error, stackTrace) {
        if (isClosed) return;
        final updatedLoadingTopics = Set<int>.from(
          currentUiState.loadingTopics,
        );
        updatedLoadingTopics.remove(subcategoryId);
        _lastFailedOperation = _LastFailedOperation(
          type: _OperationType.loadDetails,
          categoryId: categoryId,
          subcategoryId: subcategoryId,
        );
        uiState.value = currentUiState.copyWith(
          loadingTopics: updatedLoadingTopics,
          errorState: RuqyahErrorState(
            errorContext: RuqyahErrorContext.loadingDetails,
            localizedMessage: 'Failed to load details',
            canRetry: true,
          ),
        );
      },
    );
  }

  /// Load ruqyah topics for a specific subcategory
  /// Groups by topic_id to show unique topics (matching dua-flutter-v4 behavior)
  Future<void> _loadInstantsForSubCategory(int subCategoryId) async {
    if (isClosed) return;
    if (_subCategoryInstants.containsKey(subCategoryId) ||
        _subcategoryDetails.containsKey(subCategoryId)) {
      return;
    }

    final loadingIds = Set<int>.from(currentUiState.loadingSubCategoryIds);
    loadingIds.add(subCategoryId);
    uiState.value = currentUiState.copyWith(loadingSubCategoryIds: loadingIds);

    await catchFutureOrVoid(
      () async {
        final results = await Future.wait([
          _repository.getRuqyahDetailsBySubcategoryId(
            subCategoryId,
            languageCode: _languageCode,
          ),
          _repository.getRuqyahInstantsBySubcategoryId(
            subCategoryId,
            languageCode: _languageCode,
          ),
        ]);

        if (isClosed) return;

        final details = results[0] as List<RuqyahDetailEntity>;
        final instants = results[1] as List<RuqyahInstantEntity>;

        _subCategoryInstants[subCategoryId] = instants;

        final Map<int, DuaEntity> topicsMap = {};

        for (final detail in details) {
          final topicId = detail.topicId;
          final topicName = detail.topicName;
          if (topicId != null &&
              topicId > 0 &&
              topicName != null &&
              topicName.isNotEmpty) {
            topicsMap.putIfAbsent(
              topicId,
              () => DuaEntity(
                id: topicId,
                name: topicName,
                topNote: topicName,
                arabicText: null,
                transliteration: null,
                translation: detail.text,
                reference: null,
                categoryId: detail.categoryId ?? 0,
                subcategoryId: detail.subcategoryId ?? 0,
              ),
            );
          }
        }

        for (final instant in instants) {
          final topicId = instant.topicId;
          final topicName = instant.topicName;
          if (topicId != null &&
              topicId > 0 &&
              topicName != null &&
              topicName.isNotEmpty) {
            topicsMap.putIfAbsent(
              topicId,
              () => DuaEntity(
                id: topicId,
                name: topicName,
                topNote: topicName,
                arabicText: instant.arabicText,
                transliteration: instant.transliteration,
                translation: instant.translation,
                reference: instant.reference,
                categoryId: instant.categoryId ?? 0,
                subcategoryId: instant.subcategoryId ?? 0,
              ),
            );
          }
        }

        final uniqueTopics = topicsMap.values.toList()
          ..sort((a, b) => a.id.compareTo(b.id));

        _subcategoryDetails[subCategoryId] = uniqueTopics;

        final updatedLoadingIds = Set<int>.from(
          currentUiState.loadingSubCategoryIds,
        );
        updatedLoadingIds.remove(subCategoryId);

        final newDuasMap = Map<int, List<DuaEntity>>.from(
          currentUiState.subcategoryDuas,
        )..[subCategoryId] = uniqueTopics;

        uiState.value = currentUiState.copyWith(
          loadingSubCategoryIds: updatedLoadingIds,
          subcategoryDuas: newDuasMap,
        );
      },
      onError: (error, stackTrace) {
        if (isClosed) return;
        final updatedLoadingIds = Set<int>.from(
          currentUiState.loadingSubCategoryIds,
        );
        updatedLoadingIds.remove(subCategoryId);
        _lastFailedOperation = _LastFailedOperation(
          type: _OperationType.loadInstants,
          subcategoryId: subCategoryId,
        );
        uiState.value = currentUiState.copyWith(
          loadingSubCategoryIds: updatedLoadingIds,
        );
      },
    );
  }

  /// Get ruqyah data (details/topics or instants) for a specific subcategory
  /// Returns as DuaEntity list for compatibility with the shared UI widget
  List<DuaEntity>? getDuasForSubCategory(int subCategoryId) {
    // First check the pre-converted cached details
    final cachedDuas = _subcategoryDetails[subCategoryId];
    if (cachedDuas != null && cachedDuas.isNotEmpty) {
      return cachedDuas;
    }

    // Fallback: convert from instants if details not available
    final instants = _subCategoryInstants[subCategoryId];
    if (instants == null || instants.isEmpty) return null;

    // Convert RuqyahInstantEntity to DuaEntity for UI compatibility
    return instants
        .map(
          (instant) => DuaEntity(
            id: instant.id,
            name: instant.name,
            topNote: instant.topicName,
            arabicText: instant.arabicText,
            transliteration: instant.transliteration,
            translation: instant.translation,
            reference: instant.reference,
            categoryId: instant.categoryId ?? 0,
            subcategoryId: instant.subcategoryId ?? 0,
          ),
        )
        .toList();
  }

  /// Computed: Filtered subcategories based on search query
  List<RuqyahSubcategoryEntity> get filteredSubCategories {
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

  /// Check if a subcategory is expanded (matches expandedTopics in dua-flutter-v4)
  bool isSubCategoryExpanded(int subCategoryId) {
    return currentUiState.expandedTopics.contains(subCategoryId) ||
        currentUiState.expandedSubCategoryIds.contains(subCategoryId);
  }

  /// Check if instants are loading for a subcategory
  bool isDuasLoading(int subCategoryId) {
    return currentUiState.loadingTopics.contains(subCategoryId) ||
        currentUiState.loadingSubCategoryIds.contains(subCategoryId);
  }

  /// Toggle subcategory expansion (matches toggleSubcategoryExpansion in dua-flutter-v4)
  Future<void> toggleSubcategoryExpansion(int subcategoryId) async {
    final expandedTopics = Set<int>.from(currentUiState.expandedTopics);
    final expandedIds = Set<int>.from(currentUiState.expandedSubCategoryIds);

    if (expandedTopics.contains(subcategoryId) ||
        expandedIds.contains(subcategoryId)) {
      expandedTopics.remove(subcategoryId);
      expandedIds.remove(subcategoryId);
      uiState.value = currentUiState.copyWith(
        expandedTopics: expandedTopics,
        expandedSubCategoryIds: expandedIds,
      );
      return;
    }

    // Clear all existing expansions and add the new one (single expansion only)
    expandedTopics
      ..clear()
      ..add(subcategoryId);
    expandedIds
      ..clear()
      ..add(subcategoryId);
    uiState.value = currentUiState.copyWith(
      expandedTopics: expandedTopics,
      expandedSubCategoryIds: expandedIds,
    );

    // Load instants when expanding if not already loaded
    if (!_subCategoryInstants.containsKey(subcategoryId)) {
      await _loadInstantsForSubCategory(subcategoryId);
    }
  }

  /// Legacy: Toggle subcategory expansion
  void toggleSubCategoryExpansion(int subCategoryId) {
    toggleSubcategoryExpansion(subCategoryId);
  }

  /// Collapse all subcategories
  void collapseAllSubcategories() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      expandedTopics: <int>{},
      expandedSubCategoryIds: <int>{},
    );
  }

  /// Reset expansion state (called when leaving the page)
  void resetExpansionState() {
    collapseAllSubcategories();
  }

  /// Search subcategories (matches searchSubcategories in dua-flutter-v4)
  void searchSubcategories(String query) {
    final filtered = query.isEmpty
        ? _subCategories
        : _subCategories.where((subCategory) {
            return subCategory.name.toLowerCase().contains(query.toLowerCase());
          }).toList();

    uiState.value = currentUiState.copyWith(
      searchQuery: query,
      filteredSubcategories: filtered,
    );
  }

  /// Legacy: Search subcategories
  void searchSubCategories(String query) {
    searchSubcategories(query);
  }

  /// Clear search (matches clearSearch in dua-flutter-v4)
  void clearSearch() {
    searchController.clear();
    uiState.value = currentUiState.copyWith(
      searchQuery: '',
      filteredSubcategories: _subCategories,
    );
  }

  /// Retry last failed operation (matches retryLastFailedOperation in dua-flutter-v4)
  Future<void> retryLastFailedOperation() async {
    if (_lastFailedOperation == null) return;

    final operation = _lastFailedOperation!;
    _lastFailedOperation = null;

    switch (operation.type) {
      case _OperationType.loadSubcategories:
        await loadSubcategories(categoryId: operation.categoryId);
        break;
      case _OperationType.loadDetails:
        if (operation.subcategoryId != null) {
          await loadSubcategoryDetails(
            categoryId: operation.categoryId ?? _currentCategory.id,
            subcategoryId: operation.subcategoryId!,
          );
        }
        break;
      case _OperationType.loadInstants:
        if (operation.subcategoryId != null) {
          await _loadInstantsForSubCategory(operation.subcategoryId!);
        }
        break;
    }
  }

  /// Refresh data (matches refresh in dua-flutter-v4)
  @override
  void refresh() {
    if (currentUiState.selectedCategoryId != null) {
      loadSubcategories(categoryId: currentUiState.selectedCategoryId!);
    } else {
      _loadSubcategories();
    }
  }

  /// Navigate to ruqyah details for subcategories without topics
  /// Note: Navigation is now handled directly in the body widget
  /// This method is kept for backward compatibility
  void navigateToDetails(
    BuildContext context,
    RuqyahSubcategoryEntity subcategory,
  ) {
    toggleSubcategoryExpansion(subcategory.id);
  }

  @override
  void onClose() {
    try {
      locate<DuaDatabaseService>().unregisterOnDatabaseChanged(
        _onDatabaseChanged,
      );
    } catch (_) {}
    searchController.dispose();
    super.onClose();
  }
}

/// Operation type for retry
enum _OperationType { loadSubcategories, loadDetails, loadInstants }

/// Last failed operation
class _LastFailedOperation {
  final _OperationType type;
  final int? categoryId;
  final int? subcategoryId;

  _LastFailedOperation({
    required this.type,
    this.categoryId,
    this.subcategoryId,
  });
}
