import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/database/database_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class SurahRepository {
  final QuranDatabaseService _databaseService;
  List<SurahEntity>? _cachedSurahs;

  SurahRepository({QuranDatabaseService? databaseService})
    : _databaseService = databaseService ?? locate<QuranDatabaseService>();

  List<SurahEntity> get cachedSurahs => _cachedSurahs ?? [];

  bool get isCached => _cachedSurahs != null && _cachedSurahs!.isNotEmpty;

  Future<List<SurahEntity>> getAllSurahs() async {
    if (_cachedSurahs != null) return _cachedSurahs!;

    final database = await _databaseService.getDatabaseAsync();
    final List<SurahDatabaseTableData> dbSurahs = await database.getAllSurahs();
    _cachedSurahs = dbSurahs.map(_mapToEntity).toList();
    return _cachedSurahs!;
  }

  SurahEntity? getSurahBySerialSync(int serial) {
    if (_cachedSurahs == null) return null;
    try {
      return _cachedSurahs!.firstWhere((s) => s.serial == serial);
    } catch (e) {
      return null;
    }
  }

  Future<SurahEntity?> getSurahBySerial(int serial) async {
    if (_cachedSurahs != null) {
      return getSurahBySerialSync(serial);
    }

    final database = await _databaseService.getDatabaseAsync();
    final SurahDatabaseTableData? dbSurah = await database.getSurahBySerial(
      serial,
    );
    if (dbSurah == null) return null;
    return _mapToEntity(dbSurah);
  }

  SurahEntity _mapToEntity(SurahDatabaseTableData data) {
    return SurahEntity(
      serial: data.serial ?? 0,
      name: data.name ?? '',
      nameEn: data.nameEn ?? '',
      nameBn: data.nameBn ?? '',
      meaning: data.meaning ?? '',
      meaningBn: data.meaningBn ?? '',
      totalAyah: data.totalAyah ?? 0,
      type: data.type ?? 'Meccan',
    );
  }
}
