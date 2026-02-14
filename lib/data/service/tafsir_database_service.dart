import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'tafsir_database_service.g.dart';

/// Tafsir schema type
enum TafsirSchemaType {
  /// Common schema with ayah_id column (one tafsir per ayah)
  common,

  /// Unique/Range schema with start/end columns (tafsir for ayah ranges)
  range,

  /// Unknown schema type
  unknown,
}

/// Database table for tafsir content (common schema with ayah_id)
@DataClassName('TafsirEntry')
class TafsirEntries extends Table {
  IntColumn get id => integer().nullable()();
  IntColumn get suraId => integer().named('sura_id').nullable()();
  IntColumn get ayahId => integer().named('ayah_id').nullable()();
  TextColumn get tafsirText => text().named('tafsir_text').nullable()();

  @override
  String get tableName => 'verses';
}

/// Database for reading individual tafsir files
/// Supports both common (ayah_id) and range (start/end) schemas
/// Note: Range schema uses raw SQL since both schemas share the same table name
@DriftDatabase(tables: [TafsirEntries])
class TafsirDatabase extends _$TafsirDatabase {
  final String fileName;

  /// Cached schema type for this database
  TafsirSchemaType? _schemaType;

  TafsirDatabase(this.fileName) : super(_openConnection(fileName));

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection(String fileName) {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(path.join(dbFolder.path, 'tafsir', '$fileName.db'));
      return NativeDatabase(file);
    });
  }

  /// Detect the schema type of this database by checking column existence
  Future<TafsirSchemaType> _detectSchemaType() async {
    if (_schemaType != null) return _schemaType!;

    try {
      // Try to query with ayah_id column (common schema)
      final result = await customSelect(
        'SELECT ayah_id FROM verses LIMIT 1',
      ).get();
      if (result.isNotEmpty) {
        _schemaType = TafsirSchemaType.common;
        return _schemaType!;
      }
    } catch (e) {
      // ayah_id column doesn't exist, try range schema
    }

    try {
      // Try to query with start/end columns (range schema)
      final result = await customSelect(
        'SELECT start, end FROM verses LIMIT 1',
      ).get();
      if (result.isNotEmpty) {
        _schemaType = TafsirSchemaType.range;
        return _schemaType!;
      }
    } catch (e) {
      // Neither schema detected
    }

    _schemaType = TafsirSchemaType.unknown;
    return _schemaType!;
  }

  /// Get tafsir text for a specific ayah (auto-detects schema)
  Future<String?> getTafsir({required int surahId, required int ayahId}) async {
    try {
      final schemaType = await _detectSchemaType();

      switch (schemaType) {
        case TafsirSchemaType.common:
          return await _getTafsirCommon(surahId: surahId, ayahId: ayahId);
        case TafsirSchemaType.range:
          return await _getTafsirRange(surahId: surahId, ayahId: ayahId);
        case TafsirSchemaType.unknown:
          // Try both methods as fallback
          final commonResult = await _getTafsirCommon(
            surahId: surahId,
            ayahId: ayahId,
          );
          if (commonResult != null) return commonResult;
          return await _getTafsirRange(surahId: surahId, ayahId: ayahId);
      }
    } catch (e) {
      return null;
    }
  }

  /// Get tafsir using common schema (ayah_id column)
  Future<String?> _getTafsirCommon({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      final result =
          await (select(tafsirEntries)..where(
                (t) => t.suraId.equals(surahId) & t.ayahId.equals(ayahId),
              ))
              .getSingleOrNull();
      return result?.tafsirText;
    } catch (e) {
      return null;
    }
  }

  /// Get tafsir using range schema (start/end columns)
  /// Finds entry where ayahId is between start and end
  Future<String?> _getTafsirRange({
    required int surahId,
    required int ayahId,
  }) async {
    try {
      // Use raw SQL to find tafsir where ayahId falls within start-end range
      final result = await customSelect(
        '''
        SELECT tafsir_text FROM verses
        WHERE sura_id = ? AND start <= ? AND end >= ?
        LIMIT 1
        ''',
        variables: [
          Variable.withInt(surahId),
          Variable.withInt(ayahId),
          Variable.withInt(ayahId),
        ],
      ).getSingleOrNull();

      return result?.read<String?>('tafsir_text');
    } catch (e) {
      return null;
    }
  }

  /// Get all tafsir entries for a surah (auto-detects schema)
  Future<Map<int, String?>> getTafsirForSurah(int surahId) async {
    try {
      final schemaType = await _detectSchemaType();

      switch (schemaType) {
        case TafsirSchemaType.common:
          return await _getTafsirForSurahCommon(surahId);
        case TafsirSchemaType.range:
          return await _getTafsirForSurahRange(surahId);
        case TafsirSchemaType.unknown:
          // Try common first, then range
          final commonResult = await _getTafsirForSurahCommon(surahId);
          if (commonResult.isNotEmpty) return commonResult;
          return await _getTafsirForSurahRange(surahId);
      }
    } catch (e) {
      return {};
    }
  }

  /// Get all tafsir for surah using common schema
  Future<Map<int, String?>> _getTafsirForSurahCommon(int surahId) async {
    try {
      final results =
          await (select(tafsirEntries)
                ..where((t) => t.suraId.equals(surahId))
                ..orderBy([(t) => OrderingTerm(expression: t.ayahId)]))
              .get();

      return Map.fromEntries(
        results
            .where((r) => r.ayahId != null)
            .map((r) => MapEntry(r.ayahId!, r.tafsirText)),
      );
    } catch (e) {
      return {};
    }
  }

  /// Get all tafsir for surah using range schema
  /// Expands ranges into individual ayah entries
  Future<Map<int, String?>> _getTafsirForSurahRange(int surahId) async {
    try {
      final results = await customSelect(
        '''
        SELECT start, end, tafsir_text FROM verses
        WHERE sura_id = ?
        ORDER BY start
        ''',
        variables: [Variable.withInt(surahId)],
      ).get();

      final Map<int, String?> tafsirMap = {};

      for (final row in results) {
        final int? start = row.read<int?>('start');
        final int? end = row.read<int?>('end');
        final String? text = row.read<String?>('tafsir_text');

        if (start != null && end != null) {
          // Expand range into individual ayah entries
          for (int ayahId = start; ayahId <= end; ayahId++) {
            tafsirMap[ayahId] = text;
          }
        }
      }

      return tafsirMap;
    } catch (e) {
      return {};
    }
  }

  static Future<String> getDatabaseFilePath(String fileName) async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return path.join(dbFolder.path, 'tafsir', '$fileName.db');
  }

  static Future<bool> tafsirExists(String fileName) async {
    final filePath = await getDatabaseFilePath(fileName);
    return File(filePath).exists();
  }

  static Future<void> deleteTafsir(String fileName) async {
    final filePath = await getDatabaseFilePath(fileName);
    final file = File(filePath);
    if (await file.exists()) {
      try {
        await file.delete();
      } catch (e) {
        // Handle race conditions where file might be deleted between exists() and delete()
      }
    }
  }
}

