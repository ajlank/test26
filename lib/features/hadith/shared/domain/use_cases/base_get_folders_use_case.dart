import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Generic base use case to get all folders
///
/// Type parameter [T] should extend [BaseFolderEntity]
/// Type parameter [R] should extend [BaseFolderRepository<T>]
abstract class BaseGetFoldersUseCase<
  T extends BaseFolderEntity,
  R extends BaseFolderRepository<T>
> {
  final R repository;

  BaseGetFoldersUseCase(this.repository);

  /// Execute the use case to retrieve all folders
  Future<List<T>> execute() async {
    return await repository.getAllFolders();
  }
}
