import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_update_folder_use_case.dart';

/// Use case to update an existing pin folder
class UpdatePinFolderUseCase
    extends
        BaseUpdateFolderUseCase<HadithPinFolderEntity, HadithPinRepository> {
  UpdatePinFolderUseCase(super.repository);
}