/// Service for managing tafsir databases and selected sources
class TafsirDatabaseService {
  TafsirDatabaseService({LocalCacheService? localCacheService})
    : _localCacheService = localCacheService ?? LocalCacheService() {
    // Suppress drift warning about multiple databases in debug mode
    // This warning commonly occurs during hot reload and is expected behavior
    if (kDebugMode && !_debugWarningsSuppressed) {
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
      _debugWarningsSuppressed = true;
    }
  }

  final LocalCacheService _localCacheService;

  // Flag to ensure we only suppress warnings once
  static bool _debugWarningsSuppressed = false;

  // Static cache of open database connections to prevent duplicates
  // across hot reloads and multiple service instances
  static final Map<String, TafsirDatabase> _databaseCache = {};

  // Lock to prevent race conditions when creating databases
  static final Map<String, Future<TafsirDatabase>> _pendingDatabases = {};

  /// Get tafsir text for a specific ayah from a specific tafsir source
  Future<String?> getTafsirText({
    required int surahId,
    required int ayahId,
    required String tafsirId,
  }) async {
    try {
      // Check if tafsir database exists
      final bool exists = await TafsirDatabase.tafsirExists(tafsirId);

      if (!exists) {
        return null;
      }

      // Get or create database connection
      final TafsirDatabase db = await _getDatabase(tafsirId);

      final result = await db.getTafsir(surahId: surahId, ayahId: ayahId);

      return result;
    } catch (e) {
      return null;
    }
  }

  /// Get all tafsir text for a surah
  Future<Map<int, String?>> getTafsirForSurah({
    required int surahId,
    required String tafsirId,
  }) async {
    try {
      final bool exists = await TafsirDatabase.tafsirExists(tafsirId);
      if (!exists) {
        return {};
      }

      final TafsirDatabase db = await _getDatabase(tafsirId);
      return await db.getTafsirForSurah(surahId);
    } catch (e) {
      return {};
    }
  }

  /// Get or create a database connection (async-safe)
  Future<TafsirDatabase> _getDatabase(String tafsirId) async {
    // Return cached database if available
    final cachedDb = _databaseCache[tafsirId];
    if (cachedDb != null) {
      return cachedDb;
    }

    // Wait for pending creation if another call is already creating this database
    final pendingFuture = _pendingDatabases[tafsirId];
    if (pendingFuture != null) {
      return pendingFuture;
    }

    // Create a completer to handle async locking
    final completer = Completer<TafsirDatabase>();
    _pendingDatabases[tafsirId] = completer.future;

    try {
      // Double-check cache after registering as pending (handles edge cases)
      final existingDb = _databaseCache[tafsirId];
      if (existingDb != null) {
        completer.complete(existingDb);
        return existingDb;
      }

      // Create the database
      final db = TafsirDatabase(tafsirId);
      _databaseCache[tafsirId] = db;
      completer.complete(db);
      return db;
    } catch (e) {
      completer.completeError(e);
      rethrow;
    } finally {
      _pendingDatabases.remove(tafsirId);
    }
  }

