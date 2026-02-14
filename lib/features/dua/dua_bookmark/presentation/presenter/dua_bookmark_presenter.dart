import 'package:flutter/material.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/dua/core/constants/bookmark_colors.dart';
import 'package:one_ummah/features/dua/core/validators/folder_validation_service.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/core/services/bookmark_sort_service.dart';
import 'package:one_ummah/features/dua/core/services/bookmark_export_service.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/use_cases/bookmark_usecase.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'dua_bookmark_ui_state.dart';

/// Presenter for Dua Bookmark screen
class DuaBookmarkPresenter extends BasePresenter<DuaBookmarkUiState>
    with CommonPresenterMixin<DuaBookmarkUiState> {
  final BookmarkUseCase _bookmarkUseCase;
  final SettingsPresenter _settingsPresenter;

  late TextEditingController searchController;

  @override
  final Obs<DuaBookmarkUiState> uiState = Obs<DuaBookmarkUiState>(
    DuaBookmarkUiState.initial(),
  );

  @override
  DuaBookmarkUiState get currentUiState => uiState.value;

  DuaBookmarkPresenter(this._bookmarkUseCase, this._settingsPresenter);

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();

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
      // If a folder is currently loaded, it should be reloaded when viewed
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

  /// Available colors for folder creation
  List<Color> get availableColors => BookmarkColors.defaultColors;

  /// Load bookmark folders from database
  Future<void> loadBookmarkFolders({
    BuildContext? context,
    int? duaId,
    bool showLoading = true,
  }) async {
    if (isClosed) return;

    if (showLoading) {
      await executeTaskWithLoading(() async {
        await _loadBookmarkFoldersInternal(duaId);
      });
    } else {
      await _loadBookmarkFoldersInternal(duaId);
    }
  }

  Future<void> _loadBookmarkFoldersInternal(int? duaId) async {
    try {
      final List<Future> futures = [
        _bookmarkUseCase.getBookmarkFolders(),
        if (duaId != null) _bookmarkUseCase.getFolderIdsForDua(duaId: duaId),
      ];

      final results = await Future.wait(futures);
      final folders = results[0] as List<BookmarkFolderEntity>;
      final folderIds = duaId != null
          ? (results[1] as List<int>).toSet()
          : <int>{};

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        folders: folders,
        selectedFolderIds: folderIds,
      );
    } catch (e) {
      if (!isClosed) {
        addUserMessage('Failed to load folders');
      }
    }
  }

  /// Create a new bookmark folder
  Future<void> createBookmarkFolder({
    required BuildContext context,
    required String name,
    required Color color,
  }) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        await _bookmarkUseCase.createBookmarkFolder(name: name, color: color);
        if (!context.mounted) return;
        await loadBookmarkFolders();
        addUserMessage('Folder created successfully');
      } catch (e) {
        addUserMessage('Failed to create folder');
      }
    });
  }

  /// Update an existing bookmark folder
  Future<void> updateBookmarkFolder({
    required BuildContext context,
    required int id,
    required String name,
    required Color color,
  }) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        final existingFolder = currentUiState.folders
            .where((f) => f.id == id)
            .firstOrNull;

        if (existingFolder != null) {
          final hasChanges =
              existingFolder.name.trim() != name.trim() ||
              existingFolder.color != color;

          if (!hasChanges) {
            addUserMessage('No changes were made');
            return;
          }
        }

        await _bookmarkUseCase.updateBookmarkFolder(
          id: id,
          name: name,
          color: color,
        );
        if (!context.mounted) return;
        await loadBookmarkFolders();
        addUserMessage('Folder updated successfully');
      } catch (e) {
        addUserMessage('Failed to update folder');
      }
    });
  }

  /// Delete a bookmark folder
  Future<void> deleteBookmarkFolder({
    required BuildContext context,
    required int id,
  }) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        await _bookmarkUseCase.deleteBookmarkFolder(id: id);
        if (!context.mounted) return;
        await loadBookmarkFolders();
        addUserMessage('Folder deleted successfully');
      } catch (e) {
        addUserMessage('Failed to delete folder');
      }
    });
  }

  /// Toggle folder selection for multi-select
  void toggleBookmarkSelection(int folderId) {
    final selectedIds = Set<int>.from(currentUiState.selectedFolderIds);

    if (selectedIds.contains(folderId)) {
      selectedIds.remove(folderId);
    } else {
      selectedIds.add(folderId);
    }

    uiState.value = currentUiState.copyWith(selectedFolderIds: selectedIds);
  }

  /// Save bookmarks for a dua
  Future<void> saveBookmarksForDua({
    required BuildContext context,
    required int duaId,
    bool showLoading = true,
  }) async {
    if (isClosed) return;

    if (showLoading) {
      await executeTaskWithLoading(() async {
        await _saveBookmarksForDuaInternal(context, duaId);
      });
    } else {
      await _saveBookmarksForDuaInternal(context, duaId);
    }
  }

  Future<void> _saveBookmarksForDuaInternal(
    BuildContext context,
    int duaId,
  ) async {
    try {
      final currentFolderIds = await _bookmarkUseCase.getFolderIdsForDua(
        duaId: duaId,
      );
      final selectedFolderIds = currentUiState.selectedFolderIds.toList();

      await _bookmarkUseCase.saveBookmarksForDua(
        duaId: duaId,
        selectedFolderIds: selectedFolderIds,
        currentFolderIds: currentFolderIds,
      );

      if (context.mounted && currentUiState.selectedFolderIds.isNotEmpty) {
        addUserMessage('Bookmarks updated successfully');
      }
    } catch (e) {
      if (context.mounted) {
        addUserMessage('Failed to save bookmarks');
      }
    }
  }

  /// Handle search query change
  void onSearchChanged(String query) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Update search query
  void updateSearchQuery(String query) {
    uiState.value = currentUiState.copyWith(searchQuery: query);
  }

  /// Get filtered and sorted bookmark folders
  List<BookmarkFolderEntity> get filteredFolders {
    final folders = currentUiState.folders;
    final query = currentUiState.searchQuery;
    final sortType = currentUiState.sortType;

    final filtered = BookmarkSortService.filterFolders(folders, query);
    return BookmarkSortService.sortFolders(filtered, sortType);
  }

  /// Update sort type
  void updateSortType(BookmarkSortType sortType) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(sortType: sortType);
  }

  /// Load duas in a specific folder
  Future<void> loadBookmarksInFolder({
    required BuildContext context,
    required int folderId,
  }) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        final bookmarks = await _bookmarkUseCase.getBookmarksInFolder(
          folderId: folderId,
          languageCode: _languageCode,
        );

        if (!isClosed) {
          uiState.value = currentUiState.copyWith(bookmarksInFolder: bookmarks);
        }
      } catch (e) {
        if (context.mounted) {
          addUserMessage('Failed to load bookmarks');
        }
        if (!isClosed) {
          uiState.value = currentUiState.copyWith(
            bookmarksInFolder: <DuaEntity>[],
          );
        }
      }
    });
  }

  /// Get sorted bookmarks in folder
  List<DuaEntity> get sortedBookmarksInFolder {
    return BookmarkSortService.sortDuas(
      currentUiState.bookmarksInFolder,
      currentUiState.sortType,
    );
  }

  /// Remove a bookmark from a folder
  Future<bool> removeBookmarkFromFolder({
    required BuildContext context,
    required int duaId,
    required int folderId,
  }) async {
    if (isClosed) return false;

    bool shouldNavigateBack = false;

    await executeTaskWithLoading(() async {
      try {
        await _bookmarkUseCase.removeBookmark(duaId: duaId, folderId: folderId);
        if (!context.mounted) return;

        // Refresh folders to update counts on the main page
        await loadBookmarkFolders(showLoading: false);

        if (!context.mounted) return;
        await loadBookmarksInFolder(context: context, folderId: folderId);

        addUserMessage('Bookmark removed from folder');
        shouldNavigateBack = currentUiState.bookmarksInFolder.isEmpty;
      } catch (e) {
        addUserMessage('Failed to remove bookmark');
      }
    });

    return shouldNavigateBack;
  }

  /// Clear selected folders
  void clearSelectedFolders() {
    uiState.value = currentUiState.copyWith(selectedFolderIds: {});
  }

  /// Check if a dua is in a folder
  bool isDuaInFolder(int folderId) {
    return currentUiState.selectedFolderIds.contains(folderId);
  }

  /// Initialize selected folders with given IDs
  void initializeSelectedFolders(List<int> folderIds) {
    uiState.value = currentUiState.copyWith(
      selectedFolderIds: folderIds.toSet(),
    );
  }

  /// Validate folder name using [FolderValidationService]
  String? validateFolderName(
    BuildContext context,
    String name, {
    bool checkDuplicate = false,
  }) {
    // Get existing folder names for duplicate checking
    List<String>? existingNames;
    String? excludeName;

    if (checkDuplicate) {
      existingNames = currentUiState.folders
          .map((folder) => folder.name)
          .toList();

      // If editing, exclude the current folder's name from duplicate check
      if (currentUiState.isEditMode && currentUiState.editingFolderId != null) {
        final editingFolder = currentUiState.folders
            .where((f) => f.id == currentUiState.editingFolderId)
            .firstOrNull;
        excludeName = editingFolder?.name;
      }
    }

    return FolderValidationService.validateName(
      name,
      existingNames: existingNames,
      excludeName: excludeName,
    );
  }

  /// Check if form is valid
  bool isFormValid(BuildContext context) =>
      validateFolderName(
        context,
        currentUiState.folderName.trim(),
        checkDuplicate: true,
      ) ==
      null;

  /// Update folder name in form
  void updateFolderName(BuildContext context, String name) {
    final error = validateFolderName(context, name);
    uiState.value = currentUiState.copyWith(
      folderName: name,
      folderNameError: error,
    );
  }

  /// Update selected color in form
  void updateSelectedColor(Color color) {
    uiState.value = currentUiState.copyWith(selectedColor: color);
  }

  /// Initialize create/edit folder mode
  void initializeCreateFolderMode({
    String name = '',
    Color? color,
    bool isEdit = false,
    int? editingFolderId,
  }) {
    uiState.value = currentUiState.copyWith(
      folderName: name,
      selectedColor: color ?? availableColors.first,
      isEditMode: isEdit,
      editingFolderId: editingFolderId,
      updateEditingFolderId: true,
    );
  }

  /// Clear folder form
  void clearFolderForm() {
    uiState.value = currentUiState.copyWith(
      folderName: '',
      selectedColor: availableColors.first,
      isEditMode: false,
      editingFolderId: null,
      updateEditingFolderId: true,
    );
  }

  /// Submit folder form (create or update)
  Future<void> submitFolderForm({
    required BuildContext context,
    int? duaId,
  }) async {
    if (isClosed) return;

    final name = currentUiState.folderName.trim();
    final error = validateFolderName(context, name, checkDuplicate: true);

    if (error != null) {
      uiState.value = currentUiState.copyWith(folderNameError: error);
      addUserMessage(error);
      return;
    }

    if (currentUiState.isEditMode && currentUiState.editingFolderId != null) {
      await updateBookmarkFolder(
        context: context,
        id: currentUiState.editingFolderId!,
        name: name,
        color: currentUiState.selectedColor,
      );
      clearFolderForm();
    } else {
      if (duaId != null) {
        await createBookmarkFolderAndSelect(
          context: context,
          name: name,
          color: currentUiState.selectedColor,
          duaId: duaId,
        );
      } else {
        await createBookmarkFolder(
          context: context,
          name: name,
          color: currentUiState.selectedColor,
        );
      }
      clearFolderForm();
    }
  }

  /// Create a bookmark folder and select it for a dua
  Future<void> createBookmarkFolderAndSelect({
    required BuildContext context,
    required String name,
    required Color color,
    int? duaId,
  }) async {
    if (isClosed) return;

    final Set<int> existingFolderIds = currentUiState.folders
        .map((folder) => folder.id)
        .toSet();

    await executeTaskWithLoading(() async {
      try {
        await _bookmarkUseCase.createBookmarkFolder(name: name, color: color);

        if (!context.mounted) return;
        await loadBookmarkFolders(duaId: duaId);

        if (duaId != null) {
          final List<BookmarkFolderEntity> createdFolders = currentUiState
              .folders
              .where((folder) => !existingFolderIds.contains(folder.id))
              .toList();
          createdFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          final BookmarkFolderEntity? newFolder = createdFolders.firstOrNull;
          if (newFolder != null) {
            toggleBookmarkSelection(newFolder.id);

            if (!context.mounted) return;
            await saveBookmarksForDua(
              context: context,
              duaId: duaId,
              showLoading: false,
            );

            addUserMessage('Bookmark saved to $name');
          } else {
            addUserMessage('Folder created successfully');
          }
        } else {
          addUserMessage('Folder created successfully');
        }
      } catch (e) {
        addUserMessage('Failed to create folder');
      }
    });
  }

  /// Dismiss sync notice
  void dismissSyncNotice() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(showSyncNotice: false);
  }

  /// Set authentication state
  void setAuthenticated(bool value) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isAuthenticated: value);
  }

  /// Export bookmarks to JSON file
  Future<void> exportBookmarks({required BuildContext context}) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        final jsonData = await _bookmarkUseCase.exportBookmarksToJson();
        final filePath = await BookmarkExportService.exportBookmarksToFile(
          jsonData,
        );
        await BookmarkExportService.shareExportedFile(
          filePath,
          'Export Bookmarks',
        );
        addUserMessage('Bookmarks exported successfully');
      } catch (e) {
        addUserMessage('Failed to export bookmarks');
      }
    });
  }

  /// Import bookmarks from JSON data
  Future<void> importBookmarksFromData({
    required BuildContext context,
    required Map<String, dynamic> data,
  }) async {
    if (isClosed) return;

    await executeTaskWithLoading(() async {
      try {
        await _bookmarkUseCase.importBookmarksFromJson(data: data);

        if (!context.mounted) return;
        await loadBookmarkFolders(showLoading: false);

        addUserMessage('Bookmarks imported successfully');
      } catch (e) {
        addUserMessage('Failed to import bookmarks');
      }
    });
  }

  /// Getters for UI state properties
  BookmarkSortType get currentSortType => currentUiState.sortType;
  List<DuaEntity> get bookmarksInFolder => currentUiState.bookmarksInFolder;
  String get folderName => currentUiState.folderName;
  Color get selectedColor => currentUiState.selectedColor;
  String? get folderNameError => currentUiState.folderNameError;
  bool get isEditMode => currentUiState.isEditMode;
  int? get editingFolderId => currentUiState.editingFolderId;
  bool get isAuthenticated => currentUiState.isAuthenticated;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
