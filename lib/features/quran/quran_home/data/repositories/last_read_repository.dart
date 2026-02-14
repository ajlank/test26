import 'dart:convert';

import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/last_read_entity.dart';

class LastReadRepository {
  final LocalCacheService _cacheService;

  LastReadRepository(this._cacheService);

  Future<void> saveLastRead(LastReadEntity lastRead) async {
    final jsonString = jsonEncode(lastRead.toJson());
    await _cacheService.saveData(key: CacheKeys.lastRead, value: jsonString);
  }

  LastReadEntity? getLastRead() {
    final jsonString = _cacheService.getData<String>(key: CacheKeys.lastRead);
    if (jsonString == null) return null;

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return LastReadEntity.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  Future<void> clearLastRead() async {
    await _cacheService.deleteData(key: CacheKeys.lastRead);
  }
}
