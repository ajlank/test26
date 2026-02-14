import 'package:drift/drift.dart';

import '../../../../../data/service/database/database_service.dart';
import '../../../../../data/service/database/quran_database_service.dart';

/// Local data source for executing Quran search queries against the database.
///
/// This class acts as a bridge between the repository layer and the underlying
/// Drift database, executing raw SQL queries and mapping results to database
/// table data objects.
class SearchLocalDataSource {
  final QuranDatabaseService _databaseService;

  SearchLocalDataSource(this._databaseService);

  /// Searches for ayahs in a translation column.
  ///
  /// [whereCondition] - The SQL WHERE clause (without the WHERE keyword)
  /// [args] - The list of arguments to bind to the WHERE clause placeholders
  /// [translationColumn] - The column to search in ('tr_en' or 'tr_bn')
  ///
  /// Returns a list of [AyahDatabaseTableData] matching the search criteria,
  /// ordered by surah_id and ayah_id.
  Future<List<AyahDatabaseTableData>> searchInTranslation({
    required String whereCondition,
    required List<String> args,
    required String translationColumn,
  }) async {
    final database = await _databaseService.getDatabaseAsync();

    // Validate the column name to prevent SQL injection
    final validColumns = ['tr_en', 'tr_bn'];
    if (!validColumns.contains(translationColumn)) {
      throw ArgumentError(
        'Invalid translation column: $translationColumn. '
        'Must be one of: ${validColumns.join(", ")}',
      );
    }

    final query =
        '''
      SELECT * FROM ayah_database_table
      WHERE $whereCondition
      ORDER BY surah_id ASC, ayah_id ASC
    ''';

    try {
      final results = await database
          .customSelect(
            query,
            variables: args.map((arg) => Variable<String>(arg)).toList(),
            readsFrom: {database.ayahDatabaseTable},
          )
          .get();

      return results.map((row) => _mapRowToAyahData(row)).toList();
    } catch (e) {
      // Return empty list on error to prevent crashes
      return [];
    }
  }

  /// Searches for ayahs in the Arabic text (clean column).
  ///
  /// [whereCondition] - The SQL WHERE clause (without the WHERE keyword)
  /// [args] - The list of arguments to bind to the WHERE clause placeholders
  ///
  /// Returns a list of [AyahDatabaseTableData] matching the search criteria,
  /// ordered by surah_id and ayah_id.
  Future<List<AyahDatabaseTableData>> searchInArabic({
    required String whereCondition,
    required List<String> args,
  }) async {
    final database = await _databaseService.getDatabaseAsync();

    final query =
        '''
      SELECT * FROM ayah_database_table
      WHERE $whereCondition
      ORDER BY surah_id ASC, ayah_id ASC
    ''';

    try {
      final results = await database
          .customSelect(
            query,
            variables: args.map((arg) => Variable<String>(arg)).toList(),
            readsFrom: {database.ayahDatabaseTable},
          )
          .get();

      return results.map((row) => _mapRowToAyahData(row)).toList();
    } catch (e) {
      // Return empty list on error to prevent crashes
      return [];
    }
  }

  /// Searches for ayahs in both English and Bengali translations.
  ///
  /// This method searches in both translation columns and returns results
  /// where the match is found in either column. Useful when user wants to
  /// search across all translations.
  ///
  /// [whereConditionEn] - The SQL WHERE clause for English translation
  /// [whereConditionBn] - The SQL WHERE clause for Bengali translation
  /// [argsEn] - Arguments for the English translation condition
  /// [argsBn] - Arguments for the Bengali translation condition
  ///
  /// Returns a deduplicated list of [AyahDatabaseTableData] matching
  /// either condition, ordered by surah_id and ayah_id.
  Future<List<AyahDatabaseTableData>> searchInAllTranslations({
    required String whereConditionEn,
    required String whereConditionBn,
    required List<String> argsEn,
    required List<String> argsBn,
  }) async {
    final database = await _databaseService.getDatabaseAsync();

    // Combine conditions with OR to search both columns
    final query =
        '''
      SELECT * FROM ayah_database_table
      WHERE ($whereConditionEn) OR ($whereConditionBn)
      ORDER BY surah_id ASC, ayah_id ASC
    ''';

    try {
      // Combine arguments in order
      final allArgs = [...argsEn, ...argsBn];

      final results = await database
          .customSelect(
            query,
            variables: allArgs.map((arg) => Variable<String>(arg)).toList(),
            readsFrom: {database.ayahDatabaseTable},
          )
          .get();

      return results.map((row) => _mapRowToAyahData(row)).toList();
    } catch (e) {
      // Return empty list on error to prevent crashes
      return [];
    }
  }

  /// Maps a QueryRow result to [AyahDatabaseTableData].
  AyahDatabaseTableData _mapRowToAyahData(QueryRow row) {
    return AyahDatabaseTableData(
      id: row.read<int>('id'),
      surahId: row.read<int>('surah_id'),
      ayahId: row.read<int>('ayah_id'),
      juz: row.read<int>('juz'),
      hijb: row.read<String>('hijb'),
      page: row.read<int>('page'),
      clean: row.read<String>('clean'),
      trEn: row.read<String>('tr_en'),
      trBn: row.read<String>('tr_bn'),
    );
  }

  /// Gets a single ayah by surah and ayah number.
  ///
  /// Useful for fetching additional data about a search result.
  Future<AyahDatabaseTableData?> getAyah({
    required int surahId,
    required int ayahId,
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    return database.getAyah(surahId: surahId, ayahId: ayahId);
  }

  /// Gets the Arabic text for an ayah from the word-by-word table.
  ///
  /// This returns the uthmani script text reconstructed from word-by-word data.
  Future<String> getUthmaniText({
    required int surahId,
    required int ayahId,
  }) async {
    final database = await _databaseService.getDatabaseAsync();
    return database.getUthmaniTextForAyah(surahId: surahId, ayahId: ayahId);
  }
}
