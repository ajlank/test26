import 'dart:convert';

import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_last_read_repository.dart'
    as domain;

/// Implementation of HadithLastReadRepository
class HadithLastReadRepositoryImpl implements domain.HadithLastReadRepository {
  final LocalCacheService _cacheService;

  HadithLastReadRepositoryImpl(this._cacheService);

  @override
  Future<void> saveLastRead(HadithLastReadEntity lastRead) async {
    final jsonString = jsonEncode(lastRead.toJson());
    await _cacheService.saveData(
      key: CacheKeys.hadithLastRead,
      value: jsonString,
    );
  }

  @override
  HadithLastReadEntity? getLastRead() {
    final jsonString = _cacheService.getData<String>(
      key: CacheKeys.hadithLastRead,
    );
    if (jsonString == null) return null;

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return HadithLastReadEntity.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearLastRead() async {
    await _cacheService.deleteData(key: CacheKeys.hadithLastRead);
  }
}
