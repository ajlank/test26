import 'package:drift/drift.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';

abstract class HadithBookmarkDataSource {
  Future<List<HadithBookmarkFolderEntity>> getAllBookmarkFolders();
  Future<HadithBookmarkFolderEntity?> getBookmarkFolderById(int id);
  Future<int> createBookmarkFolder({
    required String name,
    required int colorValue,
  });
  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required int colorValue,
  });
  Future<void> deleteBookmarkFolder(int folderId);
  Future<List<HadithBookmarkEntity>> getBookmarksByFolderId(int folderId);
  Future<List<HadithBookmarkEntity>> getBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
  });
  Future<void> addHadithToBookmark({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<void> removeHadithFromBookmark({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<bool> isHadithBookmarked({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<List<HadithBookmarkFolderEntity>> searchBookmarkFolders(String query);
}

class HadithBookmarkDataSourceImpl implements HadithBookmarkDataSource {
  final UserDataDatabase _database;
  final CollectionSyncService? _syncService;

  HadithBookmarkDataSourceImpl(
    this._database, {
    CollectionSyncService? syncService,
  }) : _syncService = syncService;

  @override
  Future<List<HadithBookmarkFolderEntity>> getAllBookmarkFolders() async {
    final folders = await _database
        .select(_database.hadithBookmarkFolders)
        .get();
    final List<HadithBookmarkFolderEntity> result = [];

    for (final folder in folders) {
      final bookmarkCount = await _getBookmarkCountForFolder(folder.id);
      result.add(
        HadithBookmarkFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          bookmarkCount: bookmarkCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  @override
  Future<HadithBookmarkFolderEntity?> getBookmarkFolderById(int id) async {
    final folder = await (_database.select(
      _database.hadithBookmarkFolders,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

    if (folder == null) return null;

    final bookmarkCount = await _getBookmarkCountForFolder(folder.id);
    return HadithBookmarkFolderEntity(
      id: folder.id,
      name: folder.name,
      colorValue: folder.colorValue,
      bookmarkCount: bookmarkCount,
      createdAt: folder.createdAt,
    );
  }

  @override
  Future<int> createBookmarkFolder({
    required String name,
    required int colorValue,
  }) async {
    final now = DateTime.now();
    final id = await _database
        .into(_database.hadithBookmarkFolders)
        .insert(
          HadithBookmarkFoldersCompanion.insert(
            name: name,
            colorValue: colorValue,
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Sync folder to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'hb_$id', // hb = hadith bookmark
        n: name,
        c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );

    return id;
  }

  @override
  Future<void> updateBookmarkFolder({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    final now = DateTime.now();
    await (_database.update(
      _database.hadithBookmarkFolders,
    )..where((tbl) => tbl.id.equals(id))).write(
      HadithBookmarkFoldersCompanion(
        name: Value(name),
        colorValue: Value(colorValue),
        updatedAt: Value(now),
      ),
    );

    // Sync folder update to Firebase
    final folder = await getBookmarkFolderById(id);
    if (folder != null) {
      _syncService?.pushFolder(
        FsFolder(
          id: 'hb_$id', // hb = hadith bookmark
          n: name,
          c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
          ca: folder.createdAt.millisecondsSinceEpoch,
          ua: now.millisecondsSinceEpoch,
        ),
      );
    }
  }

  @override
  Future<void> deleteBookmarkFolder(int folderId) async {
    await (_database.delete(
      _database.hadithBookmarkFolders,
    )..where((tbl) => tbl.id.equals(folderId))).go();

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('hb_$folderId');
  }

  @override
  Future<List<HadithBookmarkEntity>> getBookmarksByFolderId(
    int folderId,
  ) async {
    final query = _database.select(_database.hadithBookmarks).join([
      innerJoin(
        _database.hadithBookmarkFolders,
        _database.hadithBookmarkFolders.id.equalsExp(
          _database.hadithBookmarks.folderId,
        ),
      ),
    ])..where(_database.hadithBookmarks.folderId.equals(folderId));

    final results = await query.get();
    return results.map((row) {
      final bookmark = row.readTable(_database.hadithBookmarks);
      final folder = row.readTable(_database.hadithBookmarkFolders);
      return HadithBookmarkEntity(
        id: bookmark.id,
        hadithId: bookmark.hadithId,
        bookName: bookmark.bookName,
        chapterId: bookmark.chapterId,
        folderId: bookmark.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: bookmark.createdAt,
      );
    }).toList();
  }

  @override
  Future<List<HadithBookmarkEntity>> getBookmarksForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
  }) async {
    final query =
        _database.select(_database.hadithBookmarks).join([
          innerJoin(
            _database.hadithBookmarkFolders,
            _database.hadithBookmarkFolders.id.equalsExp(
              _database.hadithBookmarks.folderId,
            ),
          ),
        ])..where(
          _database.hadithBookmarks.hadithId.equals(hadithId) &
              _database.hadithBookmarks.bookName.equals(bookName) &
              _database.hadithBookmarks.chapterId.equals(chapterId),
        );

    final results = await query.get();
    return results.map((row) {
      final bookmark = row.readTable(_database.hadithBookmarks);
      final folder = row.readTable(_database.hadithBookmarkFolders);
      return HadithBookmarkEntity(
        id: bookmark.id,
        hadithId: bookmark.hadithId,
        bookName: bookmark.bookName,
        chapterId: bookmark.chapterId,
        folderId: bookmark.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: bookmark.createdAt,
      );
    }).toList();
  }

  @override
  Future<void> addHadithToBookmark({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    final exists = await isHadithBookmarked(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );

    if (exists) return;

    final now = DateTime.now();
    await _database
        .into(_database.hadithBookmarks)
        .insert(
          HadithBookmarksCompanion.insert(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            folderId: folderId,
            createdAt: now,
          ),
        );

    await (_database.update(_database.hadithBookmarkFolders)
          ..where((tbl) => tbl.id.equals(folderId)))
        .write(HadithBookmarkFoldersCompanion(updatedAt: Value(now)));

    // Sync to Firebase
    _syncService?.pushHadithItem(
      FsHadithItem(
        b: bookName,
        ch: chapterId,
        h: hadithId,
        t: 'b', // b = bookmark
        c: 'FF2196F3', // Default blue color
        f: folderId.toString(),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> removeHadithFromBookmark({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    await (_database.delete(_database.hadithBookmarks)..where(
          (tbl) =>
              tbl.hadithId.equals(hadithId) &
              tbl.bookName.equals(bookName) &
              tbl.chapterId.equals(chapterId) &
              tbl.folderId.equals(folderId),
        ))
        .go();

    await (_database.update(
      _database.hadithBookmarkFolders,
    )..where((tbl) => tbl.id.equals(folderId))).write(
      HadithBookmarkFoldersCompanion(updatedAt: Value(DateTime.now())),
    );

    // Sync deletion to Firebase
    _syncService?.deleteHadithItemFromCloud(
      bookName,
      chapterId,
      hadithId,
      'b', // b = bookmark
    );
  }

  @override
  Future<bool> isHadithBookmarked({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    final result =
        await (_database.select(_database.hadithBookmarks)..where(
              (tbl) =>
                  tbl.hadithId.equals(hadithId) &
                  tbl.bookName.equals(bookName) &
                  tbl.chapterId.equals(chapterId) &
                  tbl.folderId.equals(folderId),
            ))
            .getSingleOrNull();

    return result != null;
  }

  @override
  Future<List<HadithBookmarkFolderEntity>> searchBookmarkFolders(
    String query,
  ) async {
    final folders = await (_database.select(
      _database.hadithBookmarkFolders,
    )..where((tbl) => tbl.name.contains(query))).get();

    final List<HadithBookmarkFolderEntity> result = [];
    for (final folder in folders) {
      final bookmarkCount = await _getBookmarkCountForFolder(folder.id);
      result.add(
        HadithBookmarkFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          bookmarkCount: bookmarkCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  Future<int> _getBookmarkCountForFolder(int folderId) async {
    final count =
        await (_database.selectOnly(_database.hadithBookmarks)
              ..addColumns([_database.hadithBookmarks.id.count()])
              ..where(_database.hadithBookmarks.folderId.equals(folderId)))
            .getSingle();

    return count.read(_database.hadithBookmarks.id.count()) ?? 0;
  }
}
