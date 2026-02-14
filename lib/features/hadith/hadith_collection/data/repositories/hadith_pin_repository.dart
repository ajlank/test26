import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/datasources/hadith_pin_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart'
    as domain;
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';

/// Implementation of HadithPinRepository
class HadithPinRepositoryImpl implements domain.HadithPinRepository {
  final HadithPinDataSource _dataSource;

  HadithPinRepositoryImpl(this._dataSource);

  @override
  Future<List<HadithPinFolderEntity>> getAllFolders() async {
    return await _dataSource.getAllPinFolders();
  }

  @override
  Future<List<HadithPinFolderEntity>> getAllPinFolders() async {
    return await getAllFolders();
  }

  @override
  Future<HadithPinFolderEntity?> getPinFolderById(int id) async {
    return await _dataSource.getPinFolderById(id);
  }

  @override
  Future<int> createFolder({
    required String name,
    required int colorValue,
  }) async {
    return await _dataSource.createPinFolder(
      name: name,
      colorValue: colorValue,
    );
  }

  @override
  Future<int> createPinFolder({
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
    await _dataSource.updatePinFolder(
      id: id,
      name: name,
      colorValue: colorValue,
    );
  }

  @override
  Future<void> updatePinFolder({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    await updateFolder(id: id, name: name, colorValue: colorValue);
  }

  @override
  Future<void> deleteFolder(int folderId) async {
    await _dataSource.deletePinFolder(folderId);
  }

  @override
  Future<void> deletePinFolder(int folderId) async {
    await deleteFolder(folderId);
  }

  @override
  Future<List<HadithPinEntity>> getPinsByFolderId(int folderId) async {
    return await _dataSource.getPinsByFolderId(folderId);
  }

  @override
  Future<HadithPinEntity?> getPinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    return await _dataSource.getPinForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );
  }

  @override
  Future<void> savePinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int? selectedFolderId,
  }) async {
    if (selectedFolderId == null) return;

    final allFolders = await getAllPinFolders();

    for (final folder in allFolders) {
      final isPinned = await isHadithPinned(
        hadithId: hadithId,
        bookName: bookName,
        chapterId: chapterId,
        folderId: folder.id,
      );

      if (folder.id == selectedFolderId) {
        if (!isPinned) {
          await _dataSource.addHadithToPin(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            folderId: selectedFolderId,
          );
        }
      } else {
        if (isPinned) {
          await _dataSource.removeHadithFromPin(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            folderId: folder.id,
          );
        }
      }
    }
  }

  @override
  Future<bool> isHadithPinned({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    return await _dataSource.isHadithPinned(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );
  }

  @override
  Future<List<HadithPinFolderEntity>> searchPinFolders(String query) async {
    if (query.isEmpty) {
      return await getAllPinFolders();
    }
    return await _dataSource.searchPinFolders(query);
  }

  @override
  Future<List<HadithPinFolderEntity>> sortPinFolders(
    List<HadithPinFolderEntity> folders,
    HadithSortOptionType sortOption,
  ) async {
    final sortedFolders = List<HadithPinFolderEntity>.from(folders);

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

  @override
  Future<List<HadithPinEntity>> getAllPinItems() async {
    return await _dataSource.getAllPinItems();
  }

  @override
  Future<void> removePin(HadithPinEntity pin) async {
    await _dataSource.removeHadithFromPin(
      hadithId: pin.hadithId,
      bookName: pin.bookName,
      chapterId: pin.chapterId,
      folderId: pin.folderId,
    );
  }
}
