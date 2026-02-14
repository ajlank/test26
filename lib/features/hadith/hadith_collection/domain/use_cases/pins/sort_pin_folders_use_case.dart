import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/use_cases/base_sort_folders_use_case.dart';

/// Use case to sort pin folders by different criteria
///
/// This use case contains the sorting business logic that was previously
/// in the repository implementation.
class SortPinFoldersUseCase
    extends BaseSortFoldersUseCase<HadithPinFolderEntity> {
  SortPinFoldersUseCase();
}
