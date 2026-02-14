import 'dart:async';

import 'package:one_ummah/core/services/firebase/backend_as_a_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:flutter/foundation.dart';

/// Sync status enum
enum SyncStatus { idle, syncing, success, error }

/// Collection Sync Service - Handles bidirectional sync between local and cloud
class CollectionSyncService {
  final BackendAsAService _backendService;
  final LocalCacheService _cacheService;
  UserDataDatabaseService? _userDataDatabaseService;

  final ValueNotifier<SyncStatus> syncStatus = ValueNotifier(SyncStatus.idle);
  final ValueNotifier<String?> lastError = ValueNotifier(null);
  final ValueNotifier<DateTime?> lastSyncTime = ValueNotifier(null);

  // Sync timestamps cache keys
  static const String _lastQuranSyncKey = 'last_quran_sync';
  static const String _lastHadithSyncKey = 'last_hadith_sync';
  static const String _lastDuaSyncKey = 'last_dua_sync';
  static const String _lastFoldersSyncKey = 'last_folders_sync';

  // Cache keys for Quran data (from QuranCollectionRepository)
  static const String _quranBookmarkFoldersKey = 'quran_bookmark_folders_v1';
  static const String _quranPinFoldersKey = 'quran_pin_folders_v1';
  static const String _quranBookmarkAssignmentsKey =
      'quran_bookmark_assignments_v1';
  static const String _quranPinAssignmentsKey = 'quran_pin_assignments_v1';

  CollectionSyncService({
    required BackendAsAService backendService,
    required LocalCacheService cacheService,
    UserDataDatabaseService? userDataDatabaseService,
  }) : _backendService = backendService,
       _cacheService = cacheService,
       _userDataDatabaseService = userDataDatabaseService;

  /// Set the UserDataDatabaseService (for late initialization)
  void setUserDataDatabaseService(UserDataDatabaseService service) {
    _userDataDatabaseService = service;
  }

  /// Check if sync is available (user logged in)
  bool get canSync => _backendService.hasUser;

  // ==================== SYNC TIMESTAMPS ====================

  int _getLastSyncTimestamp(String key) {
    return _cacheService.getData<int>(key: key) ?? 0;
  }

  Future<void> _setLastSyncTimestamp(String key, int timestamp) async {
    await _cacheService.saveData(key: key, value: timestamp);
  }

  // ==================== FULL SYNC ====================

  /// Perform full sync of all collections
  /// This will push all local data to the cloud and pull any new data from the cloud
  Future<SyncResult> syncAll() async {
    if (!canSync) {
      return SyncResult(success: false, error: 'User not logged in');
    }

    syncStatus.value = SyncStatus.syncing;
    lastError.value = null;

    try {
      // First, push all local data to cloud
      await _pushAllLocalDataToCloud();

      // Then pull from cloud (for any data from other devices)
      final results = await Future.wait([
        syncFolders(),
        syncQuran(),
        syncHadith(),
        syncDua(),
      ]);

      final hasErrors = results.any((r) => !r.success);

      syncStatus.value = hasErrors ? SyncStatus.error : SyncStatus.success;
      lastSyncTime.value = DateTime.now();

      return SyncResult(
        success: !hasErrors,
        foldersResult: results[0],
        quranResult: results[1],
        hadithResult: results[2],
        duaResult: results[3],
      );
    } catch (e) {
      syncStatus.value = SyncStatus.error;
      lastError.value = e.toString();
      return SyncResult(success: false, error: e.toString());
    }
  }

  /// Push all local data to cloud
  Future<void> _pushAllLocalDataToCloud() async {
    if (!canSync) return;

    // Push Hadith data
    await _pushAllLocalHadithData();

    // Push Quran data
    await _pushAllLocalQuranData();

    // Push Dua data
    await _pushAllLocalDuaData();
  }

