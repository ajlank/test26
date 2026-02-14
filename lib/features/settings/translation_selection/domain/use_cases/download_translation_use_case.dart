import 'package:dio/dio.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class DownloadTranslationUseCase {
  final TranslationRepository repository;

  DownloadTranslationUseCase(this.repository);

  Future<void> execute({
    required TranslationFileEntity translation,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  }) async {
    return await repository.downloadTranslation(
      translation: translation,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
  }
}
