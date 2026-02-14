import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';

/// Data source for fetching daily content (Dua, Hadith, Ayah)
abstract class DailyContentDataSource {
  /// Get a random dua with translation under max length
  Future<DailyContentEntity?> getRandomDua({
    required String languageCode,
    int maxTranslationLength = 150,
  });

  /// Get a random hadith with translation under max length
  Future<DailyContentEntity?> getRandomHadith({int maxTranslationLength = 150});

  /// Get a random ayah with translation under max length
  Future<DailyContentEntity?> getRandomAyah({int maxTranslationLength = 150});
}

/// Implementation of [DailyContentDataSource]
class DailyContentDataSourceImpl implements DailyContentDataSource {
  final DuaDatabaseService _duaDatabaseService;
  final HadithDatabaseService _hadithDatabaseService;
  final QuranDatabaseService _quranDatabaseService;

  DailyContentDataSourceImpl(
    this._duaDatabaseService,
    this._hadithDatabaseService,
    this._quranDatabaseService,
  );

  @override
  Future<DailyContentEntity?> getRandomDua({
    required String languageCode,
    int maxTranslationLength = 150,
  }) async {
    try {
      if (!_duaDatabaseService.isInitialized) return null;

      final result = await _duaDatabaseService.database
          .getRandomDuaWithMaxLength(
            languageCode: languageCode,
            maxTranslationLength: maxTranslationLength,
          );

      if (result == null) return null;

      return DailyContentEntity(
        id: 'dua_${result['id']}',
        type: DailyContentType.dua,
        title: result['name'] ?? '',
        reference: result['reference'] ?? '',
        arabicText:
            result['uthmani'] ?? result['indopak'] ?? result['clean'] ?? '',
        translationText: result['translation'] ?? '',
        transliteration: result['transliteration'],
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<DailyContentEntity?> getRandomHadith({
    int maxTranslationLength = 150,
  }) async {
    try {
      if (!_hadithDatabaseService.isInitialized) return null;

      final result = await _hadithDatabaseService.database
          .getRandomHadithWithMaxLength(
            maxTranslationLength: maxTranslationLength,
          );

      if (result == null) return null;

      final categoryName = result['category_title'] ?? 'Hadith';

      return DailyContentEntity(
        id: 'hadith_${result['id']}',
        type: DailyContentType.hadith,
        title: categoryName,
        reference: result['narrator'] ?? '',
        arabicText: result['ar'] ?? '',
        translationText: result['content'] ?? '',
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<DailyContentEntity?> getRandomAyah({
    int maxTranslationLength = 150,
  }) async {
    try {
      if (!_quranDatabaseService.isInitialized) return null;

      final result = await _quranDatabaseService.database
          .getRandomAyahWithMaxLength(
            maxTranslationLength: maxTranslationLength,
          );

      if (result == null) return null;

      final surahId = result.surahId;
      final ayahId = result.ayahId;

      // Get surah name for reference
      final surah = await _quranDatabaseService.database.getSurahById(surahId);
      final surahName = surah?.nameEn ?? 'Surah $surahId';

      return DailyContentEntity(
        id: 'ayah_${surahId}_$ayahId',
        type: DailyContentType.ayah,
        title: surahName,
        reference: '$surahId:$ayahId',
        arabicText: result.clean,
        translationText: result.trEn,
      );
    } catch (e) {
      return null;
    }
  }
}
