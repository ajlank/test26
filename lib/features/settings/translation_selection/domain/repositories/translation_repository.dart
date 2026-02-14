import 'package:dio/dio.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';

abstract class TranslationRepository {
  Future<List<TranslationFileEntity>> getAllTranslations();
  Future<List<TranslationFileEntity>> getTranslationsForLanguage(
    String languageCode,
  );
  Future<List<String>> getLanguageCodes();
  Future<List<String>> getSelectedTranslations();
  Future<void> selectTranslation(String fileName);
  Future<void> unselectTranslation(String fileName);
  Future<bool> isTranslationDownloaded(String fileName);
  Future<List<String>> getDownloadedTranslations();
  Future<void> downloadTranslation({
    required TranslationFileEntity translation,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  });
  Future<void> deleteTranslation(String fileName);
  Future<String?> getTranslationText({
    required String fileName,
    required int surahId,
    required int ayahId,
  });
}
