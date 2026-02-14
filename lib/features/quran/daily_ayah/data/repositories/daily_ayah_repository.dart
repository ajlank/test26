import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/database/database_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_details/data/mappers/ayah_mapper.dart';
import 'package:one_ummah/features/quran/quran_details/data/mappers/word_by_word_mapper.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';

class DailyAyahRepository {
  final QuranDatabaseService _databaseService;
  final TranslationLoaderService _translationLoader;

  DailyAyahRepository({
    QuranDatabaseService? databaseService,
    TranslationLoaderService? translationLoader,
  }) : _databaseService = databaseService ?? locate<QuranDatabaseService>(),
       _translationLoader =
           translationLoader ?? locate<TranslationLoaderService>();

  Future<AyahEntity?> getRandomAyah() async {
    final database = await _databaseService.getDatabaseAsync();
    final ayahData = await database.getRandomAyah();
    if (ayahData == null) return null;

    return _mapToEntity(ayahData);
  }

  Future<AyahEntity?> getAyah({
    required int surahId,
    required int ayahId,
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    final ayahData = await database.getAyah(surahId: surahId, ayahId: ayahId);
    if (ayahData == null) return null;

    return _mapToEntity(ayahData);
  }

  Future<AyahEntity> _mapToEntity(AyahDatabaseTableData ayahData) async {
    final database = await _databaseService.getDatabaseAsync();

    final uthmaniText = await database.getUthmaniTextForAyah(
      surahId: ayahData.surahId,
      ayahId: ayahData.ayahId,
    );

    final wordByWordData = await database.getWordsByAyah(
      surahId: ayahData.surahId,
      ayahId: ayahData.ayahId,
    );

    final additionalTranslations = await _translationLoader
        .getTranslationsForAyah(
          surahId: ayahData.surahId,
          ayahId: ayahData.ayahId,
        );

    return AyahMapper.fromDatabaseData(
      ayahData,
      uthmaniText: uthmaniText.isNotEmpty ? uthmaniText : ayahData.clean,
      wordByWordData: WordByWordMapper.fromDatabaseDataList(wordByWordData),
      additionalTranslations: additionalTranslations,
    );
  }
}