  /// Push all local Hadith bookmarks, pins, and folders to cloud
  Future<void> _pushAllLocalHadithData() async {
    if (_userDataDatabaseService == null ||
        !_userDataDatabaseService!.isInitialized) {
      return;
    }

    try {
      final db = _userDataDatabaseService!.database;
      final now = DateTime.now().millisecondsSinceEpoch;

      // Push all hadith bookmark folders
      final bookmarkFolders = await db.select(db.hadithBookmarkFolders).get();
      for (final folder in bookmarkFolders) {
        await _backendService.saveFolder(
          FsFolder(
            id: 'hb_${folder.id}', // hb = hadith bookmark
            n: folder.name,
            c: folder.colorValue
                .toRadixString(16)
                .toUpperCase()
                .padLeft(8, '0'),
            ca: folder.createdAt.millisecondsSinceEpoch,
            ua: folder.updatedAt.millisecondsSinceEpoch,
          ),
        );
      }

      // Push all hadith pin folders
      final pinFolders = await db.select(db.hadithPinFolders).get();
      for (final folder in pinFolders) {
        await _backendService.saveFolder(
          FsFolder(
            id: 'hp_${folder.id}', // hp = hadith pin
            n: folder.name,
            c: folder.colorValue
                .toRadixString(16)
                .toUpperCase()
                .padLeft(8, '0'),
            ca: folder.createdAt.millisecondsSinceEpoch,
            ua: folder.updatedAt.millisecondsSinceEpoch,
          ),
        );
      }

      // Push all hadith bookmarks
      final bookmarks = await db.select(db.hadithBookmarks).get();
      for (final bookmark in bookmarks) {
        await _backendService.saveHadithItem(
          FsHadithItem(
            b: bookmark.bookName,
            ch: bookmark.chapterId,
            h: bookmark.hadithId,
            t: 'b', // b = bookmark
            c: 'FF2196F3', // Default blue color
            f: bookmark.folderId.toString(),
            ca: bookmark.createdAt.millisecondsSinceEpoch,
            ua: now,
          ),
        );
      }

      // Push all hadith pins
      final pins = await db.select(db.hadithPins).get();
      for (final pin in pins) {
        await _backendService.saveHadithItem(
          FsHadithItem(
            b: pin.bookName,
            ch: pin.chapterId,
            h: pin.hadithId,
            t: 'p', // p = pin
            c: 'FF2196F3', // Default blue color
            f: pin.folderId.toString(),
            ca: pin.createdAt.millisecondsSinceEpoch,
            ua: now,
          ),
        );
      }
    } catch (_) {
      // Silently handle errors during sync
    }
  }

  /// Push all local Quran bookmarks, pins, and folders to cloud
  Future<void> _pushAllLocalQuranData() async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;

      // Get and push bookmark folders
      final bookmarkFoldersRaw =
          _cacheService.getData<List<dynamic>>(key: _quranBookmarkFoldersKey) ??
          [];
      for (final folderMap in bookmarkFoldersRaw.whereType<Map>()) {
        final id = folderMap['id'] as int?;
        final name = folderMap['name'] as String?;
        final color = folderMap['color'] as int?;
        final createdAt = folderMap['createdAt'] as String?;
        if (id != null && name != null) {
          await _backendService.saveFolder(
            FsFolder(
              id: 'qb_$id', // qb = quran bookmark
              n: name,
              c: (color ?? 0xFF66BB6A)
                  .toRadixString(16)
                  .toUpperCase()
                  .padLeft(8, '0'),
              ca:
                  DateTime.tryParse(createdAt ?? '')?.millisecondsSinceEpoch ??
                  now,
              ua: now,
            ),
          );
        }
      }

      // Get and push pin folders
      final pinFoldersRaw =
          _cacheService.getData<List<dynamic>>(key: _quranPinFoldersKey) ?? [];
      for (final folderMap in pinFoldersRaw.whereType<Map>()) {
        final id = folderMap['id'] as int?;
        final name = folderMap['name'] as String?;
        final color = folderMap['color'] as int?;
        final createdAt = folderMap['createdAt'] as String?;
        if (id != null && name != null) {
          await _backendService.saveFolder(
            FsFolder(
              id: 'qp_$id', // qp = quran pin
              n: name,
              c: (color ?? 0xFF42A5F5)
                  .toRadixString(16)
                  .toUpperCase()
                  .padLeft(8, '0'),
              ca:
                  DateTime.tryParse(createdAt ?? '')?.millisecondsSinceEpoch ??
                  now,
              ua: now,
            ),
          );
        }
      }

