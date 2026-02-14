import 'package:drift/drift.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';

abstract class HadithPinDataSource {
  Future<List<HadithPinFolderEntity>> getAllPinFolders();
  Future<HadithPinFolderEntity?> getPinFolderById(int id);
  Future<int> createPinFolder({required String name, required int colorValue});
  Future<void> updatePinFolder({
    required int id,
    required String name,
    required int colorValue,
  });
  Future<void> deletePinFolder(int folderId);
  Future<List<HadithPinEntity>> getPinsByFolderId(int folderId);
  Future<HadithPinEntity?> getPinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<void> addHadithToPin({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<void> removeHadithFromPin({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<bool> isHadithPinned({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  });
  Future<List<HadithPinFolderEntity>> searchPinFolders(String query);
  Future<List<HadithPinEntity>> getAllPinItems();
}

class HadithPinDataSourceImpl implements HadithPinDataSource {
  final UserDataDatabase _database;
  final CollectionSyncService? _syncService;

  HadithPinDataSourceImpl(this._database, {CollectionSyncService? syncService})
    : _syncService = syncService;

  @override
  Future<List<HadithPinFolderEntity>> getAllPinFolders() async {
    final folders = await _database.select(_database.hadithPinFolders).get();
    final List<HadithPinFolderEntity> result = [];

    for (final folder in folders) {
      final pinCount = await _getPinCountForFolder(folder.id);
      result.add(
        HadithPinFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          pinCount: pinCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  @override
  Future<HadithPinFolderEntity?> getPinFolderById(int id) async {
    final folder = await (_database.select(
      _database.hadithPinFolders,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

    if (folder == null) return null;

    final pinCount = await _getPinCountForFolder(folder.id);
    return HadithPinFolderEntity(
      id: folder.id,
      name: folder.name,
      colorValue: folder.colorValue,
      pinCount: pinCount,
      createdAt: folder.createdAt,
    );
  }

  @override
  Future<int> createPinFolder({
    required String name,
    required int colorValue,
  }) async {
    final now = DateTime.now();
    final id = await _database
        .into(_database.hadithPinFolders)
        .insert(
          HadithPinFoldersCompanion.insert(
            name: name,
            colorValue: colorValue,
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Sync folder to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'hp_$id', // hp = hadith pin
        n: name,
        c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );

    return id;
  }

  @override
  Future<void> updatePinFolder({
    required int id,
    required String name,
    required int colorValue,
  }) async {
    final now = DateTime.now();
    await (_database.update(
      _database.hadithPinFolders,
    )..where((tbl) => tbl.id.equals(id))).write(
      HadithPinFoldersCompanion(
        name: Value(name),
        colorValue: Value(colorValue),
        updatedAt: Value(now),
      ),
    );

    // Sync folder update to Firebase
    final folder = await getPinFolderById(id);
    if (folder != null) {
      _syncService?.pushFolder(
        FsFolder(
          id: 'hp_$id', // hp = hadith pin
          n: name,
          c: colorValue.toRadixString(16).toUpperCase().padLeft(8, '0'),
          ca: folder.createdAt.millisecondsSinceEpoch,
          ua: now.millisecondsSinceEpoch,
        ),
      );
    }
  }

  @override
  Future<void> deletePinFolder(int folderId) async {
    await (_database.delete(
      _database.hadithPinFolders,
    )..where((tbl) => tbl.id.equals(folderId))).go();

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('hp_$folderId');
  }

  @override
  Future<List<HadithPinEntity>> getPinsByFolderId(int folderId) async {
    final query = _database.select(_database.hadithPins).join([
      innerJoin(
        _database.hadithPinFolders,
        _database.hadithPinFolders.id.equalsExp(_database.hadithPins.folderId),
      ),
    ])..where(_database.hadithPins.folderId.equals(folderId));

    final results = await query.get();
    return results.map((row) {
      final pin = row.readTable(_database.hadithPins);
      final folder = row.readTable(_database.hadithPinFolders);
      return HadithPinEntity(
        id: pin.id,
        hadithId: pin.hadithId,
        bookName: pin.bookName,
        chapterId: pin.chapterId,
        folderId: pin.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: pin.createdAt,
      );
    }).toList();
  }

  @override
  Future<HadithPinEntity?> getPinForHadith({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    final query =
        _database.select(_database.hadithPins).join([
          innerJoin(
            _database.hadithPinFolders,
            _database.hadithPinFolders.id.equalsExp(
              _database.hadithPins.folderId,
            ),
          ),
        ])..where(
          _database.hadithPins.hadithId.equals(hadithId) &
              _database.hadithPins.bookName.equals(bookName) &
              _database.hadithPins.chapterId.equals(chapterId) &
              _database.hadithPins.folderId.equals(folderId),
        );

    final result = await query.getSingleOrNull();
    if (result == null) return null;

    final pin = result.readTable(_database.hadithPins);
    final folder = result.readTable(_database.hadithPinFolders);
    return HadithPinEntity(
      id: pin.id,
      hadithId: pin.hadithId,
      bookName: pin.bookName,
      chapterId: pin.chapterId,
      folderId: pin.folderId,
      folderName: folder.name,
      folderColorValue: folder.colorValue,
      createdAt: pin.createdAt,
    );
  }

  @override
  Future<void> addHadithToPin({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    final exists = await isHadithPinned(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
      folderId: folderId,
    );

    if (exists) return;

    final now = DateTime.now();
    await _database
        .into(_database.hadithPins)
        .insert(
          HadithPinsCompanion.insert(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            folderId: folderId,
            createdAt: now,
          ),
        );

    await (_database.update(_database.hadithPinFolders)
          ..where((tbl) => tbl.id.equals(folderId)))
        .write(HadithPinFoldersCompanion(updatedAt: Value(now)));

    // Sync to Firebase
    _syncService?.pushHadithItem(
      FsHadithItem(
        b: bookName,
        ch: chapterId,
        h: hadithId,
        t: 'p', // p = pin
        c: 'FF2196F3', // Default blue color
        f: folderId.toString(),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> removeHadithFromPin({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    await (_database.delete(_database.hadithPins)..where(
          (tbl) =>
              tbl.hadithId.equals(hadithId) &
              tbl.bookName.equals(bookName) &
              tbl.chapterId.equals(chapterId) &
              tbl.folderId.equals(folderId),
        ))
        .go();

    await (_database.update(_database.hadithPinFolders)
          ..where((tbl) => tbl.id.equals(folderId)))
        .write(HadithPinFoldersCompanion(updatedAt: Value(DateTime.now())));

    // Sync deletion to Firebase
    _syncService?.deleteHadithItemFromCloud(
      bookName,
      chapterId,
      hadithId,
      'p', // p = pin
    );
  }

  @override
  Future<bool> isHadithPinned({
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
  }) async {
    final result =
        await (_database.select(_database.hadithPins)..where(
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
  Future<List<HadithPinFolderEntity>> searchPinFolders(String query) async {
    final folders = await (_database.select(
      _database.hadithPinFolders,
    )..where((tbl) => tbl.name.contains(query))).get();

    final List<HadithPinFolderEntity> result = [];
    for (final folder in folders) {
      final pinCount = await _getPinCountForFolder(folder.id);
      result.add(
        HadithPinFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          pinCount: pinCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  Future<int> _getPinCountForFolder(int folderId) async {
    final count =
        await (_database.selectOnly(_database.hadithPins)
              ..addColumns([_database.hadithPins.id.count()])
              ..where(_database.hadithPins.folderId.equals(folderId)))
            .getSingle();

    return count.read(_database.hadithPins.id.count()) ?? 0;
  }

  @override
  Future<List<HadithPinEntity>> getAllPinItems() async {
    final query = _database.select(_database.hadithPins).join([
      innerJoin(
        _database.hadithPinFolders,
        _database.hadithPinFolders.id.equalsExp(_database.hadithPins.folderId),
      ),
    ]);

    final results = await query.get();
    return results.map((row) {
      final pin = row.readTable(_database.hadithPins);
      final folder = row.readTable(_database.hadithPinFolders);
      return HadithPinEntity(
        id: pin.id,
        hadithId: pin.hadithId,
        bookName: pin.bookName,
        chapterId: pin.chapterId,
        folderId: pin.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: pin.createdAt,
      );
    }).toList();
  }
}
