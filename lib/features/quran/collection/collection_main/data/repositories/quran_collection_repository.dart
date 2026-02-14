import 'package:flutter/material.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/bookmark_item_entity.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/note_entity.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/pin_item_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/pin_folder_entity.dart';

class QuranCollectionRepository {
  final LocalCacheService _cache;
  final CollectionSyncService? _syncService;

  QuranCollectionRepository(this._cache, {CollectionSyncService? syncService})
    : _syncService = syncService;

  static const String _bookmarkFoldersKey = 'quran_bookmark_folders_v1';
  static const String _pinFoldersKey = 'quran_pin_folders_v1';
  static const String _bookmarkAssignmentsKey = 'quran_bookmark_assignments_v1';
  static const String _pinAssignmentsKey = 'quran_pin_assignments_v1';
  static const String _notesKey = 'quran_notes_v1';

  String _ayahKey({required int surahNumber, required int ayahNumber}) =>
      '$surahNumber:$ayahNumber';

  Future<List<BookmarkFolderEntity>> getBookmarkFolders({
    String? favouritesLocalizedName,
  }) async {
    final raw = _cache.getData<List<dynamic>>(key: _bookmarkFoldersKey) ?? [];
    final folders = raw
        .whereType<Map>()
        .map((m) => _bookmarkFolderFromMap(m))
        .toList(growable: true);

    // Auto-create Favourites folder if it doesn't exist
    final bool hasFavouritesFolder = folders.any(
      (f) => f.id == BookmarkFolderEntity.favouritesFolderId,
    );
    if (!hasFavouritesFolder) {
      final favouritesFolder = BookmarkFolderEntity.favourites(
        localizedName: favouritesLocalizedName,
      );
      folders.add(favouritesFolder);
      await _saveBookmarkFolders(folders);
    }

    folders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return _withBookmarkCounts(folders);
  }

  Future<List<PinFolderEntity>> getPinFolders({
    String? favouritesLocalizedName,
  }) async {
    final raw = _cache.getData<List<dynamic>>(key: _pinFoldersKey) ?? [];
    final folders = raw
        .whereType<Map>()
        .map((m) => _pinFolderFromMap(m))
        .toList(growable: true);

    // Remove Favourites folder if it exists (Pins don't use Favourites)
    final favouritesIndex = folders.indexWhere(
      (f) => f.id == PinFolderEntity.favouritesFolderId,
    );
    if (favouritesIndex != -1) {
      folders.removeAt(favouritesIndex);
      await _savePinFolders(folders);
    }

    folders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return _withPinCounts(folders);
  }

  Future<BookmarkFolderEntity> upsertBookmarkFolder({
    int? id,
    required String name,
    required Color color,
  }) async {
    final folders = await getBookmarkFolders();
    final now = DateTime.now();

    final int effectiveId = id ?? _nextId(folders.map((f) => f.id));
    final existingIndex = folders.indexWhere((f) => f.id == effectiveId);

    final updated = BookmarkFolderEntity(
      id: effectiveId,
      name: name,
      colorValue: color.toARGB32(),
      createdAt: existingIndex == -1 ? now : folders[existingIndex].createdAt,
      bookmarkCount: 0,
    );

    if (existingIndex == -1) {
      folders.add(updated);
    } else {
      folders[existingIndex] = updated;
    }

    await _saveBookmarkFolders(folders);

    // Sync folder to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'qb_$effectiveId', // qb = quran bookmark
        n: name,
        c: color.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: updated.createdAt.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );

