import 'package:dio/dio.dart';
import 'package:one_ummah/data/service/file_downloader_service.dart';

/// Remote data source for downloading tafsir databases
class TafsirRemoteDataSource {
  final FileDownloaderService _fileDownloader;

  TafsirRemoteDataSource({FileDownloaderService? fileDownloader})
    : _fileDownloader = fileDownloader ?? FileDownloaderService();

  /// Download a tafsir database file
  ///
  /// [url] - The download URL
  /// [fileName] - The path to save the file
  /// [onProgress] - Callback for download progress (0-100)
  /// [cancelToken] - Token to cancel the download
  Future<void> downloadDatabase({
    required String url,
    required String fileName,
    void Function(int percentage)? onProgress,
    CancelToken? cancelToken,
  }) async {
    await _fileDownloader.downloadFile(
      url: url,
      savePath: fileName,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
  }
}
