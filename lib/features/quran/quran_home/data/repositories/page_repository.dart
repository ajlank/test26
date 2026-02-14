import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';

class PageRepository {
  final QuranDatabaseService _databaseService;
  final SurahRepository _surahRepository;
  List<PageEntity>? _cachedPages;

  PageRepository({
    QuranDatabaseService? databaseService,
    SurahRepository? surahRepository,
  }) : _databaseService = databaseService ?? locate<QuranDatabaseService>(),
       _surahRepository = surahRepository ?? locate<SurahRepository>();

  List<PageEntity> get cachedPages => _cachedPages ?? [];

  bool get isCached => _cachedPages != null && _cachedPages!.isNotEmpty;

  Future<List<PageEntity>> getAllPages() async {
    if (_cachedPages != null) return _cachedPages!;

    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    final database = await _databaseService.getDatabaseAsync();
    final dbPages = await database.getAllPages();
    _cachedPages = dbPages.map((data) {
      final startSurah = _surahRepository.getSurahBySerialSync(
        data.startSurahNo,
      );

      return PageEntity(
        pageNumber: data.id,
        startSurahNo: data.startSurahNo,
        endSurahNo: data.endSurahNo,
        startAyatNo: data.startAyatNo,
        endAyatNo: data.endAyatNo,
        arabicInitial: data.arabicInitial,
        startSurahName: startSurah?.nameEn ?? '',
      );
    }).toList();
    return _cachedPages!;
  }

  Future<PageEntity?> getPageById(int pageId) async {
    if (_cachedPages != null) {
      try {
        return _cachedPages!.firstWhere((p) => p.pageNumber == pageId);
      } catch (e) {
        return null;
      }
    }

    final database = await _databaseService.getDatabaseAsync();
    final dbPage = await database.getPageById(pageId);
    if (dbPage == null) return null;

    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    final startSurah = _surahRepository.getSurahBySerialSync(
      dbPage.startSurahNo,
    );
    return PageEntity(
      pageNumber: dbPage.id,
      startSurahNo: dbPage.startSurahNo,
      endSurahNo: dbPage.endSurahNo,
      startAyatNo: dbPage.startAyatNo,
      endAyatNo: dbPage.endAyatNo,
      arabicInitial: dbPage.arabicInitial,
      startSurahName: startSurah?.nameEn ?? '',
    );
  }
}
