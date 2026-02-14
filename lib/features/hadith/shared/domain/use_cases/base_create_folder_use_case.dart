import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/repositories/base_folder_repository.dart';

/// Generic base use case to create a new folder
///
/// Type parameter [T] should extend [BaseFolderEntity]
/// Type parameter [R] should extend [BaseFolderRepository<T>]
abstract class BaseCreateFolderUseCase<
  T extends BaseFolderEntity,
  R extends BaseFolderRepository<T>
> {
  final R repository;

  BaseCreateFolderUseCase(this.repository);

  /// Execute the use case to create a new folder
  ///
  /// Returns the ID of the newly created folder
  Future<int> execute({required String name, required int colorValue}) async {
    return await repository.createFolder(name: name, colorValue: colorValue);
  }
}
