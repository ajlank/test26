import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_last_read_repository.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'dua_home_ui_state.dart';

/// Presenter for Dua Home screen
/// Fetches data from DuaRepository
class DuaHomePresenter extends BasePresenter<DuaHomeUiState>
    with CommonPresenterMixin<DuaHomeUiState>, GetTickerProviderStateMixin {
  final DuaRepository _repository;
  final DuaLastReadRepository _lastReadRepository;
  final SettingsPresenter _settingsPresenter;

  DuaHomePresenter(
    this._repository,
    this._lastReadRepository,
    this._settingsPresenter,
  );

  late TabController tabController;
  final TextEditingController searchTextController = TextEditingController();

  Timer? _searchDebounce;

  bool _isLastReadDismissed = false;

  /// Check if last read should be shown (exists and not dismissed)
  bool get showLastRead => currentUiState.hasLastRead && !_isLastReadDismissed;

  /// Dismiss the last read widget (hide only, don't clear data)
  void dismissLastRead() {
    _isLastReadDismissed = true;
    uiState.refresh();
  }

  @override
  final Obs<DuaHomeUiState> uiState = Obs<DuaHomeUiState>(
    DuaHomeUiState.initial(),
  );

  @override
  DuaHomeUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );

    tabController.addListener(_onTabChanged);

    // Load data from database
    _loadData();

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
      reloadData();
    }
  }

  /// Get current language code (public for UI font selection)
  String getCurrentLanguageCode() => _languageCode;

  /// Get current language code
  String get _languageCode {
    try {
      final language = _settingsPresenter.currentUiState.selectedDuaLanguage;
      return LanguageCodeService.toCode(language);
    } catch (e) {
      return 'bn';
    }
  }

  /// Load dua and ruqyah categories from the database
  Future<void> _loadData() async {
    try {
      final languageCode = _languageCode;

      // Load last read synchronously first
      final lastRead = _lastReadRepository.getLastRead();

      // Load categories
      final duaCategories = await _repository.getAllDuaCategories(
        languageCode: languageCode,
      );
      final ruqyahCategories = await _repository.getAllRuqyahCategories(
        languageCode: languageCode,
      );

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        duaCategories: duaCategories,
        allDuaCategories: duaCategories,
        ruqyahCategories: ruqyahCategories,
        allRuqyahCategories: ruqyahCategories,
        lastRead: lastRead,
      );
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load data',
      );
    }
  }

  /// Refresh last read status
  void refreshLastRead() {
    if (isClosed) return;
    _isLastReadDismissed = false; // Reset dismiss state on refresh
    final lastRead = _lastReadRepository.getLastRead();
    uiState.value = currentUiState.copyWith(lastRead: lastRead);
  }

  /// Get category by ID
  CategoryEntity? getCategoryById(int categoryId) {
    try {
      return currentUiState.duaCategories.firstWhere((c) => c.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  /// Get subcategory by ID from a category
  SubcategoryEntity? getSubcategoryById(int categoryId, int subcategoryId) {
    final category = getCategoryById(categoryId);
    if (category == null || category.subcategories == null) return null;

    try {
      return category.subcategories!.firstWhere((s) => s.id == subcategoryId);
    } catch (e) {
      return null;
    }
  }

  /// Reload data (can be called when language changes)
  Future<void> reloadData() async {
    uiState.value = currentUiState.copyWith(isLoading: true);
    await _loadData();
  }

  /// Listen to tab controller changes and update UI state
  void _onTabChanged() {
    if (!tabController.indexIsChanging && !isClosed) {
      final DuaRuqyahTabType tabType = tabController.index == 0
          ? DuaRuqyahTabType.dua
          : DuaRuqyahTabType.ruqyah;
      uiState.value = currentUiState.copyWith(
        selectedDuaRuqyahTab: tabType,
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
    final DuaRuqyahTabType tabType = index == 0
        ? DuaRuqyahTabType.dua
        : DuaRuqyahTabType.ruqyah;
    uiState.value = currentUiState.copyWith(
      selectedTabIndex: index,
      selectedDuaRuqyahTab: tabType,
    );
  }

  void searchDua(String value) {
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (isClosed) return;

      final String query = value.trim().toLowerCase();

      if (query.isEmpty) {
        uiState.value = currentUiState.copyWith(
          duaCategories: currentUiState.allDuaCategories,
          ruqyahCategories: currentUiState.allRuqyahCategories,
        );
        return;
      }

      final String normalizedQuery = _translateBengaliToEnglish(query);

      // Filter dua categories
      final List<CategoryEntity> filteredDuaCategories = currentUiState
          .allDuaCategories
          .where((c) {
            return c.name.toLowerCase().contains(query) ||
                c.id.toString().contains(normalizedQuery);
          })
          .toList();

      // Filter ruqyah categories
      final List<RuqyahCategoryEntity> filteredRuqyahCategories = currentUiState
          .allRuqyahCategories
          .where((c) {
            return c.name.toLowerCase().contains(query) ||
                c.id.toString().contains(normalizedQuery);
          })
          .toList();

      uiState.value = currentUiState.copyWith(
        duaCategories: filteredDuaCategories,
        ruqyahCategories: filteredRuqyahCategories,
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

  @override
  void onClose() {
    _searchDebounce?.cancel();
    searchTextController.dispose();
    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    super.onClose();
  }
}
