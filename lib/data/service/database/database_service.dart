import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:one_ummah/data/service/database/database_loader.dart';
import 'package:one_ummah/data/service/database/tables/ayah_database_table.dart';
import 'package:one_ummah/data/service/database/tables/hizb_database_table.dart';
import 'package:one_ummah/data/service/database/tables/page_database_table.dart';
import 'package:one_ummah/data/service/database/tables/surah_database_table.dart';
import 'package:one_ummah/data/service/database/tables/word_by_word_database_table.dart';

part 'database_service.g.dart';

/// Top-level function for isolate processing of uthmani texts
/// Must be top-level for compute() to work
Map<String, String> _processUthmaniTextsInIsolate(Map<String, dynamic> params) {
  final rawData = params['rawData'] as List<Map<String, dynamic>>;
  final ayahKeys = (params['ayahKeys'] as List).cast<String>().toSet();
  final Map<String, String> result = {};

  String? currentKey;
  List<String> currentParts = [];

  for (final word in rawData) {
    final surah = word['surah'] as int;
    final ayah = word['ayah'] as int;
    final key = '${surah}_$ayah';

    if (!ayahKeys.contains(key)) continue;

    if (currentKey != key) {
      if (currentKey != null && currentParts.isNotEmpty) {
        result[currentKey] = currentParts.join(' ');
      }
      currentKey = key;
      currentParts = [];
    }

    final annotation = word['annotation'] as String?;
    if (annotation != null && annotation.isNotEmpty) {
      final text = _extractTextFromAnnotationIsolate(annotation);
      if (text.isNotEmpty) currentParts.add(text);
    }
  }

  if (currentKey != null && currentParts.isNotEmpty) {
    result[currentKey] = currentParts.join(' ');
  }

  return result;
}

/// Isolate-safe version of annotation extraction
String _extractTextFromAnnotationIsolate(String annotation) {
  final trimmed = annotation.trim();
  if (trimmed.isEmpty) return '';

  if (trimmed.startsWith('{')) {
    try {
      final Map<String, dynamic> json = jsonDecode(trimmed);
      return json['w'] as String? ?? '';
    } catch (e) {
      return trimmed;
    }
  }
  return trimmed;
}

@DriftDatabase(
  tables: [
    SurahDatabaseTable,
    HizbDatabaseTable,
    PageDatabaseTable,
    AyahDatabaseTable,
    WordByWordDatabaseTable,
  ],
)
class QuranDatabase extends _$QuranDatabase {
  QuranDatabase({QueryExecutor? queryExecutor})
    : super(queryExecutor ?? loadDatabase());

  @override
  int get schemaVersion => 2;

  Future<List<SurahDatabaseTableData>> getAllSurahs() async {
    try {
      return await (select(
        surahDatabaseTable,
      )..orderBy([(t) => OrderingTerm(expression: t.serial)])).get();
    } catch (e) {
      return [];
    }
  }

