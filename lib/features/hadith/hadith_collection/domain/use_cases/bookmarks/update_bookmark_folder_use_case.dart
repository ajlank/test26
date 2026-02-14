import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_update_folder_use_case.dart';

/// Use case to update an existing bookmark folder
class UpdateBookmarkFolderUseCase
    extends
        BaseUpdateFolderUseCase<
          HadithBookmarkFolderEntity,
          HadithBookmarkRepository
        > {
  UpdateBookmarkFolderUseCase(super.repository);
}
