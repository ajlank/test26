import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';

/// Use case for getting all hadith books
class GetAllHadithBooksUseCase {
  final HadithRepository _repository;

  GetAllHadithBooksUseCase(this._repository);

  /// Execute the use case to get all hadith books
  ///
  /// [languageCode] - The language code for book titles (e.g., 'bn', 'en', 'ar')
  Future<List<HadithBookEntity>> call({required String languageCode}) {
    return _repository.getAllBooks(languageCode: languageCode);
  }
}