    return updated;
  }

  Future<PinFolderEntity> upsertPinFolder({
    int? id,
    required String name,
    required Color color,
  }) async {
    final folders = await getPinFolders();
    final now = DateTime.now();

    final int effectiveId = id ?? _nextId(folders.map((f) => f.id));
    final existingIndex = folders.indexWhere((f) => f.id == effectiveId);

    final updated = PinFolderEntity(
      id: effectiveId,
      name: name,
      color: color,
      createdAt: existingIndex == -1 ? now : folders[existingIndex].createdAt,
      bookmarkCount: 0,
    );

    if (existingIndex == -1) {
      folders.add(updated);
    } else {
      folders[existingIndex] = updated;
    }

    await _savePinFolders(folders);

    // Sync folder to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'qp_$effectiveId', // qp = quran pin
        n: name,
        c: color.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: updated.createdAt.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );

    return updated;
  }

  Future<void> deleteBookmarkFolder(int folderId) async {
    final folders = await getBookmarkFolders();
    folders.removeWhere((f) => f.id == folderId);
    await _saveBookmarkFolders(folders);

    final assignments = _getBookmarkAssignments();
    final updated = <String, List<int>>{};
    for (final entry in assignments.entries) {
      final remaining = entry.value.where((id) => id != folderId).toList();
      if (remaining.isNotEmpty) updated[entry.key] = remaining;
    }
    await _cache.saveData(key: _bookmarkAssignmentsKey, value: updated);

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('qb_$folderId');
  }

  Future<void> deletePinFolder(int folderId) async {
    final folders = await getPinFolders();
    folders.removeWhere((f) => f.id == folderId);
    await _savePinFolders(folders);

    final assignments = _getPinAssignments();
    assignments.removeWhere((ayahKey, id) => id == folderId);
    await _cache.saveData(key: _pinAssignmentsKey, value: assignments);

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('qp_$folderId');
  }

  Future<List<int>> getBookmarkFolderIdsForAyah({
    required int surahNumber,
    required int ayahNumber,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    return List<int>.from(_getBookmarkAssignments()[key] ?? const <int>[]);
  }

  Future<int?> getPinFolderIdForAyah({
    required int surahNumber,
    required int ayahNumber,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    return _getPinAssignments()[key];
  }

  Future<void> saveBookmarksToAyah({
    required int surahNumber,
    required int ayahNumber,
    required List<int> folderIds,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    final assignments = _getBookmarkAssignments();
    final oldFolderIds = List<int>.from(assignments[key] ?? <int>[]);

    if (folderIds.isEmpty) {
      assignments.remove(key);
    } else {
      assignments[key] = folderIds.toSet().toList()..sort();
    }
    await _cache.saveData(key: _bookmarkAssignmentsKey, value: assignments);

    // Sync to Firebase - add new bookmarks
    final now = DateTime.now();
    for (final folderId in folderIds) {
      if (!oldFolderIds.contains(folderId)) {
        _syncService?.pushQuranItem(
          FsQuranItem(
            s: surahNumber,
            a: ayahNumber,
            t: 'b', // b = bookmark
            c: 'FF2196F3', // Default blue color
            f: folderId.toString(),
            ca: now.millisecondsSinceEpoch,
            ua: now.millisecondsSinceEpoch,
          ),
        );
      }
    }

    // Sync to Firebase - remove deleted bookmarks
    for (final oldFolderId in oldFolderIds) {
      if (!folderIds.contains(oldFolderId)) {
        _syncService?.deleteQuranItemFromCloud(surahNumber, ayahNumber, 'b');
      }
    }
  }

  Future<void> savePinToAyah({
    required int surahNumber,
    required int ayahNumber,
    required int? folderId,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    final assignments = _getPinAssignments();
    final oldFolderId = assignments[key];

    if (folderId == null) {
      assignments.remove(key);
    } else {
      assignments[key] = folderId;
    }
    await _cache.saveData(key: _pinAssignmentsKey, value: assignments);

    // Sync to Firebase
    if (folderId != null && folderId != oldFolderId) {
      // Add/update pin
      final now = DateTime.now();
      _syncService?.pushQuranItem(
        FsQuranItem(
          s: surahNumber,
          a: ayahNumber,
          t: 'p', // p = pin
          c: 'FF2196F3', // Default blue color
          f: folderId.toString(),
          ca: now.millisecondsSinceEpoch,
          ua: now.millisecondsSinceEpoch,
        ),
      );
    } else if (folderId == null && oldFolderId != null) {
      // Remove pin
      _syncService?.deleteQuranItemFromCloud(surahNumber, ayahNumber, 'p');
    }

    // If the old folder is now empty, delete it
    if (oldFolderId != null && oldFolderId != folderId) {
      if (!assignments.containsValue(oldFolderId)) {
        await deletePinFolder(oldFolderId);
      }
    }
  }

  Future<Map<String, List<int>>> getAllBookmarkAssignments() async {
    return Map<String, List<int>>.from(_getBookmarkAssignments());
  }

  Future<Map<String, int>> getAllPinAssignments() async {
    return Map<String, int>.from(_getPinAssignments());
  }

  Map<String, List<int>> _getBookmarkAssignments() {
    final raw = _cache.getData<Object>(key: _bookmarkAssignmentsKey);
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

  Map<String, int> _getPinAssignments() {
    final raw = _cache.getData<Object>(key: _pinAssignmentsKey);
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

  Future<void> _saveBookmarkFolders(List<BookmarkFolderEntity> folders) async {
    await _cache.saveData(
      key: _bookmarkFoldersKey,
      value: folders.map(_bookmarkFolderToMap).toList(),
    );
  }

  Future<void> _savePinFolders(List<PinFolderEntity> folders) async {
    await _cache.saveData(
      key: _pinFoldersKey,
      value: folders.map(_pinFolderToMap).toList(),
    );
  }

  List<BookmarkFolderEntity> _withBookmarkCounts(
    List<BookmarkFolderEntity> folders,
  ) {
    final assignments = _getBookmarkAssignments();
    final counts = <int, int>{};
    for (final ids in assignments.values) {
      for (final id in ids) {
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    return folders
        .map((f) => f.copyWith(bookmarkCount: counts[f.id] ?? 0))
        .toList(growable: true);
  }

  List<PinFolderEntity> _withPinCounts(List<PinFolderEntity> folders) {
    final assignments = _getPinAssignments();
    final counts = <int, int>{};
    for (final id in assignments.values) {
      counts[id] = (counts[id] ?? 0) + 1;
    }
    return folders
        .map((f) => f.copyWith(bookmarkCount: counts[f.id] ?? 0))
        .toList(growable: true);
  }

  int _nextId(Iterable<int> ids) {
    var maxId = 0;
    for (final id in ids) {
      if (id > maxId) maxId = id;
    }
    return maxId + 1;
  }

  BookmarkFolderEntity _bookmarkFolderFromMap(Map m) {
    return BookmarkFolderEntity(
      id: (m['id'] as int?) ?? 0,
      name: (m['name'] as String?) ?? '',
      colorValue: (m['color'] as int?) ?? 0xFF66BB6A,
      bookmarkCount: 0,
      createdAt:
          DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
          DateTime.now(),
    );
  }

  PinFolderEntity _pinFolderFromMap(Map m) {
    return PinFolderEntity(
      id: (m['id'] as int?) ?? 0,
      name: (m['name'] as String?) ?? '',
      color: Color((m['color'] as int?) ?? 0xFF42A5F5),
      bookmarkCount: 0,
      createdAt:
          DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, Object> _bookmarkFolderToMap(BookmarkFolderEntity f) {
    return <String, Object>{
      'id': f.id,
      'name': f.name,
      'color': f.colorValue,
      'createdAt': f.createdAt.toIso8601String(),
    };
  }

  Map<String, Object> _pinFolderToMap(PinFolderEntity f) {
    return <String, Object>{
      'id': f.id,
      'name': f.name,
      'color': f.color.toARGB32(),
      'createdAt': f.createdAt.toIso8601String(),
    };
  }

  /// Checks if a bookmark folder with the given name already exists
  /// Returns true if duplicate exists, false otherwise
  /// If [excludeId] is provided, excludes that folder from the check (for editing)
  Future<bool> isBookmarkFolderNameDuplicate(
    String name, {
    int? excludeId,
  }) async {
    final folders = await getBookmarkFolders();
    final normalizedName = name.trim().toLowerCase();
    return folders.any(
      (f) => f.name.toLowerCase() == normalizedName && f.id != excludeId,
    );
  }

  /// Checks if a pin folder with the given name already exists
  /// Returns true if duplicate exists, false otherwise
  /// If [excludeId] is provided, excludes that folder from the check (for editing)
  Future<bool> isPinFolderNameDuplicate(String name, {int? excludeId}) async {
    final folders = await getPinFolders();
    final normalizedName = name.trim().toLowerCase();
    return folders.any(
      (f) => f.name.toLowerCase() == normalizedName && f.id != excludeId,
    );
  }

  /// Get all bookmark items in a specific folder
  Future<List<BookmarkItemEntity>> getBookmarkItemsByFolder({
    required int folderId,
    required String folderName,
    required Color folderColor,
  }) async {
    final assignments = _getBookmarkAssignments();
    final List<BookmarkItemEntity> items = [];

    for (final entry in assignments.entries) {
      final List<int> folderIds = entry.value;
      if (folderIds.contains(folderId)) {
        final parts = entry.key.split(':');
        if (parts.length == 2) {
          final surahNumber = int.tryParse(parts[0]);
          final ayahNumber = int.tryParse(parts[1]);
          if (surahNumber != null && ayahNumber != null) {
            items.add(
              BookmarkItemEntity(
                surahNumber: surahNumber,
                ayahNumber: ayahNumber,
                folderName: folderName,
                folderColor: folderColor,
                folderId: folderId,
                createdAt: DateTime.now(),
              ),
            );
          }
        }
      }
    }

    // Sort by surah number, then ayah number
    items.sort((a, b) {
      final surahCompare = a.surahNumber.compareTo(b.surahNumber);
      if (surahCompare != 0) return surahCompare;
      return a.ayahNumber.compareTo(b.ayahNumber);
    });

    return items;
  }

  /// Get all pin items in a specific folder
  Future<List<PinItemEntity>> getPinItemsByFolder({
    required int folderId,
    required String folderName,
    required Color folderColor,
  }) async {
    final assignments = _getPinAssignments();
    final List<PinItemEntity> items = [];

    for (final entry in assignments.entries) {
      if (entry.value == folderId) {
        final parts = entry.key.split(':');
        if (parts.length == 2) {
          final surahNumber = int.tryParse(parts[0]);
          final ayahNumber = int.tryParse(parts[1]);
          if (surahNumber != null && ayahNumber != null) {
            items.add(
              PinItemEntity(
                surahNumber: surahNumber,
                ayahNumber: ayahNumber,
                folderName: folderName,
                folderColor: folderColor,
                folderId: folderId,
                createdAt: DateTime.now(),
              ),
            );
          }
        }
      }
    }

    // Sort by surah number, then ayah number
    items.sort((a, b) {
      final surahCompare = a.surahNumber.compareTo(b.surahNumber);
      if (surahCompare != 0) return surahCompare;
      return a.ayahNumber.compareTo(b.ayahNumber);
    });

    return items;
  }

  /// Remove a bookmark from a folder
  Future<void> removeBookmarkFromFolder({
    required int surahNumber,
    required int ayahNumber,
    required int folderId,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    final assignments = _getBookmarkAssignments();
    final List<int>? folderIds = assignments[key];

    if (folderIds != null) {
      folderIds.remove(folderId);
      if (folderIds.isEmpty) {
        assignments.remove(key);
      } else {
        assignments[key] = folderIds;
      }
      await _cache.saveData(key: _bookmarkAssignmentsKey, value: assignments);
    }
  }

  /// Remove a pin from a folder
  Future<void> removePinFromFolder({
    required int surahNumber,
    required int ayahNumber,
  }) async {
    final key = _ayahKey(surahNumber: surahNumber, ayahNumber: ayahNumber);
    final assignments = _getPinAssignments();
    final folderId = assignments[key];

    assignments.remove(key);
    await _cache.saveData(key: _pinAssignmentsKey, value: assignments);

    // If the folder is now empty, delete it
    if (folderId != null) {
      if (!assignments.containsValue(folderId)) {
        await deletePinFolder(folderId);
      }
    }
  }

  /// Get all pin items across all folders
  Future<List<PinItemEntity>> getAllPinItems() async {
    final assignments = _getPinAssignments();
    final folders = await getPinFolders();
    final folderMap = {for (final f in folders) f.id: f};
    final List<PinItemEntity> items = [];

    for (final entry in assignments.entries) {
      final parts = entry.key.split(':');
      if (parts.length == 2) {
        final surahNumber = int.tryParse(parts[0]);
        final ayahNumber = int.tryParse(parts[1]);
        final folderId = entry.value;
        final folder = folderMap[folderId];

        if (surahNumber != null && ayahNumber != null && folder != null) {
          items.add(
            PinItemEntity(
              surahNumber: surahNumber,
              ayahNumber: ayahNumber,
              folderName: folder.name,
              folderColor: folder.color,
              folderId: folderId,
              createdAt: DateTime.now(),
            ),
          );
        }
      }
    }

    // Sort by surah number, then ayah number
    items.sort((a, b) {
      final surahCompare = a.surahNumber.compareTo(b.surahNumber);
      if (surahCompare != 0) return surahCompare;
      return a.ayahNumber.compareTo(b.ayahNumber);
    });

    return items;
  }

  // ==================== Note Methods ====================

  /// Get all notes
  Future<List<NoteEntity>> getAllNotes() async {
    final raw = _cache.getData<List<dynamic>>(key: _notesKey) ?? [];
    final notes = raw
        .whereType<Map>()
        .map((m) => NoteEntity.fromJson(Map<String, dynamic>.from(m)))
        .toList(growable: true);

    // Sort by creation date (newest first)
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }

  /// Save a note (create or update)
  Future<NoteEntity> saveNote({
    int? id,
    required int surahId,
    required int ayahNumber,
    required String title,
    required String content,
    required String color,
  }) async {
    final notes = await getAllNotes();
    final now = DateTime.now();

    final int effectiveId = id ?? _nextNoteId(notes.map((n) => n.id));
    final existingIndex = notes.indexWhere((n) => n.id == effectiveId);

    final NoteEntity note = NoteEntity(
      id: effectiveId,
      surahId: surahId,
      ayahNumber: ayahNumber,
      title: title,
      content: content,
      color: color,
      createdAt: existingIndex == -1 ? now : notes[existingIndex].createdAt,
      updatedAt: now,
    );

    if (existingIndex == -1) {
      notes.add(note);
    } else {
      notes[existingIndex] = note;
    }

    await _saveNotes(notes);

    // Sync note to Firebase
    _syncService?.pushQuranItem(
      FsQuranItem(
        s: surahId,
        a: ayahNumber,
        t: 'n', // n = note
        c: color.replaceFirst('#', ''),
        nt: '$title|||$content', // Combine title and content
        ca: note.createdAt.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );

    return note;
  }

  /// Delete a note by ID
  Future<void> deleteNote(int noteId) async {
    final notes = await getAllNotes();
    final noteToDelete = notes.firstWhere(
      (n) => n.id == noteId,
      orElse: () => throw Exception('Note not found'),
    );

    notes.removeWhere((n) => n.id == noteId);
    await _saveNotes(notes);

    // Sync deletion to Firebase
    _syncService?.deleteQuranItemFromCloud(
      noteToDelete.surahId,
      noteToDelete.ayahNumber,
      'n',
    );
  }

  /// Get note by ayah
  Future<NoteEntity?> getNoteByAyah({
    required int surahId,
    required int ayahNumber,
  }) async {
    final notes = await getAllNotes();
    try {
      return notes.firstWhere(
        (n) => n.surahId == surahId && n.ayahNumber == ayahNumber,
      );
    } catch (_) {
      return null;
    }
  }

  /// Get notes count for a specific ayah
  Future<int> getNotesCountForAyah({
    required int surahId,
    required int ayahNumber,
  }) async {
    final notes = await getAllNotes();
    return notes
        .where((n) => n.surahId == surahId && n.ayahNumber == ayahNumber)
        .length;
  }

  int _nextNoteId(Iterable<int> ids) {
    var maxId = 0;
    for (final id in ids) {
      if (id > maxId) maxId = id;
    }
    return maxId + 1;
  }

  Future<void> _saveNotes(List<NoteEntity> notes) async {
    await _cache.saveData(
      key: _notesKey,
      value: notes.map((n) => n.toJson()).toList(),
    );
  }
}
