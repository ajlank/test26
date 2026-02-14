import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/bookmarked_masayel_entity.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_category_entity.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';
import 'masayel_home_ui_state.dart';

/// Presenter for Masayel Home screen
/// Manages state and business logic for the Masayel home page
class MasayelHomePresenter extends BasePresenter<MasayelHomeUiState>
    with CommonPresenterMixin<MasayelHomeUiState>, GetTickerProviderStateMixin {
  // 1. Controllers/Dependencies
  late TabController tabController;

  // 2. UI State (Obs wrapper)
  @override
  final Obs<MasayelHomeUiState> uiState = Obs<MasayelHomeUiState>(
    MasayelHomeUiState.initial(),
  );

  // 3. Current State Getter
  @override
  MasayelHomeUiState get currentUiState => uiState.value;

  // 4. Lifecycle - onInit
  @override
  void onInit() {
    super.onInit();

    // Initialize TabController with 3 tabs
    tabController = TabController(
      length: 3,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );

    tabController.addListener(_onTabChanged);
  }

  /// Listen to tab controller changes and update UI state
  void _onTabChanged() {
    if (!tabController.indexIsChanging && !isClosed) {
      uiState.value = currentUiState.copyWith(
        selectedTabIndex: tabController.index,
      );
    }
  }

  /// Handle tab change from UI
  void onTabChanged(int index) {
    if (isClosed) return;
    if (tabController.index != index) {
      tabController.animateTo(index);
    }
    uiState.value = currentUiState.copyWith(selectedTabIndex: index);
  }

  /// Handle search query changes
  void onSearchChanged(String query) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Filter masayel list based on search query
  List<MasayelEntity> get filteredMasayelList {
    if (currentUiState.searchQuery.isEmpty) {
      return currentUiState.masayelList;
    }
    return currentUiState.masayelList
        .where(
          (masayel) => masayel.title.toLowerCase().contains(
            currentUiState.searchQuery.toLowerCase(),
          ),
        )
        .toList();
  }

  /// Filter categories based on search query
  List<MasayelCategoryEntity> get filteredCategories {
    if (currentUiState.searchQuery.isEmpty) {
      return currentUiState.categories;
    }
    return currentUiState.categories
        .where(
          (category) => category.name.toLowerCase().contains(
            currentUiState.searchQuery.toLowerCase(),
          ),
        )
        .toList();
  }

  /// Filter bookmarks based on search query
  List<BookmarkedMasayelEntity> get filteredBookmarks {
    if (currentUiState.searchQuery.isEmpty) {
      return currentUiState.bookmarkedMasayel;
    }
    return currentUiState.bookmarkedMasayel
        .where(
          (bookmark) => bookmark.subjectName.toLowerCase().contains(
            currentUiState.searchQuery.toLowerCase(),
          ),
        )
        .toList();
  }

  // 7. Lifecycle - onClose
  @override
  void onClose() {
    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    super.onClose();
  }
}
