import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_get_folders_use_case.dart';

/// Use case to get all bookmark folders
class GetBookmarkFoldersUseCase
    extends
        BaseGetFoldersUseCase<
          HadithBookmarkFolderEntity,
          HadithBookmarkRepository
        > {
  GetBookmarkFoldersUseCase(super.repository);
}
