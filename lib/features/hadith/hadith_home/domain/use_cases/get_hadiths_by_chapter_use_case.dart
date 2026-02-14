import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';

/// Use case for getting hadiths by chapter
class GetHadithsByChapterUseCase {
  final HadithRepository _repository;

  GetHadithsByChapterUseCase(this._repository);

  /// Execute the use case to get hadiths for a specific chapter
  ///
  /// [bookName] - The name of the hadith book (e.g., 'bukhari', 'muslim')
  /// [chapterId] - The ID of the chapter
  /// [languageCode] - The language code for hadith content (default: 'bn')
  ///
  /// Returns a list of hadiths in the specified chapter
  Future<List<HadithDetailEntity>> call({
    required String bookName,
    required int chapterId,
    String languageCode = 'bn',
  }) {
    return _repository.getHadithsByChapterId(
      bookName,
      chapterId,
      languageCode: languageCode,
    );
  }
}
