import 'package:flutter/material.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/datasources/bookmark_local_data_source.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/repositories/bookmark_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final BookmarkLocalDataSource _localDataSource;

  const BookmarkRepositoryImpl(this._localDataSource);

  @override
  Future<List<BookmarkFolderEntity>> getBookmarkFolders() async {
    try {
      final folders = await _localDataSource.getBookmarkFolders();
      // Filter out invalid folders
      return folders.where((folder) {
        return folder.id > 0 &&
            folder.name.isNotEmpty &&
            folder.bookmarkCount >= 0;
      }).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createBookmarkFolder({
    required String name,
    required Color color,
  }) async {
    if (name.trim().isEmpty) {
      throw ArgumentError('Folder name cannot be empty');
    }
    await _localDataSource.createBookmarkFolder(
      name: name.trim(),
      color: color,
    );
  }

  @override
  Future<void> updateBookmarkFolder({
    required int folderId,
    required String name,
    required Color color,
  }) async {
    if (name.trim().isEmpty) {
      throw ArgumentError('Folder name cannot be empty');
    }
    await _localDataSource.updateBookmarkFolder(
      folderId: folderId,
      name: name.trim(),
      color: color,
    );
  }

  @override
  Future<void> deleteBookmarkFolder({required int folderId}) async {
    await _localDataSource.deleteBookmarkFolder(folderId: folderId);
  }

  @override
  Future<List<BookmarkEntity>> getAllBookmarks() async {
    return await _localDataSource.getAllBookmarks();
  }

  @override
  Future<List<BookmarkEntity>> getBookmarksInFolder(int folderId) async {
    return await _localDataSource.getBookmarksInFolder(folderId);
  }

  @override
  Future<List<DuaEntity>> getDuasInFolder(
    int folderId, {
    required String languageCode,
  }) async {
    return await _localDataSource.getDuasInFolder(
      folderId,
      languageCode: languageCode,
    );
  }

  @override
  Future<void> addBookmark({required int duaId, required int folderId}) async {
    await _localDataSource.addBookmark(duaId: duaId, folderId: folderId);
  }

  @override
  Future<void> removeBookmark({
    required int duaId,
    required int folderId,
  }) async {
    await _localDataSource.removeBookmark(duaId: duaId, folderId: folderId);
  }

  @override
  Future<List<int>> getFolderIdsForDua({required int duaId}) async {
    return await _localDataSource.getFolderIdsForDua(duaId: duaId);
  }

  @override
  Future<void> batchUpdateBookmarks({
    required int duaId,
    required List<int> folderIdsToAdd,
    required List<int> folderIdsToRemove,
  }) async {
    await _localDataSource.batchUpdateBookmarks(
      duaId: duaId,
      folderIdsToAdd: folderIdsToAdd,
      folderIdsToRemove: folderIdsToRemove,
    );
  }

  @override
  Future<Map<String, dynamic>> exportBookmarksToJson() async {
    return await _localDataSource.exportBookmarksToJson();
  }

  @override
  Future<void> importBookmarksFromJson({
    required Map<String, dynamic> data,
  }) async {
    await _localDataSource.importBookmarksFromJson(data: data);
  }
}
