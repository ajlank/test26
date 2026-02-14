import 'package:one_ummah/data/service/database/database_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_details/data/mappers/ayah_mapper.dart';
import 'package:one_ummah/features/quran/quran_details/data/mappers/word_by_word_mapper.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';

class AyahRepository {
  final QuranDatabaseService _databaseService;
  final TranslationLoaderService _translationLoader;

  AyahRepository(this._databaseService, this._translationLoader);

  Future<List<AyahEntity>> getAyahsBySurah(int surahId) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getAyahsBySurahId(surahId);
    return _mapAyahsWithUthmaniText(data);
  }

  Future<List<AyahEntity>> getAyahsByJuz(int juzNumber) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getAyahsByJuz(juzNumber);
    return _mapAyahsWithUthmaniText(data);
  }

  Future<List<AyahEntity>> getAyahsByPage(int pageNumber) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getAyahsByPage(pageNumber);
    return _mapAyahsWithUthmaniText(data);
  }

  Future<List<AyahEntity>> getAyahsByHizb(HizbEntity hizb) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getAyahsByHizbRange(
      startSurahId: hizb.startSurahId,
      startAyahId: hizb.startAyahId,
      endSurahId: hizb.endSurahId,
      endAyahId: hizb.endAyahId,
    );
    return _mapAyahsWithUthmaniText(data);
  }

  /// Get a single ayah by surah and ayah number with full data
  Future<AyahEntity?> getAyahBySurahAndAyah({
    required int surahId,
    required int ayahId,
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getAyah(surahId: surahId, ayahId: ayahId);
    if (data == null) return null;

    final uthmaniText = await database.getUthmaniTextForAyah(
      surahId: surahId,
      ayahId: ayahId,
    );

    final translations = await _translationLoader.getTranslationsForAyah(
      surahId: surahId,
      ayahId: ayahId,
    );

    return AyahMapper.fromDatabaseData(
      data,
      uthmaniText: uthmaniText,
      wordByWordData: const [],
      additionalTranslations: translations,
    );
  }

  Future<List<AyahEntity>> _mapAyahsWithUthmaniText(
    List<AyahDatabaseTableData> ayahs,
  ) async {
    if (ayahs.isEmpty) return [];

    final database = await _databaseService.getDatabaseAsync();
    final uthmaniTexts = await database.getUthmaniTextsForAyahs(ayahs);

    final List<({int surahId, int ayahId})> ayahKeys = ayahs
        .map((a) => (surahId: a.surahId, ayahId: a.ayahId))
        .toList();
    final translationsMap = await _translationLoader
        .getTranslationsForAyahsBatch(ayahKeys);

    return ayahs.map((ayah) {
      final key = '${ayah.surahId}_${ayah.ayahId}';
      final uthmaniText = uthmaniTexts[key] ?? '';
      final translations = translationsMap[key] ?? [];

      return AyahMapper.fromDatabaseData(
        ayah,
        uthmaniText: uthmaniText,
        wordByWordData: const [],
        additionalTranslations: translations,
      );
    }).toList();
  }

  Future<List<WordByWordEntity>> getWordsForAyah({
    required int surahId,
    required int ayahId,
    bool useUthmani = true,
    String language = 'English',
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    final data = await database.getWordsByAyah(
      surahId: surahId,
      ayahId: ayahId,
    );

    return WordByWordMapper.fromDatabaseDataList(
      data,
      useUthmani: useUthmani,
      language: language,
    );
  }

  Future<List<TranslationData>> getTranslationsForAyah({
    required int surahId,
    required int ayahId,
  }) async {
    return _translationLoader.getTranslationsForAyah(
      surahId: surahId,
      ayahId: ayahId,
    );
  }

  Future<Map<String, List<TranslationData>>> getTranslationsForAyahsBatch(
    List<({int surahId, int ayahId})> ayahs,
  ) async {
    return _translationLoader.getTranslationsForAyahsBatch(ayahs);
  }

  Future<Map<String, List<WordByWordEntity>>> getWordsByAyahsBatch(
    List<AyahDatabaseTableData> ayahs, {
    bool useUthmani = true,
    String language = 'English',
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    final wordsByAyah = await database.getWordsByAyahs(ayahs);
    final Map<String, List<WordByWordEntity>> result = {};

    for (final entry in wordsByAyah.entries) {
      result[entry.key] = WordByWordMapper.fromDatabaseDataList(
        entry.value,
        useUthmani: useUthmani,
        language: language,
      );
    }

    return result;
  }
}
