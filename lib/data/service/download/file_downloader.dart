import 'dart:io';

import 'package:dio/dio.dart';
import 'package:one_ummah/core/constants/download_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

/// Callback for download progress updates
/// [received] is the number of bytes received
/// [total] is the total number of bytes to download (-1 if unknown)
typedef DownloadProgressCallback = void Function(int received, int total);

/// Service for downloading files with progress tracking
class FileDownloader {
  // Use the configured Dio from service locator as fallback
  FileDownloader({Dio? dio}) : _dio = dio ?? locate<Dio>();

  final Dio _dio;

  /// Download a file from [url] to the application documents directory
  /// Returns the path to the downloaded file
  /// [onProgress] callback for progress updates
  Future<String> downloadFile({
    required String url,
    required String fileName,
    String? subDirectory,
    DownloadProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    String targetDir = appDocDir.path;

    if (subDirectory != null && subDirectory.isNotEmpty) {
      targetDir = p.join(targetDir, subDirectory);
      final Directory dir = Directory(targetDir);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
    }

    final String filePath = p.join(targetDir, fileName);
    final File targetFile = File(filePath);

    // Delete existing file if present
    if (await targetFile.exists()) {
      await targetFile.delete();
    }

    try {
      await _dio.download(
        url,
        filePath,
        cancelToken: cancelToken,
        onReceiveProgress: onProgress,
        options: Options(
          receiveTimeout: Duration(
            milliseconds: DownloadConstants.downloadTimeoutMs,
          ),
          sendTimeout: Duration(
            milliseconds: DownloadConstants.connectionTimeoutMs,
          ),
        ),
      );

      // Verify file was downloaded
      if (!await targetFile.exists()) {
        throw FileSystemException(
          'Download failed - file not created',
          filePath,
        );
      }

      return filePath;
    } on DioException catch (e) {
      // Clean up partial download
      if (await targetFile.exists()) {
        await targetFile.delete();
      }

      if (e.type == DioExceptionType.cancel) {
        throw Exception('Download cancelled');
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception(
          'Download timed out. Please check your internet connection.',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('No internet connection. Please check your network.');
      } else if (e.type == DioExceptionType.badResponse) {
        final code = e.response?.statusCode;
        throw Exception('Download failed (HTTP $code): $url');
      } else {
        throw Exception('Download failed: ${e.message}');
      }
    } catch (e) {
      // Clean up partial download
      if (await targetFile.exists()) {
        await targetFile.delete();
      }
      rethrow;
    }
  }

  /// Check if a file exists in the application documents directory
  Future<bool> fileExists({
    required String fileName,
    String? subDirectory,
  }) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    String targetDir = appDocDir.path;

    if (subDirectory != null && subDirectory.isNotEmpty) {
      targetDir = p.join(targetDir, subDirectory);
    }

    final String filePath = p.join(targetDir, fileName);
    return File(filePath).exists();
  }

  /// Get the file path in the application documents directory
  Future<String> getFilePath({
    required String fileName,
    String? subDirectory,
  }) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    String targetDir = appDocDir.path;

    if (subDirectory != null && subDirectory.isNotEmpty) {
      targetDir = p.join(targetDir, subDirectory);
    }

    return p.join(targetDir, fileName);
  }

  /// Delete a file from the application documents directory
  Future<void> deleteFile({
    required String fileName,
    String? subDirectory,
  }) async {
    final String filePath = await getFilePath(
      fileName: fileName,
      subDirectory: subDirectory,
    );
    final File file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// Cancel any ongoing download
  void dispose() {
    _dio.close();
  }
}