  /// Close a database connection
  Future<void> closeDatabase(String tafsirId) async {
    final TafsirDatabase? db = _databaseCache.remove(tafsirId);
    await db?.close();
  }

  /// Close all database connections
  Future<void> closeAllDatabases() async {
    for (final TafsirDatabase db in _databaseCache.values) {
      await db.close();
    }
    _databaseCache.clear();
  }

  /// Check if a tafsir database file exists
  Future<bool> tafsirExists(String tafsirId) async {
    return TafsirDatabase.tafsirExists(tafsirId);
  }

  /// Delete a tafsir database file
  Future<void> deleteTafsir(String tafsirId) async {
    await closeDatabase(tafsirId);
    await TafsirDatabase.deleteTafsir(tafsirId);
  }

  // ==================== Selected Tafsir Sources Management ====================

  static const String _selectedTafsirsKey = 'selected_tafsir_sources';
  static const String _selectedTabIndexKey = 'selected_tafsir_tab_index';
  static const String _availableTafsirsKey = 'available_tafsir_sources';

  /// Get saved selected tafsir sources from LocalCacheService
  Future<List<TafsirSourceModel>> getSelectedTafsirSources() async {
    try {
      final String? jsonString = _localCacheService.getData<String>(
        key: _selectedTafsirsKey,
      );

      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      final sources = jsonList
          .map(
            (item) => TafsirSourceModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();

      return sources;
    } catch (e) {
      return [];
    }
  }

  /// Save selected tafsir sources to LocalCacheService
  Future<void> saveSelectedTafsirSources(
    List<TafsirSourceModel> sources,
  ) async {
    try {
      final String jsonString = json.encode(
        sources.map((s) => s.toJson()).toList(),
      );
      await _localCacheService.saveData<String>(
        key: _selectedTafsirsKey,
        value: jsonString,
      );
    } catch (e) {
      // Silently fail
    }
  }

  /// Get saved tab index
  Future<int> getSelectedTabIndex() async {
    try {
      return _localCacheService.getData<int>(key: _selectedTabIndexKey) ?? 0;
    } catch (e) {
      return 0;
    }
  }

  /// Save selected tab index
  Future<void> saveSelectedTabIndex(int index) async {
    try {
      await _localCacheService.saveData<int>(
        key: _selectedTabIndexKey,
        value: index,
      );
    } catch (e) {
      // Silently fail
    }
  }

  // ==================== Available/Downloaded Tafsir Management ====================

  /// Get list of available (downloaded) tafsir file names
  Future<List<String>> getAvailableTafsirs() async {
    try {
      final String? jsonString = _localCacheService.getData<String>(
        key: _availableTafsirsKey,
      );

      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList.cast<String>();
    } catch (e) {
      return [];
    }
  }

  /// Save list of available (downloaded) tafsir file names
  Future<void> saveAvailableTafsirs(List<String> fileNames) async {
    try {
      final String jsonString = json.encode(fileNames);
      await _localCacheService.saveData<String>(
        key: _availableTafsirsKey,
        value: jsonString,
      );
    } catch (e) {
      // Silently fail
    }
  }

  /// Add a tafsir to the available list
  Future<void> addToAvailableTafsirs(String fileName) async {
    final List<String> available = await getAvailableTafsirs();
    if (!available.contains(fileName)) {
      available.add(fileName);
      await saveAvailableTafsirs(available);
    }
  }

  /// Remove a tafsir from the available list
  Future<void> removeFromAvailableTafsirs(String fileName) async {
    final List<String> available = await getAvailableTafsirs();
    available.remove(fileName);
    await saveAvailableTafsirs(available);
  }

  /// Get the database file path for a tafsir
  Future<String> getDatabaseFilePath(String fileName) async {
    return TafsirDatabase.getDatabaseFilePath(fileName);
  }

  /// Validate that a downloaded tafsir database is valid (minimum size check)
  Future<bool> isValidTafsirDatabase(String fileName) async {
    try {
      final String filePath = await getDatabaseFilePath(fileName);
      final File file = File(filePath);
      if (!await file.exists()) {
        return false;
      }
      final int fileSize = await file.length();
      // Minimum 50KB for a valid tafsir database
      return fileSize > 50000;
    } catch (e) {
      return false;
    }
  }
}