  Future<SurahDatabaseTableData?> getSurahBySerial(int serial) async {
    try {
      return await (select(
        surahDatabaseTable,
      )..where((t) => t.serial.equals(serial))).getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  Future<List<HizbDatabaseTableData>> getAllHizbs() async {
    try {
      return await select(hizbDatabaseTable).get();
    } catch (e) {
      return [];
    }
  }

  Future<List<PageDatabaseTableData>> getAllPages() async {
    try {
      return await (select(
        pageDatabaseTable,
      )..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    } catch (e) {
      return [];
    }
  }

  Future<PageDatabaseTableData?> getPageById(int pageId) async {
    try {
      return await (select(
        pageDatabaseTable,
      )..where((t) => t.id.equals(pageId))).getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  Future<List<int>> getDistinctJuzNumbers() async {
    try {
      final result = await customSelect(
        'SELECT DISTINCT juz FROM ayah_database_table ORDER BY juz',
        readsFrom: {ayahDatabaseTable},
      ).get();
      return result.map((row) => row.read<int>('juz')).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<int>> getSurahNumbersForJuz(int juzNumber) async {
    try {
      final result = await customSelect(
        'SELECT DISTINCT surah_id FROM ayah_database_table WHERE juz = ? ORDER BY surah_id',
        variables: [Variable(juzNumber)],
        readsFrom: {ayahDatabaseTable},
      ).get();
      return result.map((row) => row.read<int>('surah_id')).toList();
    } catch (e) {
      return [];
    }
  }

  Future<AyahDatabaseTableData?> getFirstAyahOfJuz(int juzNumber) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) => t.juz.equals(juzNumber))
            ..orderBy([
              (t) => OrderingTerm(expression: t.surahId),
              (t) => OrderingTerm(expression: t.ayahId),
            ])
            ..limit(1))
          .getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  Future<Map<int, List<int>>> getJuzSurahMapping() async {
    try {
      final Map<int, List<int>> mapping = {};
      for (int juz = 1; juz <= 30; juz++) {
        final surahs = await getSurahNumbersForJuz(juz);
        mapping[juz] = surahs;
      }
      return mapping;
    } catch (e) {
      return {};
    }
  }

  /// Get all ayahs for a specific surah
  Future<List<AyahDatabaseTableData>> getAyahsBySurahId(int surahId) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) => t.surahId.equals(surahId))
            ..orderBy([(t) => OrderingTerm(expression: t.ayahId)]))
          .get();
    } catch (e) {
      return [];
    }
  }

  /// Get all ayahs for a specific juz
  Future<List<AyahDatabaseTableData>> getAyahsByJuz(int juzNumber) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) => t.juz.equals(juzNumber))
            ..orderBy([
              (t) => OrderingTerm(expression: t.surahId),
              (t) => OrderingTerm(expression: t.ayahId),
            ]))
          .get();
    } catch (e) {
      return [];
    }
  }

  /// Get all ayahs for a specific page
  Future<List<AyahDatabaseTableData>> getAyahsByPage(int pageNumber) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) => t.page.equals(pageNumber))
            ..orderBy([
              (t) => OrderingTerm(expression: t.surahId),
              (t) => OrderingTerm(expression: t.ayahId),
            ]))
          .get();
    } catch (e) {
      return [];
    }
  }

  /// Get ayahs for a hizb range (start surah/ayah to end surah/ayah)
  Future<List<AyahDatabaseTableData>> getAyahsByHizbRange({
    required int startSurahId,
    required int startAyahId,
    required int endSurahId,
    required int endAyahId,
  }) async {
    try {
      final result = await customSelect(
        '''
      SELECT * FROM ayah_database_table
      WHERE (surah_id > ? OR (surah_id = ? AND ayah_id >= ?))
        AND (surah_id < ? OR (surah_id = ? AND ayah_id <= ?))
      ORDER BY surah_id, ayah_id
      ''',
        variables: [
          Variable(startSurahId),
          Variable(startSurahId),
          Variable(startAyahId),
          Variable(endSurahId),
          Variable(endSurahId),
          Variable(endAyahId),
        ],
        readsFrom: {ayahDatabaseTable},
      ).get();

      return result
          .map(
            (row) => AyahDatabaseTableData(
              id: row.read<int>('id'),
              surahId: row.read<int>('surah_id'),
              ayahId: row.read<int>('ayah_id'),
              juz: row.read<int>('juz'),
              hijb: row.read<String>('hijb'),
              page: row.read<int>('page'),
              clean: row.read<String>('clean'),
              trEn: row.read<String>('tr_en'),
              trBn: row.read<String>('tr_bn'),
            ),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get a random ayah from the database
  /// Used for Daily Ayah feature
  Future<AyahDatabaseTableData?> getRandomAyah() async {
    try {
      return await (select(ayahDatabaseTable)
            ..orderBy([
              (t) =>
                  OrderingTerm(expression: const CustomExpression('RANDOM()')),
            ])
            ..limit(1))
          .getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  /// Get a specific ayah by surah and ayah number
  Future<AyahDatabaseTableData?> getAyah({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) => t.surahId.equals(surahId) & t.ayahId.equals(ayahId)))
          .getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  /// Get a random ayah with translation length filter
  Future<AyahDatabaseTableData?> getRandomAyahWithMaxLength({
    int maxTranslationLength = 150,
  }) async {
    try {
      return await (select(ayahDatabaseTable)
            ..where((t) =>
                t.trEn.isNotNull() &
                t.trEn.length.isSmallerOrEqualValue(maxTranslationLength))
            ..orderBy([
              (t) => OrderingTerm(expression: const CustomExpression('RANDOM()')),
            ])
            ..limit(1))
          .getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  /// Get surah by ID (serial number)
  Future<SurahDatabaseTableData?> getSurahById(int surahId) async {
    try {
      return await (select(surahDatabaseTable)
            ..where((t) => t.serial.equals(surahId)))
          .getSingleOrNull();
    } catch (e) {
      return null;
    }
  }

  /// Get words for a specific ayah from word_by_word table
  Future<List<WordByWordDatabaseTableData>> getWordsByAyah({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      return await (select(wordByWordDatabaseTable)
            ..where((t) => t.surah.equals(surahId) & t.ayah.equals(ayahId))
            ..orderBy([(t) => OrderingTerm(expression: t.word)]))
          .get();
    } catch (e) {
      return [];
    }
  }

  /// Get uthmani text for a specific ayah by concatenating word-by-word data
  Future<String> getUthmaniTextForAyah({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      final words = await getWordsByAyah(surahId: surahId, ayahId: ayahId);
      if (words.isEmpty) return '';

      final List<String> textParts = [];
      for (final word in words) {
        final annotation = word.uthmaniAnnotation;
        if (annotation == null || annotation.isEmpty) continue;

        // Extract text from annotation (could be plain text or JSON)
        final text = _extractTextFromAnnotation(annotation);
        if (text.isNotEmpty) {
          textParts.add(text);
        }
      }

      return textParts.join(' ');
    } catch (e) {
      return '';
    }
  }

  /// Extracts the word text from an annotation (handles both plain text and JSON format)
  String _extractTextFromAnnotation(String annotation) {
    final trimmed = annotation.trim();
    if (trimmed.isEmpty) return '';

    // Check if it's JSON format {"w":"...","p":[...]}
    if (trimmed.startsWith('{')) {
      try {
        final Map<String, dynamic> json = jsonDecode(trimmed);
        return json['w'] as String? ?? '';
      } catch (e) {
        // If JSON parsing fails, return the original text
        return trimmed;
      }
    }

    // Plain text format
    return trimmed;
  }

  /// PERFORMANCE OPTIMIZED: Batch get uthmani texts for multiple ayahs
  /// Uses isolate for heavy JSON parsing to avoid main thread blocking
  Future<Map<String, String>> getUthmaniTextsForAyahs(
    List<AyahDatabaseTableData> ayahs,
  ) async {
    if (ayahs.isEmpty) return {};

    try {
      final ayahKeys = ayahs.map((a) => '${a.surahId}_${a.ayahId}').toSet();
      final surahIds = ayahs.map((a) => a.surahId).toSet().toList();

      final placeholders = surahIds.map((_) => '?').join(',');
      final words = await customSelect(
        'SELECT surah, ayah, uthmani_annotation FROM word_by_word_database_table WHERE surah IN ($placeholders) ORDER BY surah, ayah, word',
        variables: surahIds.map((id) => Variable(id)).toList(),
        readsFrom: {wordByWordDatabaseTable},
      ).get();

      final rawData = words
          .map(
            (w) => {
              'surah': w.read<int>('surah'),
              'ayah': w.read<int>('ayah'),
              'annotation': w.read<String?>('uthmani_annotation'),
            },
          )
          .toList();

      return compute(_processUthmaniTextsInIsolate, {
        'rawData': rawData,
        'ayahKeys': ayahKeys.toList(),
      });
    } catch (e) {
      return {};
    }
  }

  /// PERFORMANCE OPTIMIZED: Batch get words for multiple ayahs
  Future<Map<String, List<WordByWordDatabaseTableData>>> getWordsByAyahs(
    List<AyahDatabaseTableData> ayahs,
  ) async {
    if (ayahs.isEmpty) return {};

    try {
      final surahIds = ayahs.map((a) => a.surahId).toSet().toList();
      final ayahKeys = ayahs.map((a) => '${a.surahId}_${a.ayahId}').toSet();

      final words =
          await (select(wordByWordDatabaseTable)
                ..where((t) => t.surah.isIn(surahIds))
                ..orderBy([
                  (t) => OrderingTerm(expression: t.surah),
                  (t) => OrderingTerm(expression: t.ayah),
                  (t) => OrderingTerm(expression: t.word),
                ]))
              .get();

      final Map<String, List<WordByWordDatabaseTableData>> result = {};

      for (final word in words) {
        final key = '${word.surah}_${word.ayah}';
        if (!ayahKeys.contains(key)) continue;
        result.putIfAbsent(key, () => []).add(word);
      }

      return result;
    } catch (e) {
      return {};
    }
  }
}
