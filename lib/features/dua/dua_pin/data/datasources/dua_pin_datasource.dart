import 'package:drift/drift.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/dua/dua_pin/domain/entities/dua_pin_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_pin/domain/entities/dua_pin_entity.dart';

abstract class DuaPinDataSource {
  Future<List<DuaPinFolderEntity>> getAllPinFolders();
  Future<DuaPinFolderEntity?> getPinFolderById(int id);
  Future<int> createPinFolder({required String name, required int colorValue});
  Future<void> updatePinFolder({
    required int id,
    required String name,
    required int colorValue,
  });
  Future<void> deletePinFolder(int folderId);
  Future<List<DuaPinEntity>> getPinsByFolderId(int folderId);
  Future<DuaPinEntity?> getPinForDua({
    required int duaId,
    required int folderId,
  });
  Future<void> addDuaToPin({required int duaId, required int folderId});
  Future<void> removeDuaFromPin({required int duaId, required int folderId});
  Future<bool> isDuaPinned({required int duaId, required int folderId});
  Future<List<DuaPinFolderEntity>> searchPinFolders(String query);
  Future<List<DuaPinEntity>> getAllPinItems();
}

class DuaPinDataSourceImpl implements DuaPinDataSource {
  final UserDataDatabase _database;
  final CollectionSyncService? _syncService;

  DuaPinDataSourceImpl(this._database, {CollectionSyncService? syncService})
    : _syncService = syncService;

