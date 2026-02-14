import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Abstract repository interface for Hadith bookmarks
abstract class HadithBookmarkRepository
    implements BaseFolderRepository<HadithBookmarkFolderEntity> {
  /// Get all bookmark folders
  @override
  Future<List<HadithBookmarkFolderEntity>> getAllFolders();

  /// Alias for getAllFolders for backward compatibility
  Future<List<HadithBookmarkFolderEntity>> getAllBookmarkFolders() =>
      getAllFolders();

  /// Get a bookmark folder by ID
  Future<HadithBookmarkFolderEntity?> getBookmarkFolderById(int id);

  /// Create a new bookmark folder
  @override
  Future<int> createFolder({required String name, required int colorValue});

  /// Alias for createFolder for backward compatibility
  Future<int> createBookmarkFolder({
    required String name,
    required int colorValue,
  }) => createFolder(name: name, colorValue: colorValue);

  /// Update an existing bookmark folder
  @override
  Future<void> updateFolder({
    required int id,
    required String name,
    required int colorValue,
  });

  /// Alias for updateFolder for backward compatibility
  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required int colorValue,
  }) => updateFolder(id: id, name: name, colorValue: colorValue);

  /// Delete a bookmark folder
  @override
  Future<void> deleteFolder(int folderId);

  /// Alias for deleteFolder for backward compatibility
  Future<void> deleteBookmarkFolder(int folderId) => deleteFolder(folderId);

  /// Get all bookmarks in a folder
  Future<List<HadithBookmarkEntity>> getBookmarksByFolderId(int folderId);

  /// Get all bookmarks for a specific hadith
  Future<List<HadithBookmarkEntity>> getBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
  });

  /// Save bookmarks for a hadith across multiple folders
  Future<void> saveBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required Set<int> selectedFolderIds,
  });

  /// Check if a hadith is bookmarked in a specific folder
  Future<bool> isHadithBookmarked({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });

  /// Search bookmark folders by query
  Future<List<HadithBookmarkFolderEntity>> searchBookmarkFolders(String query);

  /// Sort bookmark folders by the specified option
  Future<List<HadithBookmarkFolderEntity>> sortBookmarkFolders(
    List<HadithBookmarkFolderEntity> folders,
    HadithSortOptionType sortOption,
  );
}
