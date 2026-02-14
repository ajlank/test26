import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Generic base use case to update an existing folder
///
/// Type parameter [T] should extend [BaseFolderEntity]
/// Type parameter [R] should extend [BaseFolderRepository<T>]
abstract class BaseUpdateFolderUseCase<
  T extends BaseFolderEntity,
  R extends BaseFolderRepository<T>
> {
  final R repository;

  BaseUpdateFolderUseCase(this.repository);

  /// Execute the use case to update a folder
  Future<void> execute({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    await repository.updateFolder(id: id, name: name, colorValue: colorValue);
  }
}