  @override
  Future<List<DuaPinFolderEntity>> getAllPinFolders() async {
    final folders = await _database.select(_database.duaPinFolders).get();
    final List<DuaPinFolderEntity> result = [];

    for (final folder in folders) {
      final pinCount = await _getPinCountForFolder(folder.id);
      result.add(
        DuaPinFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          bookmarkCount: pinCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  @override
  Future<DuaPinFolderEntity?> getPinFolderById(int id) async {
    final folder = await (_database.select(
      _database.duaPinFolders,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

    if (folder == null) return null;

    final pinCount = await _getPinCountForFolder(folder.id);
    return DuaPinFolderEntity(
      id: folder.id,
      name: folder.name,
      colorValue: folder.colorValue,
      bookmarkCount: pinCount,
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
        .into(_database.duaPinFolders)
        .insert(
          DuaPinFoldersCompanion.insert(
            name: name,
            colorValue: colorValue,
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Sync folder to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'dp_$id', // dp = dua pin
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
      _database.duaPinFolders,
    )..where((tbl) => tbl.id.equals(id))).write(
      DuaPinFoldersCompanion(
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
          id: 'dp_$id', // dp = dua pin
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
      _database.duaPinFolders,
    )..where((tbl) => tbl.id.equals(folderId))).go();

    // Sync folder deletion to Firebase
    _syncService?.deleteFolderFromCloud('dp_$folderId');
  }

  @override
  Future<List<DuaPinEntity>> getPinsByFolderId(int folderId) async {
    final query = _database.select(_database.duaPins).join([
      innerJoin(
        _database.duaPinFolders,
        _database.duaPinFolders.id.equalsExp(_database.duaPins.folderId),
      ),
    ])..where(_database.duaPins.folderId.equals(folderId));

    final results = await query.get();
    return results.map((row) {
      final pin = row.readTable(_database.duaPins);
      final folder = row.readTable(_database.duaPinFolders);
      return DuaPinEntity(
        id: pin.id,
        duaId: pin.duaId,
        folderId: pin.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: pin.createdAt,
      );
    }).toList();
  }

  @override
  Future<DuaPinEntity?> getPinForDua({
    required int duaId,
    required int folderId,
  }) async {
    final query =
        _database.select(_database.duaPins).join([
          innerJoin(
            _database.duaPinFolders,
            _database.duaPinFolders.id.equalsExp(_database.duaPins.folderId),
          ),
        ])..where(
          _database.duaPins.duaId.equals(duaId) &
              _database.duaPins.folderId.equals(folderId),
        );

    final result = await query.getSingleOrNull();
    if (result == null) return null;

    final pin = result.readTable(_database.duaPins);
    final folder = result.readTable(_database.duaPinFolders);
    return DuaPinEntity(
      id: pin.id,
      duaId: pin.duaId,
      folderId: pin.folderId,
      folderName: folder.name,
      folderColorValue: folder.colorValue,
      createdAt: pin.createdAt,
    );
  }

  @override
  Future<void> addDuaToPin({required int duaId, required int folderId}) async {
    final exists = await isDuaPinned(duaId: duaId, folderId: folderId);

    if (exists) return;

    final now = DateTime.now();
    await _database
        .into(_database.duaPins)
        .insert(
          DuaPinsCompanion.insert(
            duaId: duaId,
            folderId: folderId,
            createdAt: now,
          ),
        );

    await (_database.update(_database.duaPinFolders)
          ..where((tbl) => tbl.id.equals(folderId)))
        .write(DuaPinFoldersCompanion(updatedAt: Value(now)));

    // Sync to Firebase
    _syncService?.pushDuaItem(
      FsDuaItem(
        d: duaId,
        t: 'p', // p = pin
        c: 'FF2196F3', // Default blue color
        f: folderId.toString(),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> removeDuaFromPin({
    required int duaId,
    required int folderId,
  }) async {
    await (_database.delete(_database.duaPins)..where(
          (tbl) => tbl.duaId.equals(duaId) & tbl.folderId.equals(folderId),
        ))
        .go();

    await (_database.update(_database.duaPinFolders)
          ..where((tbl) => tbl.id.equals(folderId)))
        .write(DuaPinFoldersCompanion(updatedAt: Value(DateTime.now())));

    // Sync deletion to Firebase
    _syncService?.deleteDuaItemFromCloud(
      duaId,
      'p', // p = pin
    );
  }

  @override
  Future<bool> isDuaPinned({required int duaId, required int folderId}) async {
    final result =
        await (_database.select(_database.duaPins)..where(
              (tbl) => tbl.duaId.equals(duaId) & tbl.folderId.equals(folderId),
            ))
            .getSingleOrNull();

    return result != null;
  }

  @override
  Future<List<DuaPinFolderEntity>> searchPinFolders(String query) async {
    final folders = await (_database.select(
      _database.duaPinFolders,
    )..where((tbl) => tbl.name.contains(query))).get();

    final List<DuaPinFolderEntity> result = [];
    for (final folder in folders) {
      final pinCount = await _getPinCountForFolder(folder.id);
      result.add(
        DuaPinFolderEntity(
          id: folder.id,
          name: folder.name,
          colorValue: folder.colorValue,
          bookmarkCount: pinCount,
          createdAt: folder.createdAt,
        ),
      );
    }

    return result;
  }

  Future<int> _getPinCountForFolder(int folderId) async {
    final count =
        await (_database.selectOnly(_database.duaPins)
              ..addColumns([_database.duaPins.id.count()])
              ..where(_database.duaPins.folderId.equals(folderId)))
            .getSingle();

    return count.read(_database.duaPins.id.count()) ?? 0;
  }

  @override
  Future<List<DuaPinEntity>> getAllPinItems() async {
    final query = _database.select(_database.duaPins).join([
      innerJoin(
        _database.duaPinFolders,
        _database.duaPinFolders.id.equalsExp(_database.duaPins.folderId),
      ),
    ]);

    final results = await query.get();
    return results.map((row) {
      final pin = row.readTable(_database.duaPins);
      final folder = row.readTable(_database.duaPinFolders);
      return DuaPinEntity(
        id: pin.id,
        duaId: pin.duaId,
        folderId: pin.folderId,
        folderName: folder.name,
        folderColorValue: folder.colorValue,
        createdAt: pin.createdAt,
      );
    }).toList();
  }
}
