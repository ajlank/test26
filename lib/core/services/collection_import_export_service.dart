import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';

/// Result type for import/export operations
enum CollectionOperationResult {
  success,
  cancelled,
  emptyFile,
  invalidFile,
  noData,
  error,
}

/// Service to handle import/export of all collections (Quran, Hadith, Dua)
class CollectionImportExportService {
  final LocalCacheService _cacheService;
  final UserDataDatabaseService _userDataDatabaseService;

  /// Current export format version
  static const int _formatVersion = 1;

  /// Quran collection cache keys (from QuranCollectionRepository)
  static const String _quranBookmarkFoldersKey = 'quran_bookmark_folders_v1';
  static const String _quranPinFoldersKey = 'quran_pin_folders_v1';
  static const String _quranBookmarkAssignmentsKey =
      'quran_bookmark_assignments_v1';
  static const String _quranPinAssignmentsKey = 'quran_pin_assignments_v1';

  CollectionImportExportService({
    required LocalCacheService cacheService,
    required UserDataDatabaseService userDataDatabaseService,
  }) : _cacheService = cacheService,
       _userDataDatabaseService = userDataDatabaseService;

  /// Export all collections to JSON and share as a file
  /// Returns the result of the operation
  Future<CollectionOperationResult> exportCollections() async {
    try {
      final exportData = await _gatherAllCollectionData();

      if (_isExportDataEmpty(exportData)) {
        return CollectionOperationResult.noData;
      }

      final jsonString = const JsonEncoder.withIndent('  ').convert(exportData);

      // Create a temporary file
      final directory = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'one_ummah_collections_$timestamp.json';
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(jsonString);

      // Share the file
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'One Ummah Collections Backup',
          text: 'Backup of all collections from One Ummah app',
        ),
      );

