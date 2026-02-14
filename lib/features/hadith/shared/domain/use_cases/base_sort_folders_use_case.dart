import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';

/// Generic base use case to sort folders by different criteria
///
/// This use case contains the sorting business logic.
/// Type parameter [T] should extend [BaseFolderEntity]
abstract class BaseSortFoldersUseCase<T extends BaseFolderEntity> {
  BaseSortFoldersUseCase();

  /// Execute the use case to sort folders
  ///
  /// Returns a new sorted list without modifying the original
  List<T> execute(List<T> folders, HadithSortOptionType sortOption) {
    final sortedFolders = List<T>.from(folders);

    switch (sortOption) {
      case HadithSortOptionType.name:
        sortedFolders.sort((a, b) => a.name.compareTo(b.name));
        break;
      case HadithSortOptionType.createdDate:
        sortedFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case HadithSortOptionType.updatedDate:
        // Currently using createdAt as updatedAt is not available
        // TODO: Update when updatedAt field is added to the entity
        sortedFolders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    return sortedFolders;
  }
}
