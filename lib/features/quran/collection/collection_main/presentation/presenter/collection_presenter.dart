import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/note_entity.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/pin_item_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'collection_ui_state.dart';

/// Presenter for Collection screen
class CollectionPresenter extends BasePresenter<CollectionUiState>
    with CommonPresenterMixin<CollectionUiState>, GetTickerProviderStateMixin {
  late TabController tabController;
  late TextEditingController searchController;

  late final QuranCollectionRepository _collectionRepository;
  late final SurahRepository _surahRepository;
  List<BookmarkFolderEntity> _bookmarkFolders = const [];
  List<PinFolderEntity> _pinFolders = const [];
  List<PinItemEntity> _pinItems = const [];
  List<NoteEntity> _noteItems = const [];

  @override
  final Obs<CollectionUiState> uiState = Obs<CollectionUiState>(
    CollectionUiState.initial(),
  );

  @override
  CollectionUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();

    _collectionRepository = locate<QuranCollectionRepository>();
    _surahRepository = locate<SurahRepository>();

    tabController = TabController(
      length: 3,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );

    searchController = TextEditingController();

    tabController.addListener(_onTabChanged);

    unawaited(refresh());
  }

  @override
  Future<void> refresh() async {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isLoading: true);
    final bookmarks = await _collectionRepository.getBookmarkFolders();
    final pins = await _collectionRepository.getPinFolders();
    final pinItems = await _collectionRepository.getAllPinItems();
    final noteItems = await _collectionRepository.getAllNotes();
    _bookmarkFolders = bookmarks;
    _pinFolders = pins;
    _pinItems = pinItems;
    _noteItems = noteItems;
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isLoading: false);
  }

  /// Listen to tab controller changes and update UI state
  void _onTabChanged() {
    if (!tabController.indexIsChanging && !isClosed) {
      final CollectionTabType tabType = switch (tabController.index) {
        0 => CollectionTabType.bookmark,
        1 => CollectionTabType.pin,
        2 => CollectionTabType.note,
        _ => CollectionTabType.bookmark,
      };

      // Clear search when switching tabs
      searchController.clear();

      uiState.value = currentUiState.copyWith(
        selectedTab: tabType,
        selectedTabIndex: tabController.index,
        searchQuery: '',
      );
    }
  }

  /// Handle tab change from UI (essential for UI functionality)
  void onTabChanged(int index) {
    if (isClosed) return;
    if (tabController.index != index) {
      tabController.animateTo(index);
    }
    final CollectionTabType tabType = switch (index) {
      0 => CollectionTabType.bookmark,
      1 => CollectionTabType.pin,
      2 => CollectionTabType.note,
      _ => CollectionTabType.bookmark,
    };

    // Clear search when switching tabs
    searchController.clear();

    uiState.value = currentUiState.copyWith(
      selectedTabIndex: index,
      selectedTab: tabType,
      searchQuery: '',
    );
  }

  /// Handle search query change (placeholder - updates search query in state)
  void onSearchChanged(String query) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Get filtered bookmark folders based on search query
  List<BookmarkFolderEntity> get filteredBookmarkFolders {
    final String query = currentUiState.searchQuery.toLowerCase();
    final filtered = (query.isEmpty)
        ? [..._bookmarkFolders]
        : _bookmarkFolders
              .where((folder) => folder.name.toLowerCase().contains(query))
              .toList(growable: true);
    _sortBookmarkFoldersInPlace(filtered, currentUiState.selectedSortOption);
    return filtered;
  }

  /// Get filtered pin folders based on search query
  List<PinFolderEntity> get filteredPinFolders {
    final String query = currentUiState.searchQuery.toLowerCase();
    final filtered = (query.isEmpty)
        ? [..._pinFolders]
        : _pinFolders
              .where((folder) => folder.name.toLowerCase().contains(query))
              .toList(growable: true);
    _sortPinFoldersInPlace(filtered, currentUiState.selectedSortOption);
    return filtered;
  }

  /// Get filtered pin items based on search query (searches surah name)
  List<PinItemEntity> get filteredPinItems {
    final String query = currentUiState.searchQuery.toLowerCase();
    final filtered = (query.isEmpty)
        ? [..._pinItems]
        : _pinItems
              .where((pin) {
                final surahName = getSurahName(pin.surahNumber).toLowerCase();
                return surahName.contains(query) ||
                    pin.surahNumber.toString().contains(query) ||
                    pin.ayahNumber.toString().contains(query);
              })
              .toList(growable: true);
    _sortPinItemsInPlace(filtered, currentUiState.selectedSortOption);
    return filtered;
  }

  /// Get filtered note items based on search query (searches title and surah name)
  List<NoteEntity> get filteredNoteItems {
    final String query = currentUiState.searchQuery.toLowerCase();
    final filtered = (query.isEmpty)
        ? [..._noteItems]
        : _noteItems
              .where((note) {
                final surahName = getSurahName(note.surahId).toLowerCase();
                return note.title.toLowerCase().contains(query) ||
                    surahName.contains(query) ||
                    note.surahId.toString().contains(query) ||
                    note.ayahNumber.toString().contains(query);
              })
              .toList(growable: true);
    _sortNoteItemsInPlace(filtered, currentUiState.selectedSortOption);
    return filtered;
  }

  /// Get surah name by serial number
  String getSurahName(int surahNumber) {
    final surah = _surahRepository.getSurahBySerialSync(surahNumber);
    return surah?.name ?? 'Surah $surahNumber';
  }

  /// Get surah by serial number (for navigation)
  dynamic getSurahBySerial(int surahNumber) {
    return _surahRepository.getSurahBySerialSync(surahNumber);
  }

  /// Remove a pin
  Future<void> removePin(PinItemEntity pin) async {
    await _collectionRepository.removePinFromFolder(
      surahNumber: pin.surahNumber,
      ayahNumber: pin.ayahNumber,
    );
    await refresh();
  }

  /// Delete a note
  Future<void> deleteNote(NoteEntity note) async {
    await _collectionRepository.deleteNote(note.id);
    await refresh();
  }

  void _sortBookmarkFoldersInPlace(
    List<BookmarkFolderEntity> folders,
    SortOptionType option,
  ) {
    switch (option) {
      case SortOptionType.name:
        folders.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        return;
      case SortOptionType.createdDate:
      case SortOptionType.updatedDate:
        folders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return;
    }
  }

  void _sortPinFoldersInPlace(
    List<PinFolderEntity> folders,
    SortOptionType option,
  ) {
    switch (option) {
      case SortOptionType.name:
        folders.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        return;
      case SortOptionType.createdDate:
      case SortOptionType.updatedDate:
        folders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return;
    }
  }

  void _sortPinItemsInPlace(List<PinItemEntity> items, SortOptionType option) {
    switch (option) {
      case SortOptionType.name:
        // Sort by surah name, then ayah number
        items.sort((a, b) {
          final nameCompare = getSurahName(
            a.surahNumber,
          ).toLowerCase().compareTo(getSurahName(b.surahNumber).toLowerCase());
          if (nameCompare != 0) return nameCompare;
          return a.ayahNumber.compareTo(b.ayahNumber);
        });
        return;
      case SortOptionType.createdDate:
      case SortOptionType.updatedDate:
        items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return;
    }
  }

  void _sortNoteItemsInPlace(List<NoteEntity> items, SortOptionType option) {
    switch (option) {
      case SortOptionType.name:
        // Sort by title alphabetically
        items.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
        return;
      case SortOptionType.createdDate:
        items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return;
      case SortOptionType.updatedDate:
        items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
        return;
    }
  }

  Future<void> upsertBookmarkFolder({
    int? folderId,
    required String name,
    required Color color,
  }) async {
    await _collectionRepository.upsertBookmarkFolder(
      id: folderId,
      name: name,
      color: color,
    );
    await refresh();
  }

  Future<void> upsertPinFolder({
    int? folderId,
    required String name,
    required Color color,
  }) async {
    await _collectionRepository.upsertPinFolder(
      id: folderId,
      name: name,
      color: color,
    );
    await refresh();
  }

  Future<void> deleteBookmarkFolder(int folderId) async {
    await _collectionRepository.deleteBookmarkFolder(folderId);
    await refresh();
  }

  Future<void> deletePinFolder(int folderId) async {
    await _collectionRepository.deletePinFolder(folderId);
    await refresh();
  }

  /// Update sort option (placeholder - no functionality)
  void updateSortOption(SortOptionType sortOption) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedSortOption: sortOption);
  }

  /// Dismiss sync with Google notice
  void dismissSyncNotice() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(showSyncNotice: false);
  }

  /// Update authentication state
  void updateAuthState(bool isAuthenticated) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isAuthenticated: isAuthenticated);
  }

  @override
  void onClose() {
    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
