import 'package:flutter/material.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/repositories/bookmark_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Exception thrown when a bookmark folder operation fails
class BookmarkFolderException implements Exception {
  final String message;
  const BookmarkFolderException(this.message);

  @override
  String toString() => message;
}

/// Use case for bookmark operations
class BookmarkUseCase {
  final BookmarkRepository _repository;

  BookmarkUseCase(this._repository);

  /// Get all bookmark folders
  Future<List<BookmarkFolderEntity>> getBookmarkFolders() async {
    try {
      return await _repository.getBookmarkFolders();
    } catch (e) {
      throw BookmarkFolderException('Failed to load bookmark folders: $e');
    }
  }

  /// Create a new bookmark folder
  Future<void> createBookmarkFolder({
    required String name,
    required Color color,
  }) async {
    try {
      await _repository.createBookmarkFolder(name: name, color: color);
    } catch (e) {
      throw BookmarkFolderException('Failed to create bookmark folder: $e');
    }
  }

  /// Update an existing bookmark folder
  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required Color color,
  }) async {
    try {
      await _repository.updateBookmarkFolder(
        folderId: id,
        name: name,
        color: color,
      );
    } catch (e) {
      throw BookmarkFolderException('Failed to update bookmark folder: $e');
    }
  }

  /// Delete a bookmark folder
  Future<void> deleteBookmarkFolder({required int id}) async {
    try {
      await _repository.deleteBookmarkFolder(folderId: id);
    } catch (e) {
      throw BookmarkFolderException('Failed to delete bookmark folder: $e');
    }
  }

  /// Get all duas in a specific folder
  Future<List<DuaEntity>> getBookmarksInFolder({
    required int folderId,
    required String languageCode,
  }) async {
    try {
      return await _repository.getDuasInFolder(
        folderId,
        languageCode: languageCode,
      );
    } catch (e) {
      throw BookmarkFolderException('Failed to load bookmarks: $e');
    }
  }

  /// Add a bookmark to a folder
  Future<void> addBookmark({required int duaId, required int folderId}) async {
    try {
      await _repository.addBookmark(duaId: duaId, folderId: folderId);
    } catch (e) {
      throw BookmarkFolderException('Failed to add bookmark: $e');
    }
  }

  /// Remove a bookmark from a folder
  Future<void> removeBookmark({
    required int duaId,
    required int folderId,
  }) async {
    try {
      await _repository.removeBookmark(duaId: duaId, folderId: folderId);
    } catch (e) {
      throw BookmarkFolderException('Failed to remove bookmark: $e');
    }
  }

  /// Get all folder IDs that contain a specific dua
  Future<List<int>> getFolderIdsForDua({required int duaId}) async {
    try {
      return await _repository.getFolderIdsForDua(duaId: duaId);
    } catch (e) {
      throw BookmarkFolderException('Failed to get folder IDs: $e');
    }
  }

  /// Check if a dua is bookmarked in any folder
  Future<bool> isDuaBookmarked({required int duaId}) async {
    final folderIds = await getFolderIdsForDua(duaId: duaId);
    return folderIds.isNotEmpty;
  }

  /// Export bookmarks to JSON
  Future<Map<String, dynamic>> exportBookmarksToJson() async {
    try {
      return await _repository.exportBookmarksToJson();
    } catch (e) {
      throw BookmarkFolderException('Failed to export bookmarks: $e');
    }
  }

  /// Import bookmarks from JSON
  Future<void> importBookmarksFromJson({
    required Map<String, dynamic> data,
  }) async {
    try {
      await _repository.importBookmarksFromJson(data: data);
    } catch (e) {
      throw BookmarkFolderException('Failed to import bookmarks: $e');
    }
  }

  /// Save bookmarks for a dua - calculates diff and batch updates
  Future<void> saveBookmarksForDua({
    required int duaId,
    required List<int> selectedFolderIds,
    required List<int> currentFolderIds,
  }) async {
    try {
      final toAdd = selectedFolderIds
          .where((id) => !currentFolderIds.contains(id))
          .toList();
      final toRemove = currentFolderIds
          .where((id) => !selectedFolderIds.contains(id))
          .toList();

      if (toAdd.isNotEmpty || toRemove.isNotEmpty) {
        await _repository.batchUpdateBookmarks(
          duaId: duaId,
          folderIdsToAdd: toAdd,
          folderIdsToRemove: toRemove,
        );
      }
    } catch (e) {
      throw BookmarkFolderException('Failed to save bookmarks: $e');
    }
  }
}
