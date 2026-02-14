import 'dart:math';

import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';

/// Use case for getting a random hadith from a book
class GetRandomHadithUseCase {
  final HadithRepository _repository;
  final Random _random;

  GetRandomHadithUseCase(this._repository, [Random? random])
    : _random = random ?? Random();

  /// Execute the use case to get a random hadith
  ///
  /// [bookName] - The name of the hadith book (e.g., 'bukhari', 'muslim')
  /// [languageCode] - The language code for hadith content (default: 'bn')
  ///
  /// Returns null if no hadiths are found in the book
  Future<HadithDetailEntity?> call({
    required String bookName,
    String languageCode = 'bn',
  }) async {
    final hadithCount = await _repository.getHadithCount(
      bookName,
      languageCode: languageCode,
    );

    if (hadithCount == 0) {
      return null;
    }

    // Generate a random hadith number (1-based index)
    final randomNumber = _random.nextInt(hadithCount) + 1;

    return _repository.getHadithByNumber(
      bookName,
      randomNumber,
      languageCode: languageCode,
    );
  }
}
