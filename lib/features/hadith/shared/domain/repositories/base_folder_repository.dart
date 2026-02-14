import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Generic base repository interface for folder operations
///
/// This interface provides a common contract for folder repositories
/// (Bookmark and Pin), enabling generic use case implementations.
///
/// Type parameter [T] should extend [BaseFolderEntity]
abstract class BaseFolderRepository<T extends BaseFolderEntity> {
  /// Get all folders
  Future<List<T>> getAllFolders();

  /// Create a new folder
  Future<int> createFolder({required String name, required int colorValue});

  /// Update an existing folder
  Future<void> updateFolder({
    required int id,
    required String name,
    required int colorValue,
  });

  /// Delete a folder
  Future<void> deleteFolder(int folderId);
}
