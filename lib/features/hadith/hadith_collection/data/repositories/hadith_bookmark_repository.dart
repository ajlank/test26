import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/datasources/hadith_bookmark_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart'
    as domain;
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';

/// Implementation of HadithBookmarkRepository
class HadithBookmarkRepositoryImpl implements domain.HadithBookmarkRepository {
  final HadithBookmarkDataSource _dataSource;

  HadithBookmarkRepositoryImpl(this._dataSource);

  @override
  Future<List<HadithBookmarkFolderEntity>> getAllFolders() async {
    return await _dataSource.getAllBookmarkFolders();
  }

  @override
  Future<List<HadithBookmarkFolderEntity>> getAllBookmarkFolders() async {
    return await getAllFolders();
  }

  @override
  Future<HadithBookmarkFolderEntity?> getBookmarkFolderById(int id) async {
    return await _dataSource.getBookmarkFolderById(id);
  }

  @override
  Future<int> createFolder({
    required String name,
    required int colorValue,
  }) async {
    return await _dataSource.createBookmarkFolder(
      name: name,
      colorValue: colorValue,
    );
  }

  @override
  Future<int> createBookmarkFolder({
    required String name,
    required int colorValue,
  }) async {
    return await createFolder(name: name, colorValue: colorValue);
  }

  @override
  Future<void> updateFolder({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    await _dataSource.updateBookmarkFolder(
      id: id,
      name: name,
      colorValue: colorValue,
    );
  }

  @override
  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    await updateFolder(id: id, name: name, colorValue: colorValue);
  }

  @override
  Future<void> deleteFolder(int folderId) async {
    await _dataSource.deleteBookmarkFolder(folderId);
  }

  @override
  Future<void> deleteBookmarkFolder(int folderId) async {
    await deleteFolder(folderId);
  }

  @override
  Future<List<HadithBookmarkEntity>> getBookmarksByFolderId(
    int folderId,
  ) async {
    return await _dataSource.getBookmarksByFolderId(folderId);
  }

  @override
  Future<List<HadithBookmarkEntity>> getBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
  }) async {
    return await _dataSource.getBookmarksForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
    );
  }

  @override
  Future<void> saveBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required Set<int> selectedFolderIds,
  }) async {
    final existingBookmarks = await getBookmarksForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
    );

    final existingFolderIds = existingBookmarks.map((b) => b.folderId).toSet();

    final foldersToAdd = selectedFolderIds.difference(existingFolderIds);
    final foldersToRemove = existingFolderIds.difference(selectedFolderIds);

    for (final folderId in foldersToAdd) {
      await _dataSource.addHadithToBookmark(
        hadithId: hadithId,
        bookName: bookName,
        chapterId: chapterId,
        folderId: folderId,
      );
    }

    for (final folderId in foldersToRemove) {
      await _dataSource.removeHadithFromBookmark(
        hadithId: hadithId,
        bookName: bookName,
        chapterId: chapterId,
        folderId: folderId,
      );
    }
  }

  @override
  Future<bool> isHadithBookmarked({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    return await _dataSource.isHadithBookmarked(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );
  }

  @override
  Future<List<HadithBookmarkFolderEntity>> searchBookmarkFolders(
    String query,
  ) async {
    if (query.isEmpty) {
      return await getAllBookmarkFolders();
    }
    return await _dataSource.searchBookmarkFolders(query);
  }

  @override
  Future<List<HadithBookmarkFolderEntity>> sortBookmarkFolders(
    List<HadithBookmarkFolderEntity> folders,
    HadithSortOptionType sortOption,
  ) async {
    final sortedFolders = List<HadithBookmarkFolderEntity>.from(folders);

    switch (sortOption) {
      case HadithSortOptionType.name:
        sortedFolders.sort((a, b) => a.name.compareTo(b.name));
        break;
      case HadithSortOptionType.createdDate:
        sortedFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case HadithSortOptionType.updatedDate:
        sortedFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    return sortedFolders;
  }
}
