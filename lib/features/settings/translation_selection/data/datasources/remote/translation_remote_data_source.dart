import 'dart:io';
import 'package:dio/dio.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_database_service.dart';

abstract class TranslationRemoteDataSource {
  Future<void> downloadTranslation({
    required String fileName,
    required String downloadUrl,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  });
}

class TranslationRemoteDataSourceImpl implements TranslationRemoteDataSource {
  final Dio dio;

  TranslationRemoteDataSourceImpl(this.dio);

  @override
  Future<void> downloadTranslation({
    required String fileName,
    required String downloadUrl,
    required void Function(double progress) onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final savePath = await TranslationDatabase.getDatabaseFilePath(fileName);

      await dio.download(
        downloadUrl,
        savePath,
        cancelToken: cancelToken,
        onReceiveProgress: (received, total) {
          if (total > 0) {
            final progress = received / total;
            onProgress(progress);
          }
        },
        options: Options(
          receiveTimeout: const Duration(minutes: 5),
          sendTimeout: const Duration(minutes: 5),
        ),
      );

      final file = File(savePath);
      if (!await file.exists()) {
        throw Exception('Download completed but file not found');
      }

      final fileSize = await file.length();
      if (fileSize == 0) {
        await file.delete();
        throw Exception('Downloaded file is empty');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        throw Exception('Download cancelled');
      }
      throw Exception('Download failed: ${e.message}');
    } catch (e) {
      throw Exception('Download failed: $e');
    }
  }
}
