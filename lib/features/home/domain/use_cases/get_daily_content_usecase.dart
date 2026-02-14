import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';
import 'package:one_ummah/features/home/domain/repositories/daily_content_repository.dart';

/// Use case for retrieving daily content (Dua, Hadith, Ayah) to display on home screen
class GetDailyContentUseCase {
  final DailyContentRepository _repository;

  const GetDailyContentUseCase(this._repository);

  /// Returns daily content (1 Dua + 1 Hadith + 1 Ayah) for display on the home screen
  /// Each item will have translation text under [maxTranslationLength] characters
  Future<List<DailyContentEntity>> call({
    required String languageCode,
    int maxTranslationLength = 150,
  }) {
    return _repository.getDailyContent(
      languageCode: languageCode,
      maxTranslationLength: maxTranslationLength,
    );
  }
}
