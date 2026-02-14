import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_get_folders_use_case.dart';

/// Use case to get all pin folders
class GetPinFoldersUseCase
    extends BaseGetFoldersUseCase<HadithPinFolderEntity, HadithPinRepository> {
  GetPinFoldersUseCase(super.repository);
}
