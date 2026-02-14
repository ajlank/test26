import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/get_bookmark_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/sort_bookmark_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/get_pin_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/sort_pin_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'hadith_collection_ui_state.dart';

class HadithCollectionPresenter extends BasePresenter<HadithCollectionUiState>
    with
        CommonPresenterMixin<HadithCollectionUiState>,
        GetTickerProviderStateMixin {
  late TabController tabController;
  late TextEditingController searchController;

  // Repositories still needed for methods without use cases yet
  final HadithBookmarkRepository _bookmarkRepository =
      locate<HadithBookmarkRepository>();
  final HadithPinRepository _pinRepository = locate<HadithPinRepository>();

  List<HadithBookmarkFolderEntity> _bookmarkFolders = [];
  List<HadithPinFolderEntity> _pinFolders = [];
  List<HadithPinEntity> _pinItems = [];

  StreamSubscription<dynamic>? _bookmarkFoldersWatcher;
  StreamSubscription<dynamic>? _bookmarksWatcher;
  StreamSubscription<dynamic>? _pinFoldersWatcher;
  StreamSubscription<dynamic>? _pinsWatcher;
  Timer? _dbRefreshDebounce;
  bool _isReloading = false;

  @override
  final Obs<HadithCollectionUiState> uiState = Obs<HadithCollectionUiState>(
    HadithCollectionUiState.initial(),
  );

  @override
  HadithCollectionUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );

    searchController = TextEditingController();
    tabController.addListener(_onTabChanged);

    loadData();
    unawaited(_setupDatabaseWatchers());
  }

  Future<void> loadData() async {
    await _reloadFromDatabase(showLoading: true);
  }

  Future<void> _reloadFromDatabase({required bool showLoading}) async {
    if (isClosed || _isReloading) return;
    _isReloading = true;

    if (showLoading) {
      uiState.value = currentUiState.copyWith(isLoading: true);
    }

    try {
      await Future.wait([
        _loadBookmarkFolders(),
        _loadPinFolders(),
        _loadPinItems(),
      ]);
    } catch (e) {
      // Error loading collection data
    } finally {
      if (!isClosed && showLoading) {
        uiState.value = currentUiState.copyWith(isLoading: false);
      }
      _isReloading = false;
    }
  }

  Future<void> _setupDatabaseWatchers() async {
    try {
      final dbService = locate<UserDataDatabaseService>();
      final db = await dbService.getDatabaseAsync();
      if (isClosed) return;

      // Any write into these tables should immediately refresh Collection UI.
      _bookmarkFoldersWatcher = db
          .select(db.hadithBookmarkFolders)
          .watch()
          .skip(1)
          .listen((_) => _scheduleDbRefresh());
      _bookmarksWatcher = db
          .select(db.hadithBookmarks)
          .watch()
          .skip(1)
          .listen((_) => _scheduleDbRefresh());
      _pinFoldersWatcher = db
          .select(db.hadithPinFolders)
          .watch()
          .skip(1)
          .listen((_) => _scheduleDbRefresh());
      _pinsWatcher = db
          .select(db.hadithPins)
          .watch()
          .skip(1)
          .listen((_) => _scheduleDbRefresh());
    } catch (e) {
      // Error setting up collection watchers
    }
  }

  void _scheduleDbRefresh() {
    if (isClosed) return;
    _dbRefreshDebounce?.cancel();
    _dbRefreshDebounce = Timer(const Duration(milliseconds: 150), () {
      unawaited(_reloadFromDatabase(showLoading: false));
    });
  }

  Future<void> _loadBookmarkFolders() async {
    final getBookmarkFolders = locate<GetBookmarkFoldersUseCase>();
    _bookmarkFolders = await getBookmarkFolders.execute();
    _sortBookmarkFolders();
  }

  Future<void> _loadPinFolders() async {
    final getPinFolders = locate<GetPinFoldersUseCase>();
    _pinFolders = await getPinFolders.execute();
    _sortPinFolders();
  }

  Future<void> _loadPinItems() async {
    _pinItems = await _pinRepository.getAllPinItems();
    _sortPinItems();
  }

  void _onTabChanged() {
    if (!tabController.indexIsChanging && !isClosed) {
      final HadithCollectionTabType tabType = switch (tabController.index) {
        0 => HadithCollectionTabType.bookmark,
        _ => HadithCollectionTabType.pin,
      };

      searchController.clear();

      uiState.value = currentUiState.copyWith(
        selectedTab: tabType,
        selectedTabIndex: tabController.index,
        searchQuery: '',
      );
    }
  }

  void onTabChanged(int index) {
    if (isClosed) return;
    if (tabController.index != index) {
      tabController.animateTo(index);
    }
    final HadithCollectionTabType tabType = switch (index) {
      0 => HadithCollectionTabType.bookmark,
      _ => HadithCollectionTabType.pin,
    };

    searchController.clear();

    uiState.value = currentUiState.copyWith(
      selectedTabIndex: index,
      selectedTab: tabType,
      searchQuery: '',
    );
  }

  void onSearchChanged(String query) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  List<HadithBookmarkFolderEntity> get filteredBookmarkFolders {
    final String query = currentUiState.searchQuery.toLowerCase();
    if (query.isEmpty) return _bookmarkFolders;
    return _bookmarkFolders
        .where((folder) => folder.name.toLowerCase().contains(query))
        .toList();
  }

  List<HadithPinEntity> get filteredPinItems {
    final String query = currentUiState.searchQuery.toLowerCase();
    if (query.isEmpty) return _pinItems;
    return _pinItems.where((pin) {
      // Search by folder name, book name. Chapter/Hadith ID search could be added if stringified.
      return pin.folderName.toLowerCase().contains(query) ||
          pin.bookName.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> updateSortOption(HadithSortOptionType sortOption) async {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedSortOption: sortOption);

    if (currentUiState.selectedTab == HadithCollectionTabType.bookmark) {
      _sortBookmarkFolders();
    } else {
      _sortPinItems();
    }
  }

  void _sortBookmarkFolders() {
    final sortBookmarkFolders = locate<SortBookmarkFoldersUseCase>();
    _bookmarkFolders = sortBookmarkFolders.execute(
      _bookmarkFolders,
      currentUiState.selectedSortOption,
    );
    uiState.refresh();
  }

  void _sortPinFolders() {
    final sortPinFolders = locate<SortPinFoldersUseCase>();
    _pinFolders = sortPinFolders.execute(
      _pinFolders,
      currentUiState.selectedSortOption,
    );
    uiState.refresh();
  }

  void _sortPinItems() {
    final sortedItems = List<HadithPinEntity>.from(_pinItems);
    switch (currentUiState.selectedSortOption) {
      case HadithSortOptionType.name:
        sortedItems.sort((a, b) => a.folderName.compareTo(b.folderName));
        break;
      case HadithSortOptionType.createdDate:
      case HadithSortOptionType.updatedDate:
        sortedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
    _pinItems = sortedItems;
    uiState.refresh();
  }

  Future<void> createBookmarkFolder({
    required String name,
    required Color color,
  }) async {
    try {
      await _bookmarkRepository.createBookmarkFolder(
        name: name,
        colorValue: color.toColorValue(),
      );
      await _loadBookmarkFolders();
      uiState.refresh();
    } catch (e) {
      // Error creating bookmark folder
    }
  }

  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required Color color,
  }) async {
    try {
      await _bookmarkRepository.updateBookmarkFolder(
        id: id,
        name: name,
        colorValue: color.toColorValue(),
      );
      await _loadBookmarkFolders();
      uiState.refresh();
    } catch (e) {
      // Error updating bookmark folder
    }
  }

  Future<void> deleteBookmarkFolder(int folderId) async {
    try {
      await _bookmarkRepository.deleteBookmarkFolder(folderId);
      await _loadBookmarkFolders();
      uiState.refresh();
    } catch (e) {
      // Error deleting bookmark folder
    }
  }

  Future<void> createPinFolder({
    required String name,
    required Color color,
  }) async {
    try {
      await _pinRepository.createPinFolder(
        name: name,
        colorValue: color.toColorValue(),
      );
      await _loadPinFolders();
      uiState.refresh();
    } catch (e) {
      // Error creating pin folder
    }
  }

  Future<void> updatePinFolder({
    required int id,
    required String name,
    required Color color,
  }) async {
    try {
      await _pinRepository.updatePinFolder(
        id: id,
        name: name,
        colorValue: color.toColorValue(),
      );
      await _loadPinFolders();
      uiState.refresh();
    } catch (e) {
      // Error updating pin folder
    }
  }

  Future<void> deletePinFolder(int folderId) async {
    try {
      await _pinRepository.deletePinFolder(folderId);
      await _loadPinFolders();
      uiState.refresh();
    } catch (e) {
      // Error deleting pin folder
    }
  }

  Future<void> removePin(HadithPinEntity pin) async {
    try {
      await _pinRepository.removePin(pin);
      await _loadPinItems();
      uiState.refresh();
    } catch (e) {
      // Error removing pin
    }
  }

  void dismissSyncNotice() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(showSyncNotice: false);
  }

  void setAuthenticated(bool value) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isAuthenticated: value);
  }

  @override
  Future<void> refresh() async {
    await loadData();
  }

  @override
  void onClose() {
    _dbRefreshDebounce?.cancel();
    _dbRefreshDebounce = null;

    unawaited(_bookmarkFoldersWatcher?.cancel());
    _bookmarkFoldersWatcher = null;
    unawaited(_bookmarksWatcher?.cancel());
    _bookmarksWatcher = null;
    unawaited(_pinFoldersWatcher?.cancel());
    _pinFoldersWatcher = null;
    unawaited(_pinsWatcher?.cancel());
    _pinsWatcher = null;

    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
