import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';

/// Use case to get all bookmarks for a specific hadith
class GetBookmarksForHadithUseCase {
  final HadithBookmarkRepository _repository;

  GetBookmarksForHadithUseCase(this._repository);

  /// Execute the use case to retrieve bookmarks for a specific hadith
  Future<List<HadithBookmarkEntity>> execute({
    required int hadithId,
    required String bookName,
    required int chapterId,
  }) async {
    return await _repository.getBookmarksForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
    );
  }
}
