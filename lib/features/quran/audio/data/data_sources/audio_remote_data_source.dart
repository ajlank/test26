import 'package:dio/dio.dart';

import 'package:one_ummah/features/quran/audio/data/services/reciter_database_manager.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/audio_file_entity.dart';

/// Remote data source for fetching audio from quranmazid.com servers
class AudioRemoteDataSource {
  final Dio _dio;

  /// Fallback URL pattern for audio files
  static const String _fallbackUrlBase =
      'https://download.quranmazid.com/audio/fallback';

  AudioRemoteDataSource(this._dio);

  /// Get audio file info from reciter database
  Future<AudioFileEntity> getAudioFile(int surahId, int reciterId) async {
    // Ensure reciter database exists
    final exists = await ReciterDatabaseManager.doesReciterDatabaseExist(
      reciterId,
    );
    if (!exists) {
      final success = await ReciterDatabaseManager.downloadReciterDatabase(
        reciterId,
      );
      if (!success) {
        // Return fallback URL
        return AudioFileEntity(
          reciterId: reciterId,
          surahId: surahId,
          audioLink: '$_fallbackUrlBase/surah_$surahId.mp3',
        );
      }
    }

    // Get audio file from database
    final audioFile = await ReciterDatabaseManager.getAudioFileBySurahId(
      reciterId,
      surahId,
    );

    if (audioFile != null) {
      return audioFile;
    }

    // Return fallback URL if not found
    return AudioFileEntity(
      reciterId: reciterId,
      surahId: surahId,
      audioLink: '$_fallbackUrlBase/surah_$surahId.mp3',
    );
  }

  /// Download audio file to local storage
  Future<void> downloadAudioFile(
    String url,
    String savePath, {
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    await _dio.download(
      url,
      savePath,
      cancelToken: cancelToken,
      onReceiveProgress: (received, total) {
        if (total != -1 && onProgress != null) {
          onProgress(received / total);
        }
      },
    );
  }

  /// Check if reciter database is available
  Future<bool> isReciterDatabaseAvailable(int reciterId) async {
    return await ReciterDatabaseManager.doesReciterDatabaseExist(reciterId);
  }

  /// Download reciter database
  Future<bool> downloadReciterDatabase(int reciterId) async {
    return await ReciterDatabaseManager.downloadReciterDatabase(reciterId);
  }
}
