import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Service for sorting and filtering bookmark folders and duas.
///
/// This service provides static methods to handle sorting and filtering logic
/// for bookmark-related entities, extracted from [DuaBookmarkPresenter].
class BookmarkSortService {
  BookmarkSortService._();

  /// Sorts folders with favorites first, then by the specified sort type.
  ///
  /// Favorite folders are always placed at the beginning of the list,
  /// followed by non-favorite folders sorted according to [sortType]:
  /// - [BookmarkSortType.byName]: Alphabetically by folder name (case-insensitive)
  /// - [BookmarkSortType.byDate]: By creation date (newest first)
  /// - [BookmarkSortType.byLastChanges]: By creation date (newest first)
  static List<BookmarkFolderEntity> sortFolders(
    List<BookmarkFolderEntity> folders,
    BookmarkSortType sortType,
  ) {
    final sortedFolders = List<BookmarkFolderEntity>.from(folders);

    // Separate favorite and non-favorite folders
    final favoriteFolders = sortedFolders
        .where((folder) => folder.isFavorite)
        .toList();
    final nonFavoriteFolders = sortedFolders
        .where((folder) => !folder.isFavorite)
        .toList();

    // Sort only the non-favorite folders
    switch (sortType) {
      case BookmarkSortType.byName:
        nonFavoriteFolders.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;
      case BookmarkSortType.byDate:
        nonFavoriteFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case BookmarkSortType.byLastChanges:
        nonFavoriteFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    // Return with favorite folders first
    return [...favoriteFolders, ...nonFavoriteFolders];
  }

  /// Sorts duas by the specified sort type.
  ///
  /// - [BookmarkSortType.byName]: Alphabetically by dua name (case-insensitive)
  /// - [BookmarkSortType.byDate]: No sorting applied (maintains original order)
  /// - [BookmarkSortType.byLastChanges]: No sorting applied (maintains original order)
  static List<DuaEntity> sortDuas(
    List<DuaEntity> duas,
    BookmarkSortType sortType,
  ) {
    final sortedDuas = List<DuaEntity>.from(duas);

    switch (sortType) {
      case BookmarkSortType.byName:
        sortedDuas.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;
      case BookmarkSortType.byDate:
      case BookmarkSortType.byLastChanges:
        // No sorting for date-based options on duas
        break;
    }

    return sortedDuas;
  }

  /// Filters folders by a search query.
  ///
  /// Returns folders whose names contain the [query] (case-insensitive).
  /// If [query] is empty, returns all folders.
  static List<BookmarkFolderEntity> filterFolders(
    List<BookmarkFolderEntity> folders,
    String query,
  ) {
    if (query.isEmpty) {
      return List<BookmarkFolderEntity>.from(folders);
    }

    final lowerQuery = query.toLowerCase();
    return folders
        .where((folder) => folder.name.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
