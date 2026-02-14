import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';

class JuzRepository {
  final QuranDatabaseService _databaseService;
  final SurahRepository _surahRepository;
  List<JuzEntity>? _cachedJuzList;

  JuzRepository({
    QuranDatabaseService? databaseService,
    SurahRepository? surahRepository,
  }) : _databaseService = databaseService ?? locate<QuranDatabaseService>(),
       _surahRepository = surahRepository ?? locate<SurahRepository>();

  List<JuzEntity> get cachedJuzList => _cachedJuzList ?? [];

  bool get isCached => _cachedJuzList != null && _cachedJuzList!.isNotEmpty;

  Future<List<JuzEntity>> getAllJuz() async {
    if (_cachedJuzList != null) return _cachedJuzList!;

    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    final database = await _databaseService.getDatabaseAsync();
    final mapping = await database.getJuzSurahMapping();
    final List<JuzEntity> juzList = [];

    for (int juzNumber = 1; juzNumber <= 30; juzNumber++) {
      final surahNumbers = mapping[juzNumber] ?? [];
      final firstAyah = await database.getFirstAyahOfJuz(juzNumber);

      final surahs = _getSurahsForNumbers(surahNumbers);
      final subtitle = _computeSubtitle(surahs);

      juzList.add(
        JuzEntity(
          juzNumber: juzNumber,
          surahNumbers: surahNumbers,
          firstAyahArabic: firstAyah?.clean ?? '',
          surahs: surahs,
          subtitle: subtitle,
        ),
      );
    }

    _cachedJuzList = juzList;
    return _cachedJuzList!;
  }

  List<SurahEntity> _getSurahsForNumbers(List<int> surahNumbers) {
    final List<SurahEntity> surahs = [];
    for (final int number in surahNumbers) {
      final SurahEntity? surah = _surahRepository.getSurahBySerialSync(number);
      if (surah != null) {
        surahs.add(surah);
      }
    }
    return surahs;
  }

  String _computeSubtitle(List<SurahEntity> surahs) {
    if (surahs.isEmpty) return 'No Surahs';
    if (surahs.length == 1) return surahs.first.nameEn;
    return '${surahs.first.nameEn} - ${surahs.last.nameEn}';
  }

  Future<JuzEntity?> getJuzByNumber(int juzNumber) async {
    if (_cachedJuzList != null) {
      try {
        return _cachedJuzList!.firstWhere((j) => j.juzNumber == juzNumber);
      } catch (e) {
        return null;
      }
    }

    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    final database = await _databaseService.getDatabaseAsync();
    final surahNumbers = await database.getSurahNumbersForJuz(juzNumber);
    final firstAyah = await database.getFirstAyahOfJuz(juzNumber);
    final surahs = _getSurahsForNumbers(surahNumbers);

    return JuzEntity(
      juzNumber: juzNumber,
      surahNumbers: surahNumbers,
      firstAyahArabic: firstAyah?.clean ?? '',
      surahs: surahs,
      subtitle: _computeSubtitle(surahs),
    );
  }
}
