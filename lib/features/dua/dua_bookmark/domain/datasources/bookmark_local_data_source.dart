import 'package:flutter/material.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Abstract interface for bookmark local data source
abstract class BookmarkLocalDataSource {
  /// Get all bookmark folders with their bookmark counts
  Future<List<BookmarkFolderEntity>> getBookmarkFolders();

  /// Create a new bookmark folder
  Future<void> createBookmarkFolder({
    required String name,
    required Color color,
  });

  /// Update an existing bookmark folder
  Future<void> updateBookmarkFolder({
    required int folderId,
    required String name,
    required Color color,
  });

  /// Delete a bookmark folder (cascades to delete all bookmarks in it)
  Future<void> deleteBookmarkFolder({required int folderId});

  /// Get all bookmarks
  Future<List<BookmarkEntity>> getAllBookmarks();

  /// Get all bookmarks in a specific folder
  Future<List<BookmarkEntity>> getBookmarksInFolder(int folderId);

  /// Get all duas in a specific folder
  Future<List<DuaEntity>> getDuasInFolder(
    int folderId, {
    required String languageCode,
  });

  /// Add a bookmark to a folder
  Future<void> addBookmark({required int duaId, required int folderId});

  /// Remove a bookmark from a folder
  Future<void> removeBookmark({required int duaId, required int folderId});

  /// Get all folder IDs that contain a specific dua
  Future<List<int>> getFolderIdsForDua({required int duaId});

  /// Batch update bookmarks - add to some folders and remove from others
  Future<void> batchUpdateBookmarks({
    required int duaId,
    required List<int> folderIdsToAdd,
    required List<int> folderIdsToRemove,
  });

  /// Clean up orphaned bookmarks (bookmarks with non-existent folders)
  Future<void> cleanupOrphanedBookmarks();

  /// Export bookmarks to JSON format for backup
  Future<Map<String, dynamic>> exportBookmarksToJson();

  /// Import bookmarks from JSON backup
  Future<void> importBookmarksFromJson({required Map<String, dynamic> data});
}
