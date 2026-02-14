import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';

/// Use case to save bookmarks for a hadith across multiple folders
///
/// This use case orchestrates saving hadith bookmarks by delegating to the
/// repository, which handles the diff logic internally (determining which
/// folders to add/remove the hadith from based on the selected folder IDs).
///
/// The diff logic works as follows:
/// 1. Get existing bookmarks for the hadith
/// 2. Calculate folders to add: selectedFolderIds - existingFolderIds
/// 3. Calculate folders to remove: existingFolderIds - selectedFolderIds
/// 4. Add bookmark to newly selected folders
/// 5. Remove bookmark from deselected folders
class SaveBookmarksForHadithUseCase {
  final HadithBookmarkRepository _repository;

  SaveBookmarksForHadithUseCase(this._repository);

  /// Execute the use case to save bookmarks for a hadith
  ///
  /// The [selectedFolderIds] parameter contains the set of folder IDs
  /// where the hadith should be bookmarked. The repository will handle
  /// adding bookmarks to newly selected folders and removing them from
  /// deselected folders.
  Future<void> execute({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required Set<int> selectedFolderIds,
  }) async {
    await _repository.saveBookmarksForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      selectedFolderIds: selectedFolderIds,
    );
  }
}
