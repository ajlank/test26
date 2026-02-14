import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Abstract repository interface for Hadith pins
abstract class HadithPinRepository
    implements BaseFolderRepository<HadithPinFolderEntity> {
  /// Get all pin folders
  @override
  Future<List<HadithPinFolderEntity>> getAllFolders();

  /// Alias for getAllFolders for backward compatibility
  Future<List<HadithPinFolderEntity>> getAllPinFolders() => getAllFolders();

  /// Get a pin folder by ID
  Future<HadithPinFolderEntity?> getPinFolderById(int id);

  /// Create a new pin folder
  @override
  Future<int> createFolder({required String name, required int colorValue});

  /// Alias for createFolder for backward compatibility
  Future<int> createPinFolder({
    required String name,
    required int colorValue,
  }) => createFolder(name: name, colorValue: colorValue);

  /// Update an existing pin folder
  @override
  Future<void> updateFolder({
    required int id,
    required String name,
    required int colorValue,
  });

  /// Alias for updateFolder for backward compatibility
  Future<void> updatePinFolder({
    required int id,
    required String name,
    required int colorValue,
  }) => updateFolder(id: id, name: name, colorValue: colorValue);

  /// Delete a pin folder
  @override
  Future<void> deleteFolder(int folderId);

  /// Alias for deleteFolder for backward compatibility
  Future<void> deletePinFolder(int folderId) => deleteFolder(folderId);

  /// Get all pins in a folder
  Future<List<HadithPinEntity>> getPinsByFolderId(int folderId);

  /// Get a pin for a specific hadith in a folder
  Future<HadithPinEntity?> getPinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });

  /// Save a pin for a hadith to a specific folder
  Future<void> savePinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int? selectedFolderId,
  });

  /// Check if a hadith is pinned in a specific folder
  Future<bool> isHadithPinned({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });

  /// Search pin folders by query
  Future<List<HadithPinFolderEntity>> searchPinFolders(String query);

  /// Sort pin folders by the specified option
  Future<List<HadithPinFolderEntity>> sortPinFolders(
    List<HadithPinFolderEntity> folders,
    HadithSortOptionType sortOption,
  );

  /// Get all pinned items across all folders
  Future<List<HadithPinEntity>> getAllPinItems();

  /// Remove a pin
  Future<void> removePin(HadithPinEntity pin);
}
