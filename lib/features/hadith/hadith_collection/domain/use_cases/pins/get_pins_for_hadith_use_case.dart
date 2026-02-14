import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';

/// Use case to get the pin for a specific hadith in a folder
class GetPinsForHadithUseCase {
  final HadithPinRepository _repository;

  GetPinsForHadithUseCase(this._repository);

  /// Execute the use case to retrieve pin for a specific hadith in a folder
  Future<HadithPinEntity?> execute({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    return await _repository.getPinForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );
  }
}
