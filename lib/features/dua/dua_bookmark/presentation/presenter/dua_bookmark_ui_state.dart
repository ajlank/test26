import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Enum for sort options
enum BookmarkSortType { byName, byDate, byLastChanges }

/// Immutable UI state for Dua Bookmark page
class DuaBookmarkUiState extends BaseUiState {
  /// List of all bookmark folders
  final List<BookmarkFolderEntity> folders;

  /// Set of selected folder IDs (for multi-select)
  final Set<int> selectedFolderIds;

  /// Current search query
  final String searchQuery;

  /// Selected sort type
  final BookmarkSortType sortType;

  /// List of duas in the currently viewed folder
  final List<DuaEntity> bookmarksInFolder;

  /// Folder name for create/edit form
  final String folderName;

  /// Selected color for create/edit form
  final Color selectedColor;

  /// Error message for folder name validation
  final String? folderNameError;

  /// Whether we're in edit mode (vs create mode)
  final bool isEditMode;

  /// ID of folder being edited (null if creating)
  final int? editingFolderId;

  /// Whether user is authenticated
  final bool isAuthenticated;

  /// Whether sync notice should be visible
  final bool showSyncNotice;

  const DuaBookmarkUiState({
    super.isLoading = false,
    super.userMessage,
    this.folders = const [],
    this.selectedFolderIds = const {},
    this.searchQuery = '',
    this.sortType = BookmarkSortType.byName,
    this.bookmarksInFolder = const [],
    this.folderName = '',
    this.selectedColor = const Color(0xff66BB6A),
    this.folderNameError,
    this.isEditMode = false,
    this.editingFolderId,
    this.isAuthenticated = false,
    this.showSyncNotice = true,
  });

  /// Factory for initial state
  factory DuaBookmarkUiState.initial() {
    return const DuaBookmarkUiState(
      isLoading: false,
      folders: [],
      selectedFolderIds: {},
      searchQuery: '',
      sortType: BookmarkSortType.byName,
      bookmarksInFolder: [],
      folderName: '',
      selectedColor: Color(0xff66BB6A),
      isEditMode: false,
      isAuthenticated: false,
      showSyncNotice: true,
    );
  }

  @override
  DuaBookmarkUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<BookmarkFolderEntity>? folders,
    Set<int>? selectedFolderIds,
    String? searchQuery,
    BookmarkSortType? sortType,
    List<DuaEntity>? bookmarksInFolder,
    String? folderName,
    Color? selectedColor,
    String? folderNameError,
    bool? isEditMode,
    int? editingFolderId,
    bool updateEditingFolderId = false,
    bool? isAuthenticated,
    bool? showSyncNotice,
  }) {
    return DuaBookmarkUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      folders: folders ?? this.folders,
      selectedFolderIds: selectedFolderIds ?? this.selectedFolderIds,
      searchQuery: searchQuery ?? this.searchQuery,
      sortType: sortType ?? this.sortType,
      bookmarksInFolder: bookmarksInFolder ?? this.bookmarksInFolder,
      folderName: folderName ?? this.folderName,
      selectedColor: selectedColor ?? this.selectedColor,
      folderNameError: folderNameError,
      isEditMode: isEditMode ?? this.isEditMode,
      editingFolderId: updateEditingFolderId
          ? editingFolderId
          : this.editingFolderId,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      showSyncNotice: showSyncNotice ?? this.showSyncNotice,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    folders,
    selectedFolderIds,
    searchQuery,
    sortType,
    bookmarksInFolder,
    folderName,
    selectedColor,
    folderNameError,
    isEditMode,
    editingFolderId,
    isAuthenticated,
    showSyncNotice,
  ];
}
