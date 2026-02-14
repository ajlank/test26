import 'package:dio/dio.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_database_service.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_local_data_source.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/remote/translation_remote_data_source.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class TranslationRepositoryImpl implements TranslationRepository {
  final TranslationLocalDataSource localDataSource;
  final TranslationRemoteDataSource remoteDataSource;
  final Map<String, TranslationDatabase> _openDatabases = {};

  TranslationRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<List<TranslationFileEntity>> getAllTranslations() async {
    final config = await localDataSource.loadTranslationConfig();
    return config
        .getAllTranslations()
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Future<List<TranslationFileEntity>> getTranslationsForLanguage(
    String languageCode,
  ) async {
    final config = await localDataSource.loadTranslationConfig();
    return config
        .getTranslationsForLanguage(languageCode)
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Future<List<String>> getLanguageCodes() async {
    final config = await localDataSource.loadTranslationConfig();
    return config.getLanguageCodes();
  }

  @override
  Future<List<String>> getSelectedTranslations() async {
    return await localDataSource.getSelectedTranslations();
  }

  @override
  Future<void> selectTranslation(String fileName) async {
    final current = await localDataSource.getSelectedTranslations();
    if (!current.contains(fileName) && current.length < 3) {
      current.add(fileName);
      await localDataSource.saveSelectedTranslations(current);
    }
  }

  @override
  Future<void> unselectTranslation(String fileName) async {
    final current = await localDataSource.getSelectedTranslations();
    current.remove(fileName);
    await localDataSource.saveSelectedTranslations(current);
  }

  @override
  Future<bool> isTranslationDownloaded(String fileName) async {
    if (fileName == 'en_sahih' || fileName == 'bn_bayaan') {
      return true;
    }
    return await TranslationDatabase.translationExists(fileName);
  }

  @override
  Future<List<String>> getDownloadedTranslations() async {
    final cached = await localDataSource.getDownloadedTranslations();

    final verified = <String>[];
    for (final fileName in cached) {
      if (await TranslationDatabase.translationExists(fileName)) {
        verified.add(fileName);
      }
    }

    if (verified.length != cached.length) {
      await localDataSource.saveDownloadedTranslations(verified);
    }

    return verified;
  }

  @override
  Future<void> downloadTranslation({
    required TranslationFileEntity translation,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  }) async {
    await remoteDataSource.downloadTranslation(
      fileName: translation.fileName,
      downloadUrl: translation.link,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );

    final downloaded = await localDataSource.getDownloadedTranslations();
    if (!downloaded.contains(translation.fileName)) {
      downloaded.add(translation.fileName);
      await localDataSource.saveDownloadedTranslations(downloaded);
    }
  }

  @override
  Future<void> deleteTranslation(String fileName) async {
    await TranslationDatabase.deleteTranslation(fileName);

    final downloaded = await localDataSource.getDownloadedTranslations();
    downloaded.remove(fileName);
    await localDataSource.saveDownloadedTranslations(downloaded);

    _openDatabases.remove(fileName);
  }

  @override
  Future<String?> getTranslationText({
    required String fileName,
    required int surahId,
    required int ayahId,
  }) async {
    if (!_openDatabases.containsKey(fileName)) {
      _openDatabases[fileName] = TranslationDatabase(fileName);
    }

    final db = _openDatabases[fileName]!;
    return await db.getTranslation(surahId: surahId, ayahId: ayahId);
  }

  void dispose() {
    for (final db in _openDatabases.values) {
      db.close();
    }
    _openDatabases.clear();
  }
}
