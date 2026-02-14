import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';

/// Repository for fetching daily content (Dua, Hadith, Ayah)
abstract class DailyContentRepository {
  /// Get a random dua with translation under max length
  Future<DailyContentEntity?> getRandomDua({
    required String languageCode,
    int maxTranslationLength = 150,
  });

  /// Get a random hadith with translation under max length
  Future<DailyContentEntity?> getRandomHadith({
    int maxTranslationLength = 150,
  });

  /// Get a random ayah with translation under max length
  Future<DailyContentEntity?> getRandomAyah({
    int maxTranslationLength = 150,
  });

  /// Get daily content (1 Dua + 1 Hadith + 1 Ayah)
  Future<List<DailyContentEntity>> getDailyContent({
    required String languageCode,
    int maxTranslationLength = 150,
  });
}
