import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_delete_folder_use_case.dart';

/// Use case to delete a pin folder
class DeletePinFolderUseCase
    extends
        BaseDeleteFolderUseCase<HadithPinFolderEntity, HadithPinRepository> {
  DeletePinFolderUseCase(super.repository);
}
