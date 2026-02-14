import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_create_folder_use_case.dart';

/// Use case to create a new bookmark folder
class CreateBookmarkFolderUseCase
    extends
        BaseCreateFolderUseCase<
          HadithBookmarkFolderEntity,
          HadithBookmarkRepository
        > {
  CreateBookmarkFolderUseCase(super.repository);
}
