import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_database_service.dart';

class TranslationData {
  final String fileName;
  final String text;
  final String name;

  const TranslationData({
    required this.fileName,
    required this.text,
    required this.name,
  });
}

class TranslationLoaderService {
  final LocalCacheService _cacheService;
  final QuranDatabaseService _quranDatabaseService;
  final Map<String, TranslationDatabase> _openDatabases = {};

  TranslationLoaderService(this._cacheService, this._quranDatabaseService);

  Future<List<TranslationData>> getTranslationsForAyah({
    required int surahId,
    required int ayahId,
  }) async {
    final selected = await _getSelectedTranslations();
    final List<TranslationData> translations = [];

    for (final fileName in selected) {
      try {
        String? text;
        if (fileName == 'en_sahih' || fileName == 'bn_bayaan') {
          text = await _getBuiltInTranslation(fileName, surahId, ayahId);
        } else {
          text = await _getTranslationText(
            fileName: fileName,
            surahId: surahId,
            ayahId: ayahId,
          );
        }

        if (text != null && text.isNotEmpty) {
          translations.add(
            TranslationData(
              fileName: fileName,
              text: text,
              name: _formatTranslationName(fileName),
            ),
          );
        }
      } catch (e) {
        continue;
      }
    }

    return translations;
  }

  Future<Map<String, List<TranslationData>>> getTranslationsForAyahsBatch(
    List<({int surahId, int ayahId})> ayahs,
  ) async {
    if (ayahs.isEmpty) return {};

    final selected = await _getSelectedTranslations();
    final Map<String, List<TranslationData>> result = {};

    for (final ayah in ayahs) {
      result['${ayah.surahId}_${ayah.ayahId}'] = [];
    }

    for (final fileName in selected) {
      try {
        if (fileName == 'en_sahih' || fileName == 'bn_bayaan') {
          final texts = await _getBuiltInTranslationsBatch(fileName, ayahs);
          final name = _formatTranslationName(fileName);

          for (final entry in texts.entries) {
            if (entry.value != null && result.containsKey(entry.key)) {
              result[entry.key]!.add(
                TranslationData(
                  fileName: fileName,
                  text: entry.value!,
                  name: name,
                ),
              );
            }
          }
          continue;
        }

        final exists = await TranslationDatabase.translationExists(fileName);
        if (!exists) {
          await _removeFromSelected(fileName);
          continue;
        }

        if (!_openDatabases.containsKey(fileName)) {
          _openDatabases[fileName] = TranslationDatabase(fileName);
        }

        final db = _openDatabases[fileName]!;
        final texts = await db.getTranslationsForAyahsBatch(ayahs);
        final name = _formatTranslationName(fileName);

        for (final entry in texts.entries) {
          if (entry.value != null && result.containsKey(entry.key)) {
            result[entry.key]!.add(
              TranslationData(
                fileName: fileName,
                text: entry.value!,
                name: name,
              ),
            );
          }
        }
      } catch (e) {
        continue;
      }
    }

    return result;
  }

  String _formatTranslationName(String fileName) {
    if (fileName == 'en_sahih') return 'Sahih International';
    if (fileName == 'bn_bayaan') return 'Bayaan Foundation';

    final parts = fileName.split('_');
    return parts
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }

  Future<String?> _getBuiltInTranslation(
    String fileName,
    int surahId,
    int ayahId,
  ) async {
    final db = await _quranDatabaseService.getDatabaseAsync();
    final ayah = await db.getAyah(surahId: surahId, ayahId: ayahId);
    if (ayah == null) return null;

    return fileName == 'en_sahih' ? ayah.trEn : ayah.trBn;
  }

  Future<Map<String, String?>> _getBuiltInTranslationsBatch(
    String fileName,
    List<({int surahId, int ayahId})> ayahs,
  ) async {
    final db = await _quranDatabaseService.getDatabaseAsync();
    final Map<String, String?> result = {};

    final surahIds = ayahs.map((a) => a.surahId).toSet().toList();

    for (final surahId in surahIds) {
      final ayahData = await db.getAyahsBySurahId(surahId);
      final ayahIds = ayahs
          .where((a) => a.surahId == surahId)
          .map((a) => a.ayahId)
          .toSet();

      for (final data in ayahData) {
        if (ayahIds.contains(data.ayahId)) {
          result['${data.surahId}_${data.ayahId}'] = fileName == 'en_sahih'
              ? data.trEn
              : data.trBn;
        }
      }
    }

    return result;
  }

  Future<String?> _getTranslationText({
    required String fileName,
    required int surahId,
    required int ayahId,
  }) async {
    final exists = await TranslationDatabase.translationExists(fileName);

    if (!exists) {
      await _removeFromSelected(fileName);
      return null;
    }

    if (!_openDatabases.containsKey(fileName)) {
      _openDatabases[fileName] = TranslationDatabase(fileName);
    }

    final db = _openDatabases[fileName]!;
    final text = await db.getTranslation(surahId: surahId, ayahId: ayahId);
    return text;
  }

  Future<List<String>> _getSelectedTranslations() async {
    final List<dynamic>? cached = _cacheService.getData(
      key: CacheKeys.selectedTranslations,
    );

    if (cached == null || cached.isEmpty) {
      return ['en_sahih'];
    }

    return List<String>.from(cached);
  }

  Future<void> _removeFromSelected(String fileName) async {
    final selected = await _getSelectedTranslations();
    selected.remove(fileName);
    await _cacheService.saveData(
      key: CacheKeys.selectedTranslations,
      value: selected,
    );
  }

  void dispose() {
    for (final db in _openDatabases.values) {
      db.close();
    }
    _openDatabases.clear();
  }
}