      return CollectionOperationResult.success;
    } catch (e) {
      return CollectionOperationResult.error;
    }
  }

  /// Import collections from a JSON file
  /// Returns the result of the operation
  Future<CollectionOperationResult> importCollections() async {
    try {
      // Pick a JSON file
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        return CollectionOperationResult.cancelled;
      }

      final file = result.files.first;
      String jsonString;

      if (file.bytes != null) {
        jsonString = utf8.decode(file.bytes!);
      } else if (file.path != null) {
        jsonString = await File(file.path!).readAsString();
      } else {
        return CollectionOperationResult.invalidFile;
      }

      return await importCollectionsFromJson(jsonString);
    } catch (e) {
      return CollectionOperationResult.error;
    }
  }

  /// Import collections from a JSON string
  Future<CollectionOperationResult> importCollectionsFromJson(
    String jsonString,
  ) async {
    try {
      if (jsonString.trim().isEmpty) {
        return CollectionOperationResult.emptyFile;
      }

      // Validate JSON structure
      final validationResult = _validateImportFile(jsonString);
      if (validationResult != null) {
        return validationResult;
      }

      final Map<String, dynamic> importData = jsonDecode(jsonString);
      final data = importData['data'] as Map<String, dynamic>?;

      if (data == null) {
        return CollectionOperationResult.invalidFile;
      }

      // Import each section
      await _importQuranCollections(data['quran'] as Map<String, dynamic>?);
      await _importHadithCollections(data['hadith'] as Map<String, dynamic>?);
      await _importDuaCollections(data['dua'] as Map<String, dynamic>?);

      return CollectionOperationResult.success;
    } catch (e) {
      return CollectionOperationResult.error;
    }
  }

  /// Gather all collection data for export
  Future<Map<String, dynamic>> _gatherAllCollectionData() async {
    return {
      'version': _formatVersion,
      'last_updated': DateTime.now().millisecondsSinceEpoch,
      'data': {
        'quran': await _gatherQuranCollections(),
        'hadith': await _gatherHadithCollections(),
        'dua': await _gatherDuaCollections(),
      },
    };
  }

  /// Check if export data is empty
  bool _isExportDataEmpty(Map<String, dynamic> exportData) {
    final data = exportData['data'] as Map<String, dynamic>;

    final quran = data['quran'] as Map<String, dynamic>;
    final hadith = data['hadith'] as Map<String, dynamic>;
    final dua = data['dua'] as Map<String, dynamic>;

    final quranEmpty =
        (quran['bookmark_folders'] as List).isEmpty &&
        (quran['pin_folders'] as List).isEmpty;
    final hadithEmpty =
        (hadith['bookmark_folders'] as List).isEmpty &&
        (hadith['pin_folders'] as List).isEmpty;
    final duaEmpty =
        (dua['bookmark_folders'] as List).isEmpty &&
        (dua['pin_folders'] as List).isEmpty;

    return quranEmpty && hadithEmpty && duaEmpty;
  }

  /// Validate import file structure
  CollectionOperationResult? _validateImportFile(String jsonString) {
    try {
      final Map<String, dynamic> data = jsonDecode(jsonString);

      // Check for required fields
      if (!data.containsKey('version') || !data.containsKey('data')) {
        return CollectionOperationResult.invalidFile;
      }

      final version = data['version'];
      if (version is! int || version > _formatVersion) {
        return CollectionOperationResult.invalidFile;
      }

      return null;
    } catch (e) {
      return CollectionOperationResult.invalidFile;
    }
  }

  // ============================================
  // QURAN COLLECTIONS
  // ============================================

  Future<Map<String, dynamic>> _gatherQuranCollections() async {
    // Get bookmark folders from cache
    final bookmarkFoldersRaw =
        _cacheService.getData<List<dynamic>>(key: _quranBookmarkFoldersKey) ??
        [];
    final bookmarkFolders = bookmarkFoldersRaw
        .whereType<Map>()
        .map((m) => Map<String, dynamic>.from(m))
        .toList();

    // Get pin folders from cache
    final pinFoldersRaw =
        _cacheService.getData<List<dynamic>>(key: _quranPinFoldersKey) ?? [];
    final pinFolders = pinFoldersRaw
        .whereType<Map>()
        .map((m) => Map<String, dynamic>.from(m))
        .toList();

    // Get bookmark assignments from cache
    final bookmarkAssignmentsRaw = _cacheService.getData<Object>(
      key: _quranBookmarkAssignmentsKey,
    );
    final bookmarkAssignments = _parseBookmarkAssignments(
      bookmarkAssignmentsRaw,
    );

    // Get pin assignments from cache
    final pinAssignmentsRaw = _cacheService.getData<Object>(
      key: _quranPinAssignmentsKey,
    );
    final pinAssignments = _parsePinAssignments(pinAssignmentsRaw);

    // Convert assignments to bookmarks/pins list
    final bookmarks = _convertBookmarkAssignmentsToList(bookmarkAssignments);
    final pins = _convertPinAssignmentsToList(pinAssignments);

    return {
      'bookmark_folders': bookmarkFolders,
      'bookmarks': bookmarks,
      'pin_folders': pinFolders,
      'pins': pins,
    };
  }

  Map<String, List<int>> _parseBookmarkAssignments(Object? raw) {
    if (raw is Map) {
      final result = <String, List<int>>{};
      for (final entry in raw.entries) {
        final key = entry.key;
        if (key is! String) continue;
        final value = entry.value;
        if (value is List) {
          result[key] = value.whereType<int>().toList();
        }
      }
      return result;
    }
    return <String, List<int>>{};
  }

  Map<String, int> _parsePinAssignments(Object? raw) {
    if (raw is Map) {
      final result = <String, int>{};
      for (final entry in raw.entries) {
        final key = entry.key;
        if (key is! String) continue;
        final value = entry.value;
        if (value is int) result[key] = value;
      }
      return result;
    }
    return <String, int>{};
  }

  List<Map<String, dynamic>> _convertBookmarkAssignmentsToList(
    Map<String, List<int>> assignments,
  ) {
    final List<Map<String, dynamic>> bookmarks = [];
    for (final entry in assignments.entries) {
      final parts = entry.key.split(':');
      if (parts.length == 2) {
        final surahNumber = int.tryParse(parts[0]);
        final ayahNumber = int.tryParse(parts[1]);
        if (surahNumber != null && ayahNumber != null) {
          for (final folderId in entry.value) {
            bookmarks.add({
              'surah_number': surahNumber,
              'ayah_number': ayahNumber,
              'folder_id': folderId,
            });
          }
        }
      }
    }
    return bookmarks;
  }

  List<Map<String, dynamic>> _convertPinAssignmentsToList(
    Map<String, int> assignments,
  ) {
    final List<Map<String, dynamic>> pins = [];
    for (final entry in assignments.entries) {
      final parts = entry.key.split(':');
      if (parts.length == 2) {
        final surahNumber = int.tryParse(parts[0]);
        final ayahNumber = int.tryParse(parts[1]);
        if (surahNumber != null && ayahNumber != null) {
          pins.add({
            'surah_number': surahNumber,
            'ayah_number': ayahNumber,
            'folder_id': entry.value,
          });
        }
      }
    }
    return pins;
  }

  Future<void> _importQuranCollections(Map<String, dynamic>? quranData) async {
    if (quranData == null) return;

    final bookmarkFolders =
        quranData['bookmark_folders'] as List<dynamic>? ?? [];
    final bookmarks = quranData['bookmarks'] as List<dynamic>? ?? [];
    final pinFolders = quranData['pin_folders'] as List<dynamic>? ?? [];
    final pins = quranData['pins'] as List<dynamic>? ?? [];

    // Import bookmark folders
    if (bookmarkFolders.isNotEmpty) {
      final existingFolders =
          _cacheService.getData<List<dynamic>>(key: _quranBookmarkFoldersKey) ??
          [];
      final existingFoldersList = existingFolders.whereType<Map>().toList();
      final existingIds = existingFoldersList.map((f) => f['id']).toSet();

      final foldersToAdd = bookmarkFolders
          .whereType<Map>()
          .where((f) => !existingIds.contains(f['id']))
          .toList();
      final mergedFolders = [...existingFoldersList, ...foldersToAdd];
      await _cacheService.saveData(
        key: _quranBookmarkFoldersKey,
        value: mergedFolders,
      );
    }

    // Import bookmarks (assignments)
    if (bookmarks.isNotEmpty) {
      final existingAssignments = _parseBookmarkAssignments(
        _cacheService.getData<Object>(key: _quranBookmarkAssignmentsKey),
      );

      for (final bookmark in bookmarks.whereType<Map>()) {
        final surahNumber = bookmark['surah_number'] as int?;
        final ayahNumber = bookmark['ayah_number'] as int?;
        final folderId = bookmark['folder_id'] as int?;

        if (surahNumber != null && ayahNumber != null && folderId != null) {
          final key = '$surahNumber:$ayahNumber';
          existingAssignments[key] ??= [];
          if (!existingAssignments[key]!.contains(folderId)) {
            existingAssignments[key]!.add(folderId);
          }
        }
      }

      await _cacheService.saveData(
        key: _quranBookmarkAssignmentsKey,
        value: existingAssignments,
      );
    }

    // Import pin folders
    if (pinFolders.isNotEmpty) {
      final existingFolders =
          _cacheService.getData<List<dynamic>>(key: _quranPinFoldersKey) ?? [];
      final existingFoldersList = existingFolders.whereType<Map>().toList();
      final existingIds = existingFoldersList.map((f) => f['id']).toSet();

      final foldersToAdd = pinFolders
          .whereType<Map>()
          .where((f) => !existingIds.contains(f['id']))
          .toList();
      final mergedFolders = [...existingFoldersList, ...foldersToAdd];
      await _cacheService.saveData(
        key: _quranPinFoldersKey,
        value: mergedFolders,
      );
    }

    // Import pins (assignments)
    if (pins.isNotEmpty) {
      final existingAssignments = _parsePinAssignments(
        _cacheService.getData<Object>(key: _quranPinAssignmentsKey),
      );

      for (final pin in pins.whereType<Map>()) {
        final surahNumber = pin['surah_number'] as int?;
        final ayahNumber = pin['ayah_number'] as int?;
        final folderId = pin['folder_id'] as int?;

        if (surahNumber != null && ayahNumber != null && folderId != null) {
          final key = '$surahNumber:$ayahNumber';
          // Pin assignments are one-to-one, so overwrite if exists
          existingAssignments[key] = folderId;
        }
      }

      await _cacheService.saveData(
        key: _quranPinAssignmentsKey,
        value: existingAssignments,
      );
    }
  }

  // ============================================
  // HADITH COLLECTIONS
  // ============================================

  Future<Map<String, dynamic>> _gatherHadithCollections() async {
    final db = _userDataDatabaseService.database;

    // Get bookmark folders
    final bookmarkFoldersData = await db.select(db.hadithBookmarkFolders).get();
    final bookmarkFolders = bookmarkFoldersData
        .map(
          (f) => {
            'id': f.id,
            'name': f.name,
            'color_value': f.colorValue,
            'created_at': f.createdAt.toIso8601String(),
            'updated_at': f.updatedAt.toIso8601String(),
          },
        )
        .toList();

    // Get bookmarks
    final bookmarksData = await db.select(db.hadithBookmarks).get();
    final bookmarks = bookmarksData
        .map(
          (b) => {
            'id': b.id,
            'hadith_id': b.hadithId,
            'book_name': b.bookName,
            'chapter_id': b.chapterId,
            'folder_id': b.folderId,
            'created_at': b.createdAt.toIso8601String(),
          },
        )
        .toList();

    // Get pin folders
    final pinFoldersData = await db.select(db.hadithPinFolders).get();
    final pinFolders = pinFoldersData
        .map(
          (f) => {
            'id': f.id,
            'name': f.name,
            'color_value': f.colorValue,
            'created_at': f.createdAt.toIso8601String(),
            'updated_at': f.updatedAt.toIso8601String(),
          },
        )
        .toList();

    // Get pins
    final pinsData = await db.select(db.hadithPins).get();
    final pins = pinsData
        .map(
          (p) => {
            'id': p.id,
            'hadith_id': p.hadithId,
            'book_name': p.bookName,
            'chapter_id': p.chapterId,
            'folder_id': p.folderId,
            'created_at': p.createdAt.toIso8601String(),
          },
        )
        .toList();

    return {
      'bookmark_folders': bookmarkFolders,
      'bookmarks': bookmarks,
      'pin_folders': pinFolders,
      'pins': pins,
    };
  }

  Future<void> _importHadithCollections(
    Map<String, dynamic>? hadithData,
  ) async {
    if (hadithData == null) return;

    final db = _userDataDatabaseService.database;

    final bookmarkFolders =
        hadithData['bookmark_folders'] as List<dynamic>? ?? [];
    final bookmarks = hadithData['bookmarks'] as List<dynamic>? ?? [];
    final pinFolders = hadithData['pin_folders'] as List<dynamic>? ?? [];
    final pins = hadithData['pins'] as List<dynamic>? ?? [];

    // Map to track old ID -> new ID for folders
    final bookmarkFolderIdMap = <int, int>{};
    final pinFolderIdMap = <int, int>{};

    // Import bookmark folders
    for (final folderData in bookmarkFolders.whereType<Map>()) {
      final originalId = folderData['id'] as int;
      final name = folderData['name'] as String;
      final colorValue = folderData['color_value'] as int;
      final createdAt = DateTime.parse(folderData['created_at'] as String);
      final updatedAt = DateTime.parse(folderData['updated_at'] as String);

      // Check if folder with same name exists
      final existing = await (db.select(
        db.hadithBookmarkFolders,
      )..where((tbl) => tbl.name.equals(name))).getSingleOrNull();

      if (existing != null) {
        bookmarkFolderIdMap[originalId] = existing.id;
      } else {
        final newId = await db
            .into(db.hadithBookmarkFolders)
            .insert(
              HadithBookmarkFoldersCompanion.insert(
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
            );
        bookmarkFolderIdMap[originalId] = newId;
      }
    }

    // Import bookmarks
    for (final bookmarkData in bookmarks.whereType<Map>()) {
      final hadithId = bookmarkData['hadith_id'] as int;
      final bookName = bookmarkData['book_name'] as String;
      final chapterId = bookmarkData['chapter_id'] as int;
      final originalFolderId = bookmarkData['folder_id'] as int;
      final createdAt = DateTime.parse(bookmarkData['created_at'] as String);

      final newFolderId = bookmarkFolderIdMap[originalFolderId];
      if (newFolderId == null) continue;

      // Check if bookmark already exists
      final existing =
          await (db.select(db.hadithBookmarks)..where(
                (tbl) =>
                    tbl.hadithId.equals(hadithId) &
                    tbl.bookName.equals(bookName) &
                    tbl.chapterId.equals(chapterId) &
                    tbl.folderId.equals(newFolderId),
              ))
              .getSingleOrNull();

      if (existing == null) {
        await db
            .into(db.hadithBookmarks)
            .insert(
              HadithBookmarksCompanion.insert(
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: newFolderId,
                createdAt: createdAt,
              ),
            );
      }
    }

    // Import pin folders
    for (final folderData in pinFolders.whereType<Map>()) {
      final originalId = folderData['id'] as int;
      final name = folderData['name'] as String;
      final colorValue = folderData['color_value'] as int;
      final createdAt = DateTime.parse(folderData['created_at'] as String);
      final updatedAt = DateTime.parse(folderData['updated_at'] as String);

      // Check if folder with same name exists
      final existing = await (db.select(
        db.hadithPinFolders,
      )..where((tbl) => tbl.name.equals(name))).getSingleOrNull();

      if (existing != null) {
        pinFolderIdMap[originalId] = existing.id;
      } else {
        final newId = await db
            .into(db.hadithPinFolders)
            .insert(
              HadithPinFoldersCompanion.insert(
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
            );
        pinFolderIdMap[originalId] = newId;
      }
    }

    // Import pins
    for (final pinData in pins.whereType<Map>()) {
      final hadithId = pinData['hadith_id'] as int;
      final bookName = pinData['book_name'] as String;
      final chapterId = pinData['chapter_id'] as int;
      final originalFolderId = pinData['folder_id'] as int;
      final createdAt = DateTime.parse(pinData['created_at'] as String);

      final newFolderId = pinFolderIdMap[originalFolderId];
      if (newFolderId == null) continue;

      // Check if pin already exists
      final existing =
          await (db.select(db.hadithPins)..where(
                (tbl) =>
                    tbl.hadithId.equals(hadithId) &
                    tbl.bookName.equals(bookName) &
                    tbl.chapterId.equals(chapterId) &
                    tbl.folderId.equals(newFolderId),
              ))
              .getSingleOrNull();

      if (existing == null) {
        await db
            .into(db.hadithPins)
            .insert(
              HadithPinsCompanion.insert(
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: newFolderId,
                createdAt: createdAt,
              ),
            );
      }
    }
  }

  // ============================================
  // DUA COLLECTIONS
  // ============================================

  Future<Map<String, dynamic>> _gatherDuaCollections() async {
    final db = _userDataDatabaseService.database;

    // Get bookmark folders
    final bookmarkFoldersData = await db.select(db.duaBookmarkFolders).get();
    final bookmarkFolders = bookmarkFoldersData
        .map(
          (f) => {
            'id': f.id,
            'name': f.name,
            'color_value': f.colorValue,
            'created_at': f.createdAt.toIso8601String(),
            'updated_at': f.updatedAt.toIso8601String(),
          },
        )
        .toList();

    // Get bookmarks
    final bookmarksData = await db.select(db.duaBookmarks).get();
    final bookmarks = bookmarksData
        .map(
          (b) => {
            'id': b.id,
            'dua_id': b.duaId,
            'folder_id': b.folderId,
            'created_at': b.createdAt.toIso8601String(),
          },
        )
        .toList();

    // Get pin folders
    final pinFoldersData = await db.select(db.duaPinFolders).get();
    final pinFolders = pinFoldersData
        .map(
          (f) => {
            'id': f.id,
            'name': f.name,
            'color_value': f.colorValue,
            'created_at': f.createdAt.toIso8601String(),
            'updated_at': f.updatedAt.toIso8601String(),
          },
        )
        .toList();

    // Get pins
    final pinsData = await db.select(db.duaPins).get();
    final pins = pinsData
        .map(
          (p) => {
            'id': p.id,
            'dua_id': p.duaId,
            'folder_id': p.folderId,
            'created_at': p.createdAt.toIso8601String(),
          },
        )
        .toList();

    return {
      'bookmark_folders': bookmarkFolders,
      'bookmarks': bookmarks,
      'pin_folders': pinFolders,
      'pins': pins,
    };
  }

  Future<void> _importDuaCollections(Map<String, dynamic>? duaData) async {
    if (duaData == null) return;

    final db = _userDataDatabaseService.database;

    final bookmarkFolders = duaData['bookmark_folders'] as List<dynamic>? ?? [];
    final bookmarks = duaData['bookmarks'] as List<dynamic>? ?? [];
    final pinFolders = duaData['pin_folders'] as List<dynamic>? ?? [];
    final pins = duaData['pins'] as List<dynamic>? ?? [];

    // Map to track old ID -> new ID for folders
    final bookmarkFolderIdMap = <int, int>{};
    final pinFolderIdMap = <int, int>{};

    // Import bookmark folders
    for (final folderData in bookmarkFolders.whereType<Map>()) {
      final originalId = folderData['id'] as int;
      final name = folderData['name'] as String;
      final colorValue = folderData['color_value'] as int;
      final createdAt = DateTime.parse(folderData['created_at'] as String);
      final updatedAt = folderData['updated_at'] != null
          ? DateTime.parse(folderData['updated_at'] as String)
          : createdAt;

      // Check if folder with same name exists
      final existing = await (db.select(
        db.duaBookmarkFolders,
      )..where((tbl) => tbl.name.equals(name))).getSingleOrNull();

      if (existing != null) {
        bookmarkFolderIdMap[originalId] = existing.id;
      } else {
        final newId = await db
            .into(db.duaBookmarkFolders)
            .insert(
              DuaBookmarkFoldersCompanion.insert(
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
            );
        bookmarkFolderIdMap[originalId] = newId;
      }
    }

    // Import bookmarks
    for (final bookmarkData in bookmarks.whereType<Map>()) {
      final duaId = bookmarkData['dua_id'] as int;
      final originalFolderId = bookmarkData['folder_id'] as int;
      final createdAt = DateTime.parse(bookmarkData['created_at'] as String);

      final newFolderId = bookmarkFolderIdMap[originalFolderId];
      if (newFolderId == null) continue;

      // Check if bookmark already exists
      final existing =
          await (db.select(db.duaBookmarks)..where(
                (tbl) =>
                    tbl.duaId.equals(duaId) & tbl.folderId.equals(newFolderId),
              ))
              .getSingleOrNull();

      if (existing == null) {
        await db
            .into(db.duaBookmarks)
            .insert(
              DuaBookmarksCompanion.insert(
                duaId: duaId,
                folderId: newFolderId,
                createdAt: createdAt,
              ),
            );
      }
    }

    // Import pin folders
    for (final folderData in pinFolders.whereType<Map>()) {
      final originalId = folderData['id'] as int;
      final name = folderData['name'] as String;
      final colorValue = folderData['color_value'] as int;
      final createdAt = DateTime.parse(folderData['created_at'] as String);
      final updatedAt = folderData['updated_at'] != null
          ? DateTime.parse(folderData['updated_at'] as String)
          : createdAt;

      // Check if folder with same name exists
      final existing = await (db.select(
        db.duaPinFolders,
      )..where((tbl) => tbl.name.equals(name))).getSingleOrNull();

      if (existing != null) {
        pinFolderIdMap[originalId] = existing.id;
      } else {
        final newId = await db
            .into(db.duaPinFolders)
            .insert(
              DuaPinFoldersCompanion.insert(
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
            );
        pinFolderIdMap[originalId] = newId;
      }
    }

    // Import pins
    for (final pinData in pins.whereType<Map>()) {
      final duaId = pinData['dua_id'] as int;
      final originalFolderId = pinData['folder_id'] as int;
      final createdAt = DateTime.parse(pinData['created_at'] as String);

      final newFolderId = pinFolderIdMap[originalFolderId];
      if (newFolderId == null) continue;

      // Check if pin already exists
      final existing =
          await (db.select(db.duaPins)..where(
                (tbl) =>
                    tbl.duaId.equals(duaId) & tbl.folderId.equals(newFolderId),
              ))
              .getSingleOrNull();

      if (existing == null) {
        await db
            .into(db.duaPins)
            .insert(
              DuaPinsCompanion.insert(
                duaId: duaId,
                folderId: newFolderId,
                createdAt: createdAt,
              ),
            );
      }
    }
  }

  /// Get a preview of what will be exported (counts)
  Future<Map<String, Map<String, int>>> getExportPreview() async {
    final quranData = await _gatherQuranCollections();
    final hadithData = await _gatherHadithCollections();
    final duaData = await _gatherDuaCollections();

    return {
      'quran': {
        'bookmark_folders': (quranData['bookmark_folders'] as List).length,
        'bookmarks': (quranData['bookmarks'] as List).length,
        'pin_folders': (quranData['pin_folders'] as List).length,
        'pins': (quranData['pins'] as List).length,
      },
      'hadith': {
        'bookmark_folders': (hadithData['bookmark_folders'] as List).length,
        'bookmarks': (hadithData['bookmarks'] as List).length,
        'pin_folders': (hadithData['pin_folders'] as List).length,
        'pins': (hadithData['pins'] as List).length,
      },
      'dua': {
        'bookmark_folders': (duaData['bookmark_folders'] as List).length,
        'bookmarks': (duaData['bookmarks'] as List).length,
        'pin_folders': (duaData['pin_folders'] as List).length,
        'pins': (duaData['pins'] as List).length,
      },
    };
  }

  /// Export collections to JSON string (for testing or custom handling)
  Future<String> exportCollectionsToJsonString() async {
    final exportData = await _gatherAllCollectionData();
    return const JsonEncoder.withIndent('  ').convert(exportData);
  }
}
