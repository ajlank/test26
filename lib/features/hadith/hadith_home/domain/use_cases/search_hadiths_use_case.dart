import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';

/// Use case for searching hadiths in a book
class SearchHadithsUseCase {
  final HadithRepository _repository;

  SearchHadithsUseCase(this._repository);

  /// Execute the use case to search hadiths
  ///
  /// [bookName] - The name of the hadith book to search in (e.g., 'bukhari', 'muslim')
  /// [query] - The search query string
  /// [languageCode] - The language code for search results (default: 'bn')
  ///
  /// Returns a list of hadiths matching the query
  Future<List<HadithDetailEntity>> call({
    required String bookName,
    required String query,
    String languageCode = 'bn',
  }) {
    // Return empty list for empty or whitespace-only queries
    if (query.trim().isEmpty) {
      return Future.value([]);
    }

    return _repository.searchHadiths(
      bookName,
      query,
      languageCode: languageCode,
    );
  }
}
