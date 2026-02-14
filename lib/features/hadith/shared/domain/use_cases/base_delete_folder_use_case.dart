import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Generic base use case to delete a folder
///
/// Type parameter [T] should extend [BaseFolderEntity]
/// Type parameter [R] should extend [BaseFolderRepository<T>]
abstract class BaseDeleteFolderUseCase<
  T extends BaseFolderEntity,
  R extends BaseFolderRepository<T>
> {
  final R repository;

  BaseDeleteFolderUseCase(this.repository);

  /// Execute the use case to delete a folder
  Future<void> execute(int folderId) async {
    await repository.deleteFolder(folderId);
  }
}
