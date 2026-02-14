import 'dart:convert';

import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_last_read_entity.dart';

class DuaLastReadRepository {
  final LocalCacheService _cacheService;

  DuaLastReadRepository(this._cacheService);

  Future<void> saveLastRead(DuaLastReadEntity lastRead) async {
    final jsonString = jsonEncode(lastRead.toJson());
    await _cacheService.saveData(key: CacheKeys.duaLastRead, value: jsonString);
  }

  DuaLastReadEntity? getLastRead() {
    final jsonString = _cacheService.getData<String>(
      key: CacheKeys.duaLastRead,
    );
    if (jsonString == null) return null;

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return DuaLastReadEntity.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  Future<void> clearLastRead() async {
    await _cacheService.deleteData(key: CacheKeys.duaLastRead);
  }
}
