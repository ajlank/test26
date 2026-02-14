import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';

/// Use case to save a pin for a hadith to a specific folder
///
/// This use case orchestrates saving hadith pins by delegating to the
/// repository, which handles the logic internally. Unlike bookmarks where
/// a hadith can be in multiple folders, pins are exclusive - a hadith can
/// only be pinned in one folder at a time.
///
/// The pin logic works as follows:
/// 1. Get all pin folders
/// 2. For the selected folder: add pin if not already pinned
/// 3. For all other folders: remove pin if pinned (pins are exclusive)
class SavePinsForHadithUseCase {
  final HadithPinRepository _repository;

  SavePinsForHadithUseCase(this._repository);

  /// Execute the use case to save a pin for a hadith
  ///
  /// The [selectedFolderId] parameter contains the folder ID where the hadith
  /// should be pinned. If null, no pin operation is performed.
  /// The repository will handle adding the pin to the selected folder and
  /// removing pins from all other folders (ensuring exclusivity).
  Future<void> execute({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int? selectedFolderId,
  }) async {
    await _repository.savePinForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      selectedFolderId: selectedFolderId,
    );
  }
}