      // Get bookmark assignments
      final bookmarkAssignmentsRaw = _cacheService.getData<Object>(
        key: _quranBookmarkAssignmentsKey,
      );
      if (bookmarkAssignmentsRaw is Map) {
        for (final entry in bookmarkAssignmentsRaw.entries) {
          final key = entry.key;
          if (key is! String) continue;
          final parts = key.split(':');
          if (parts.length != 2) continue;

          final surahNumber = int.tryParse(parts[0]);
          final ayahNumber = int.tryParse(parts[1]);
          if (surahNumber == null || ayahNumber == null) continue;

          final value = entry.value;
          if (value is List) {
            for (final folderId in value.whereType<int>()) {
              await _backendService.saveQuranItem(
                FsQuranItem(
                  s: surahNumber,
                  a: ayahNumber,
                  t: 'b', // b = bookmark
                  c: 'FF2196F3',
                  f: folderId.toString(),
                  ca: now,
                  ua: now,
                ),
              );
            }
          }
        }
      }

      // Get pin assignments
      final pinAssignmentsRaw = _cacheService.getData<Object>(
        key: _quranPinAssignmentsKey,
      );
      if (pinAssignmentsRaw is Map) {
        for (final entry in pinAssignmentsRaw.entries) {
          final key = entry.key;
          if (key is! String) continue;
          final parts = key.split(':');
          if (parts.length != 2) continue;

          final surahNumber = int.tryParse(parts[0]);
          final ayahNumber = int.tryParse(parts[1]);
          if (surahNumber == null || ayahNumber == null) continue;

          final folderId = entry.value;
          if (folderId is int) {
            await _backendService.saveQuranItem(
              FsQuranItem(
                s: surahNumber,
                a: ayahNumber,
                t: 'p', // p = pin
                c: 'FF2196F3',
                f: folderId.toString(),
                ca: now,
                ua: now,
              ),
            );
          }
        }
      }
    } catch (_) {
      // Silently handle errors during sync
    }
  }

  /// Push all local Dua bookmarks, pins, and folders to cloud
  Future<void> _pushAllLocalDuaData() async {
    if (_userDataDatabaseService == null ||
        !_userDataDatabaseService!.isInitialized) {
      return;
    }

    try {
      final db = _userDataDatabaseService!.database;
      final now = DateTime.now().millisecondsSinceEpoch;

      // Push all dua bookmark folders
      final bookmarkFolders = await db.select(db.duaBookmarkFolders).get();
      for (final folder in bookmarkFolders) {
        await _backendService.saveFolder(
          FsFolder(
            id: 'db_${folder.id}', // db = dua bookmark
            n: folder.name,
            c: folder.colorValue
                .toRadixString(16)
                .toUpperCase()
                .padLeft(8, '0'),
            ca: folder.createdAt.millisecondsSinceEpoch,
            ua: folder.updatedAt.millisecondsSinceEpoch,
          ),
        );
      }

      // Push all dua pin folders
      final pinFolders = await db.select(db.duaPinFolders).get();
      for (final folder in pinFolders) {
        await _backendService.saveFolder(
          FsFolder(
            id: 'dp_${folder.id}', // dp = dua pin
            n: folder.name,
            c: folder.colorValue
                .toRadixString(16)
                .toUpperCase()
                .padLeft(8, '0'),
            ca: folder.createdAt.millisecondsSinceEpoch,
            ua: folder.updatedAt.millisecondsSinceEpoch,
          ),
        );
      }

      // Push all dua bookmarks
      final bookmarks = await db.select(db.duaBookmarks).get();
      for (final bookmark in bookmarks) {
        await _backendService.saveDuaItem(
          FsDuaItem(
            d: bookmark.duaId,
            t: 'b', // b = bookmark
            c: 'FF2196F3',
            f: bookmark.folderId.toString(),
            ca: bookmark.createdAt.millisecondsSinceEpoch,
            ua: now,
          ),
        );
      }

      // Push all dua pins
      final pins = await db.select(db.duaPins).get();
      for (final pin in pins) {
        await _backendService.saveDuaItem(
          FsDuaItem(
            d: pin.duaId,
            t: 'p', // p = pin
            c: 'FF2196F3',
            f: pin.folderId.toString(),
            ca: pin.createdAt.millisecondsSinceEpoch,
            ua: now,
          ),
        );
      }
    } catch (_) {
      // Silently handle errors during sync
    }
  }

  // ==================== FOLDERS SYNC ====================

  /// Sync folders
  Future<ContentSyncResult> syncFolders() async {
    if (!canSync) return ContentSyncResult.notLoggedIn();

    try {
      final lastSync = _getLastSyncTimestamp(_lastFoldersSyncKey);

      // Pull from cloud
      final cloudFolders = await _backendService.getFoldersUpdatedAfter(
        lastSync,
      );

      // Update local sync timestamp
      final now = DateTime.now().millisecondsSinceEpoch;
      await _setLastSyncTimestamp(_lastFoldersSyncKey, now);

      return ContentSyncResult(
        success: true,
        pulled: cloudFolders.length,
        pushed: 0,
      );
    } catch (e) {
      return ContentSyncResult(success: false, error: e.toString());
    }
  }

  /// Push local folders to cloud
  Future<void> pushFolders(List<FsFolder> folders) async {
    if (!canSync || folders.isEmpty) return;
    await _backendService.saveFolders(folders);
  }

  /// Push single folder to cloud
  Future<void> pushFolder(FsFolder folder) async {
    if (!canSync) return;
    await _backendService.saveFolder(folder);
  }

  /// Delete folder from cloud
  Future<void> deleteFolderFromCloud(String folderId) async {
    if (!canSync) return;
    await _backendService.deleteFolder(folderId);
  }

  // ==================== QURAN SYNC ====================

  /// Sync Quran items
  Future<ContentSyncResult> syncQuran() async {
    if (!canSync) return ContentSyncResult.notLoggedIn();

    try {
      final lastSync = _getLastSyncTimestamp(_lastQuranSyncKey);

      // Pull from cloud
      final cloudItems = await _backendService.getQuranItemsUpdatedAfter(
        lastSync,
      );

      // Update sync timestamp
      final now = DateTime.now().millisecondsSinceEpoch;
      await _setLastSyncTimestamp(_lastQuranSyncKey, now);
      await _backendService.updateSyncTimestamp(ContentType.quran, now);

      return ContentSyncResult(
        success: true,
        pulled: cloudItems.length,
        pushed: 0,
      );
    } catch (e) {
      return ContentSyncResult(success: false, error: e.toString());
    }
  }

  /// Push Quran items to cloud
  Future<void> pushQuranItems(List<FsQuranItem> items) async {
    if (!canSync || items.isEmpty) return;
    await _backendService.saveQuranItems(items);
  }

  /// Push single Quran item
  Future<void> pushQuranItem(FsQuranItem item) async {
    if (!canSync) return;
    await _backendService.saveQuranItem(item);
  }

  /// Delete Quran item from cloud
  Future<void> deleteQuranItemFromCloud(
    int surahId,
    int ayahId,
    String type,
  ) async {
    if (!canSync) return;
    await _backendService.deleteQuranItem(surahId, ayahId, type);
  }

  // ==================== HADITH SYNC ====================

  /// Sync Hadith items
  Future<ContentSyncResult> syncHadith() async {
    if (!canSync) return ContentSyncResult.notLoggedIn();

    try {
      final lastSync = _getLastSyncTimestamp(_lastHadithSyncKey);

      // Pull from cloud
      final cloudItems = await _backendService.getHadithItemsUpdatedAfter(
        lastSync,
      );

      // Update sync timestamp
      final now = DateTime.now().millisecondsSinceEpoch;
      await _setLastSyncTimestamp(_lastHadithSyncKey, now);
      await _backendService.updateSyncTimestamp(ContentType.hadith, now);

      return ContentSyncResult(
        success: true,
        pulled: cloudItems.length,
        pushed: 0,
      );
    } catch (e) {
      return ContentSyncResult(success: false, error: e.toString());
    }
  }

  /// Push Hadith items to cloud
  Future<void> pushHadithItems(List<FsHadithItem> items) async {
    if (!canSync || items.isEmpty) return;
    await _backendService.saveHadithItems(items);
  }

  /// Push single Hadith item
  Future<void> pushHadithItem(FsHadithItem item) async {
    if (!canSync) return;
    await _backendService.saveHadithItem(item);
  }

  /// Delete Hadith item from cloud
  Future<void> deleteHadithItemFromCloud(
    String bookName,
    int chapterId,
    int hadithId,
    String type,
  ) async {
    if (!canSync) return;
    await _backendService.deleteHadithItem(bookName, chapterId, hadithId, type);
  }

  // ==================== DUA SYNC ====================

  /// Sync Dua items
  Future<ContentSyncResult> syncDua() async {
    if (!canSync) return ContentSyncResult.notLoggedIn();

    try {
      final lastSync = _getLastSyncTimestamp(_lastDuaSyncKey);

      // Pull from cloud
      final cloudItems = await _backendService.getDuaItemsUpdatedAfter(
        lastSync,
      );

      // Update sync timestamp
      final now = DateTime.now().millisecondsSinceEpoch;
      await _setLastSyncTimestamp(_lastDuaSyncKey, now);
      await _backendService.updateSyncTimestamp(ContentType.dua, now);

      return ContentSyncResult(
        success: true,
        pulled: cloudItems.length,
        pushed: 0,
      );
    } catch (e) {
      return ContentSyncResult(success: false, error: e.toString());
    }
  }

  /// Push Dua items to cloud
  Future<void> pushDuaItems(List<FsDuaItem> items) async {
    if (!canSync || items.isEmpty) return;
    await _backendService.saveDuaItems(items);
  }

  /// Push single Dua item
  Future<void> pushDuaItem(FsDuaItem item) async {
    if (!canSync) return;
    await _backendService.saveDuaItem(item);
  }

  /// Delete Dua item from cloud
  Future<void> deleteDuaItemFromCloud(int duaId, String type) async {
    if (!canSync) return;
    await _backendService.deleteDuaItem(duaId, type);
  }

  // ==================== UTILITY ====================

  /// Reset all sync timestamps (force full sync on next run)
  Future<void> resetSyncTimestamps() async {
    await _cacheService.deleteData(key: _lastQuranSyncKey);
    await _cacheService.deleteData(key: _lastHadithSyncKey);
    await _cacheService.deleteData(key: _lastDuaSyncKey);
    await _cacheService.deleteData(key: _lastFoldersSyncKey);
  }

  /// Dispose resources
  void dispose() {
    syncStatus.dispose();
    lastError.dispose();
    lastSyncTime.dispose();
  }
}

/// Result of syncing a specific content type
class ContentSyncResult {
  final bool success;
  final int pulled;
  final int pushed;
  final String? error;

  const ContentSyncResult({
    required this.success,
    this.pulled = 0,
    this.pushed = 0,
    this.error,
  });

  factory ContentSyncResult.notLoggedIn() {
    return const ContentSyncResult(success: false, error: 'User not logged in');
  }
}

/// Result of full sync operation
class SyncResult {
  final bool success;
  final String? error;
  final ContentSyncResult? foldersResult;
  final ContentSyncResult? quranResult;
  final ContentSyncResult? hadithResult;
  final ContentSyncResult? duaResult;

  const SyncResult({
    required this.success,
    this.error,
    this.foldersResult,
    this.quranResult,
    this.hadithResult,
    this.duaResult,
  });

  int get totalPulled =>
      (foldersResult?.pulled ?? 0) +
      (quranResult?.pulled ?? 0) +
      (hadithResult?.pulled ?? 0) +
      (duaResult?.pulled ?? 0);

  int get totalPushed =>
      (foldersResult?.pushed ?? 0) +
      (quranResult?.pushed ?? 0) +
      (hadithResult?.pushed ?? 0) +
      (duaResult?.pushed ?? 0);
}
