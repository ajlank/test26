import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';

class HizbRepository {
  final QuranDatabaseService _databaseService;
  final SurahRepository _surahRepository;
  List<HizbEntity>? _cachedHizbs;

  HizbRepository({
    QuranDatabaseService? databaseService,
    SurahRepository? surahRepository,
  }) : _databaseService = databaseService ?? locate<QuranDatabaseService>(),
       _surahRepository = surahRepository ?? locate<SurahRepository>();

  List<HizbEntity> get cachedHizbs => _cachedHizbs ?? [];

  bool get isCached => _cachedHizbs != null && _cachedHizbs!.isNotEmpty;

  Future<List<HizbEntity>> getAllHizbs() async {
    if (_cachedHizbs != null) return _cachedHizbs!;

    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    final database = await _databaseService.getDatabaseAsync();
    final dbHizbs = await database.getAllHizbs();
    _cachedHizbs = dbHizbs.map((data) {
      final startSurah = _surahRepository.getSurahBySerialSync(
        data.startSurahId,
      );
      final endSurah = _surahRepository.getSurahBySerialSync(data.endSurahId);

      return HizbEntity(
        hizbQuarter: data.hizbQuarter,
        startSurahId: data.startSurahId,
        endSurahId: data.endSurahId,
        startAyahId: data.startAyahId,
        endAyahId: data.endAyahId,
        arabicInitial: data.arabicInitial,
        startSurahName: startSurah?.nameEn ?? '',
        endSurahName: endSurah?.nameEn ?? '',
      );
    }).toList();
    return _cachedHizbs!;
  }
}
