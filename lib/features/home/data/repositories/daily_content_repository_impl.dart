import 'package:one_ummah/features/home/data/datasources/daily_content_datasource.dart';
import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';
import 'package:one_ummah/features/home/domain/repositories/daily_content_repository.dart';

/// Implementation of [DailyContentRepository]
class DailyContentRepositoryImpl implements DailyContentRepository {
  final DailyContentDataSource _dataSource;

  DailyContentRepositoryImpl(this._dataSource);

  @override
  Future<DailyContentEntity?> getRandomDua({
    required String languageCode,
    int maxTranslationLength = 150,
  }) {
    return _dataSource.getRandomDua(
      languageCode: languageCode,
      maxTranslationLength: maxTranslationLength,
    );
  }

  @override
  Future<DailyContentEntity?> getRandomHadith({
    int maxTranslationLength = 150,
  }) {
    return _dataSource.getRandomHadith(
      maxTranslationLength: maxTranslationLength,
    );
  }

  @override
  Future<DailyContentEntity?> getRandomAyah({
    int maxTranslationLength = 150,
  }) {
    return _dataSource.getRandomAyah(
      maxTranslationLength: maxTranslationLength,
    );
  }

  @override
  Future<List<DailyContentEntity>> getDailyContent({
    required String languageCode,
    int maxTranslationLength = 150,
  }) async {
    final List<DailyContentEntity> result = [];

    // Get one of each type: Dua, Hadith, Ayah
    final dua = await getRandomDua(
      languageCode: languageCode,
      maxTranslationLength: maxTranslationLength,
    );
    if (dua != null) result.add(dua);

    final hadith = await getRandomHadith(
      maxTranslationLength: maxTranslationLength,
    );
    if (hadith != null) result.add(hadith);

    final ayah = await getRandomAyah(
      maxTranslationLength: maxTranslationLength,
    );
    if (ayah != null) result.add(ayah);

    // Shuffle to randomize order
    result.shuffle();

    return result;
  }
}
