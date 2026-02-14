import 'dart:async';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/data/service/dua_database/dua_database.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/datasources/bookmark_local_data_source.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class BookmarkLocalDataSourceImpl implements BookmarkLocalDataSource {
  final DuaDatabaseService _duaDatabaseService;
  final UserDataDatabaseService _userDatabaseService;
  final CollectionSyncService? _syncService;
  bool _isInitialized = false;

  BookmarkLocalDataSourceImpl(
    this._duaDatabaseService,
    this._userDatabaseService, {
    CollectionSyncService? syncService,
  }) : _syncService = syncService;

  DuaDatabase get _duaDatabase => _duaDatabaseService.database;
  UserDataDatabase get _userDatabase => _userDatabaseService.database;

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await _userDatabaseService.initialize();
      _isInitialized = true;
      unawaited(cleanupOrphanedBookmarks());
    }
  }

  DateTime _parseDateTime(QueryRow row, String columnName) {
    try {
      final stringValue = row.readNullable<String>(columnName);
      if (stringValue != null) {
        // Handle milliseconds timestamp as string
        final millis = int.tryParse(stringValue);
        if (millis != null) {
          return DateTime.fromMillisecondsSinceEpoch(millis);
        }
        // Try parsing as ISO8601
        return DateTime.parse(stringValue);
      }

      final intValue = row.readNullable<int>(columnName);
      if (intValue != null) {
        return DateTime.fromMillisecondsSinceEpoch(intValue);
      }

      final dateTimeValue = row.readNullable<DateTime>(columnName);
      if (dateTimeValue != null) {
        return dateTimeValue;
      }
    } catch (e) {
      // Fall through to return now
    }
    return DateTime.now();
  }

  @override
  Future<List<BookmarkFolderEntity>> getBookmarkFolders() async {
    try {
      await _ensureInitialized();

      final query = '''
        SELECT bf.*, COALESCE(COUNT(b.id), 0) as bookmark_count
        FROM dua_bookmark_folders bf
        LEFT JOIN dua_bookmarks b ON bf.id = b.folder_id
        GROUP BY bf.id
        ORDER BY bf.created_at DESC
      ''';

      final result = await _userDatabase
          .customSelect(
            query,
            readsFrom: {
              _userDatabase.duaBookmarkFolders,
              _userDatabase.duaBookmarks,
            },
          )
          .get();

      return result.map((row) {
        try {
          return BookmarkFolderEntity(
            id: row.read<int>('id'),
            name: row.read<String>('name'),
            colorValue: row.read<int>('color_value'),
            bookmarkCount: row.read<int>('bookmark_count'),
            createdAt: _parseDateTime(row, 'created_at'),
          );
        } catch (e) {
          return BookmarkFolderEntity(
            id: row.readNullable<int>('id') ?? 0,
            name: row.readNullable<String>('name') ?? 'Unknown Folder',
            colorValue: row.readNullable<int>('color_value') ?? 0xFF2196F3,
            bookmarkCount: row.readNullable<int>('bookmark_count') ?? 0,
            createdAt: DateTime.now(),
          );
        }
      }).toList();
    } catch (e) {
      return const [];
    }
  }

  @override
  Future<void> createBookmarkFolder({
    required String name,
    required Color color,
  }) async {
    await _ensureInitialized();
    final now = DateTime.now();
    final colorValue = color.toARGB32();
    await _userDatabase.customStatement(
      'INSERT INTO dua_bookmark_folders (name, color_value, created_at, updated_at) VALUES (?, ?, ?, ?)',
      [
        name,
        colorValue,
        now.millisecondsSinceEpoch,
        now.millisecondsSinceEpoch,
      ],
    );

    // Get the inserted folder ID and sync to Firebase
    final result = await _userDatabase
        .customSelect('SELECT last_insert_rowid() as id')
        .getSingle();
    final id = result.read<int>('id');

    _syncService?.pushFolder(
      FsFolder(
        id: 'db_$id', // db = dua bookmark
        n: name,
        c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> updateBookmarkFolder({
    required int folderId,
    required String name,
    required Color color,
  }) async {
    final now = DateTime.now();
    final colorValue = color.toARGB32();
    await _userDatabase.customStatement(
      'UPDATE dua_bookmark_folders SET name = ?, color_value = ?, updated_at = ? WHERE id = ?',
      [name, colorValue, now.millisecondsSinceEpoch, folderId],
    );

    // Get the folder's created_at for sync
    final result = await _userDatabase
        .customSelect(
          'SELECT created_at FROM dua_bookmark_folders WHERE id = ?',
          variables: [Variable.withInt(folderId)],
        )
        .getSingleOrNull();

    final createdAt = result != null
        ? _parseDateTime(result, 'created_at')
        : now;

    _syncService?.pushFolder(
      FsFolder(
        id: 'db_$folderId', // db = dua bookmark
        n: name,
        c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: createdAt.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> deleteBookmarkFolder({required int folderId}) async {
    await _userDatabase.transaction(() async {
      // Delete bookmarks first, then folder (cascade should handle this, but explicit is safer)
      await _userDatabase.customStatement(
        'DELETE FROM dua_bookmarks WHERE folder_id = ?',
        [folderId],
      );
      await _userDatabase.customStatement(
        'DELETE FROM dua_bookmark_folders WHERE id = ?',
        [folderId],
      );
    });

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('db_$folderId');
  }

  @override
  Future<List<BookmarkEntity>> getAllBookmarks() async {
    final result = await _userDatabase
        .customSelect(
          '''SELECT b.*, bf.name as folder_name, bf.color_value
             FROM dua_bookmarks b
             LEFT JOIN dua_bookmark_folders bf ON b.folder_id = bf.id
             ORDER BY b.created_at DESC''',
          readsFrom: {
            _userDatabase.duaBookmarks,
            _userDatabase.duaBookmarkFolders,
          },
        )
        .get();

    return result.map((row) {
      final colorValue = row.readNullable<int>('color_value');
      final color = colorValue != null
          ? '#${(colorValue & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}'
          : '#4DB6AC';
      return BookmarkEntity(
        id: row.read<int>('id'),
        duaId: row.read<int>('dua_id'),
        folderId: row.read<int>('folder_id'),
        folderName: row.readNullable<String>('folder_name'),
        createdAt: _parseDateTime(row, 'created_at'),
        color: color,
      );
    }).toList();
  }

  @override
  Future<List<BookmarkEntity>> getBookmarksInFolder(int folderId) async {
    final result = await _userDatabase
        .customSelect(
          'SELECT * FROM dua_bookmarks WHERE folder_id = ? ORDER BY created_at DESC',
          variables: [Variable.withInt(folderId)],
        )
        .get();

    return result.map((row) {
      return BookmarkEntity(
        id: row.read<int>('id'),
        duaId: row.read<int>('dua_id'),
        folderId: row.read<int>('folder_id'),
        createdAt: _parseDateTime(row, 'created_at'),
      );
    }).toList();
  }

  @override
  Future<List<DuaEntity>> getDuasInFolder(
    int folderId, {
    required String languageCode,
  }) async {
    final bookmarks = await _userDatabase
        .customSelect(
          'SELECT * FROM dua_bookmarks WHERE folder_id = ? ORDER BY created_at DESC',
          variables: [Variable.withInt(folderId)],
        )
        .get();

    if (bookmarks.isEmpty) {
      return const [];
    }

    final duaIds = bookmarks.map((row) => row.read<int>('dua_id')).toList();

    final nameCol = languageCode == 'bn' ? 'name_bn' : 'name_en';
    final contentCol = languageCode == 'bn' ? 'content_bn' : 'content_en';
    final translationCol = languageCode == 'bn'
        ? 'translation_bn'
        : 'translation_en';
    final noteCol = languageCode == 'bn' ? 'note_bn' : 'note_en';
    final referenceCol = languageCode == 'bn' ? 'reference_bn' : 'reference_en';
    final transliterationCol = languageCode == 'bn'
        ? 'transliteration_bn'
        : 'transliteration';

    // Get duas from the dua database
    final result = await _duaDatabase
        .customSelect(
          '''SELECT id, groups, $nameCol as name, $contentCol as content, uthmani, indopak, clean,
         $transliterationCol as transliteration, $translationCol as translation, $noteCol as note,
         $referenceCol as reference, audio, cat_id, subcat_id
         FROM duas WHERE id IN (${duaIds.map((_) => '?').join(',')}) 
         AND $nameCol IS NOT NULL AND $nameCol != ''
         ORDER BY id''',
          variables: duaIds.map((id) => Variable.withInt(id)).toList(),
          readsFrom: {_duaDatabase.duas},
        )
        .get();

    return result.map((row) {
      // Get Arabic text (uthmani only - don't fall back to content as it's English)
      final String? arabicText = row.readNullable<String>('uthmani');

      // If no Arabic text, use content field as translation fallback
      final String? translation = row.readNullable<String>('translation');
      final String? content = row.readNullable<String>('content');

      // Use translation if available, otherwise use content as translation
      final String? effectiveTranslation =
          (translation != null && translation.isNotEmpty)
          ? translation
          : content;

      return DuaEntity(
        id: row.read<int>('id'),
        name: row.readNullable<String>('name') ?? '',
        topNote: row.readNullable<String>('groups'),
        arabicText: arabicText,
        transliteration: row.readNullable<String>('transliteration'),
        translation: effectiveTranslation,
        note: row.readNullable<String>('note'),
        reference: row.readNullable<String>('reference'),
        categoryId: row.readNullable<int>('cat_id') ?? 0,
        subcategoryId: row.readNullable<int>('subcat_id') ?? 0,
      );
    }).toList();
  }

  @override
  Future<void> addBookmark({required int duaId, required int folderId}) async {
    await _ensureInitialized();
    await _userDatabase.customStatement(
      'INSERT OR IGNORE INTO dua_bookmarks (dua_id, folder_id, created_at) VALUES (?, ?, ?)',
      [duaId, folderId, DateTime.now().millisecondsSinceEpoch],
    );
  }

  @override
  Future<void> removeBookmark({
    required int duaId,
    required int folderId,
  }) async {
    await _userDatabase.customStatement(
      'DELETE FROM dua_bookmarks WHERE dua_id = ? AND folder_id = ?',
      [duaId, folderId],
    );
  }

  @override
  Future<List<int>> getFolderIdsForDua({required int duaId}) async {
    final result = await _userDatabase
        .customSelect(
          '''
          SELECT b.folder_id
          FROM dua_bookmarks b
          INNER JOIN dua_bookmark_folders bf ON b.folder_id = bf.id
          WHERE b.dua_id = ?
          ''',
          variables: [Variable.withInt(duaId)],
          readsFrom: {
            _userDatabase.duaBookmarks,
            _userDatabase.duaBookmarkFolders,
          },
        )
        .get();

    return result.map((row) => row.read<int>('folder_id')).toList();
  }

  @override
  Future<void> batchUpdateBookmarks({
    required int duaId,
    required List<int> folderIdsToAdd,
    required List<int> folderIdsToRemove,
  }) async {
    await _ensureInitialized();

    await _userDatabase.transaction(() async {
      final now = DateTime.now().millisecondsSinceEpoch;

      // Add bookmarks to new folders
      for (final folderId in folderIdsToAdd) {
        await _userDatabase.customStatement(
          'INSERT OR IGNORE INTO dua_bookmarks (dua_id, folder_id, created_at) VALUES (?, ?, ?)',
          [duaId, folderId, now],
        );
      }

      // Remove bookmarks from folders
      if (folderIdsToRemove.isNotEmpty) {
        final placeholders = folderIdsToRemove.map((_) => '?').join(',');
        await _userDatabase.customStatement(
          'DELETE FROM dua_bookmarks WHERE dua_id = ? AND folder_id IN ($placeholders)',
          [duaId, ...folderIdsToRemove],
        );
      }
    });
  }

  @override
  Future<void> cleanupOrphanedBookmarks() async {
    await _ensureInitialized();
    await _userDatabase.customStatement('''
      DELETE FROM dua_bookmarks
      WHERE folder_id NOT IN (SELECT id FROM dua_bookmark_folders)
    ''');
  }

  @override
  Future<Map<String, dynamic>> exportBookmarksToJson() async {
    await _ensureInitialized();

    final foldersResult = await _userDatabase
        .customSelect(
          'SELECT id, name, color_value, created_at FROM dua_bookmark_folders',
          readsFrom: {_userDatabase.duaBookmarkFolders},
        )
        .get();

    final folders = foldersResult.map((row) {
      return {
        'id': row.read<int>('id'),
        'name': row.read<String>('name'),
        'color_value': row.read<int>('color_value'),
        'created_at': _parseDateTime(row, 'created_at').toIso8601String(),
      };
    }).toList();

    final bookmarksResult = await _userDatabase
        .customSelect(
          'SELECT id, dua_id, folder_id, created_at FROM dua_bookmarks',
          readsFrom: {_userDatabase.duaBookmarks},
        )
        .get();

    final bookmarks = bookmarksResult.map((row) {
      return {
        'id': row.read<int>('id'),
        'dua_id': row.read<int>('dua_id'),
        'folder_id': row.read<int>('folder_id'),
        'created_at': _parseDateTime(row, 'created_at').toIso8601String(),
      };
    }).toList();

    return {
      'version': 1,
      'exported_at': DateTime.now().toIso8601String(),
      'folders': folders,
      'bookmarks': bookmarks,
    };
  }

  @override
  Future<void> importBookmarksFromJson({
    required Map<String, dynamic> data,
  }) async {
    await _ensureInitialized();

    final folders = data['folders'] as List<dynamic>? ?? [];
    final bookmarks = data['bookmarks'] as List<dynamic>? ?? [];

    final folderIdMapping = <int, int>{};

    await _userDatabase.transaction(() async {
      for (final folderData in folders) {
        final originalId = folderData['id'] as int;
        final name = folderData['name'] as String;
        final colorValue = folderData['color_value'] as int;
        final createdAt = DateTime.parse(folderData['created_at'] as String);

        final existing = await _userDatabase
            .customSelect(
              'SELECT id FROM dua_bookmark_folders WHERE name = ?',
              variables: [Variable.withString(name)],
            )
            .get();

        int newFolderId;
        if (existing.isNotEmpty) {
          newFolderId = existing.first.read<int>('id');
        } else {
          await _userDatabase.customStatement(
            'INSERT INTO dua_bookmark_folders (name, color_value, created_at, updated_at) VALUES (?, ?, ?, ?)',
            [
              name,
              colorValue,
              createdAt.millisecondsSinceEpoch,
              createdAt.millisecondsSinceEpoch,
            ],
          );
          final inserted = await _userDatabase
              .customSelect(
                'SELECT id FROM dua_bookmark_folders WHERE name = ?',
                variables: [Variable.withString(name)],
              )
              .get();
          newFolderId = inserted.first.read<int>('id');
        }

        folderIdMapping[originalId] = newFolderId;
      }

      for (final bookmarkData in bookmarks) {
        final duaId = bookmarkData['dua_id'] as int;
        final originalFolderId = bookmarkData['folder_id'] as int;
        final createdAt = DateTime.parse(bookmarkData['created_at'] as String);

        final newFolderId = folderIdMapping[originalFolderId];
        if (newFolderId == null) continue;

        await _userDatabase.customStatement(
          'INSERT OR IGNORE INTO dua_bookmarks (dua_id, folder_id, created_at) VALUES (?, ?, ?)',
          [duaId, newFolderId, createdAt.millisecondsSinceEpoch],
        );
      }
    });
  }
}
