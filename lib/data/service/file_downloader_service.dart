import 'dart:io';

import 'package:dio/dio.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:path_provider/path_provider.dart';

/// Service for downloading files with progress tracking
class FileDownloaderService {
  final Dio _dio;

  // Use the configured Dio from service locator as fallback
  FileDownloaderService({Dio? dio}) : _dio = dio ?? locate<Dio>();

  /// Download a file from URL to the specified path
  ///
  /// [url] - The URL to download from
  /// [savePath] - The path to save the file (can be relative or absolute)
  /// [onProgress] - Callback for download progress (0-100)
  /// [cancelToken] - Token to cancel the download
  Future<String> downloadFile({
    required String url,
    required String savePath,
    void Function(int percentage)? onProgress,
    CancelToken? cancelToken,
  }) async {
    String filePath;

    // Check if savePath is an absolute path
    if (savePath.startsWith('/')) {
      filePath = savePath;
    } else {
      // It's a relative path, prepend the application directory path
      final Directory appDir = await getApplicationDocumentsDirectory();
      filePath = '${appDir.path}/$savePath';
    }

    return await _downloadWithProgress(
      url: url,
      filePath: filePath,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
  }

  Future<String> _downloadWithProgress({
    required String url,
    required String filePath,
    void Function(int percentage)? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      // Ensure the directory exists
      final Directory directory = Directory(File(filePath).parent.path);
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      int lastReportedProgress = -1;

      await _dio.download(
        url,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final int percentage = ((received / total) * 100).floor();

            // Only update if progress changed by at least 1% or it's 100%
            if ((percentage - lastReportedProgress).abs() >= 1 ||
                percentage == 100 ||
                percentage == 0) {
              onProgress?.call(percentage);
              lastReportedProgress = percentage;
            }
          }
        },
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
        ),
      );

      // Verify file exists after download
      final File downloadedFile = File(filePath);
      if (!await downloadedFile.exists()) {
        throw Exception('Download failed - file does not exist at $filePath');
      }

      return filePath;
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) {
        rethrow;
      }
      throw Exception('Error downloading file: $e');
    }
  }

  /// Get the application documents directory path
  Future<String> getApplicationDirectoryPath() async {
    final Directory directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }
}
