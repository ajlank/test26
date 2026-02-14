import 'package:dio/dio.dart';

import 'package:one_ummah/features/quran/audio/data/data_sources/audio_local_data_source.dart';
import 'package:one_ummah/features/quran/audio/data/data_sources/audio_remote_data_source.dart';
import 'package:one_ummah/features/quran/audio/data/reciters_data.dart';
import 'package:one_ummah/features/quran/audio/data/services/reciter_database_manager.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/audio_file_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/verse_timing_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/repositories/audio_repository.dart';

/// Implementation of AudioRepository
class AudioRepositoryImpl implements AudioRepository {
  final AudioLocalDataSource _localDataSource;
  final AudioRemoteDataSource _remoteDataSource;

  AudioRepositoryImpl(this._localDataSource, this._remoteDataSource);

  @override
  Future<List<ReciterEntity>> getReciters() async {
    return RecitersData.popularReciters;
  }

  @override
  Future<ReciterEntity> getSelectedReciter() async {
    return await _localDataSource.getSelectedReciter();
  }

  @override
  Future<void> saveSelectedReciter(ReciterEntity reciter) async {
    await _localDataSource.saveSelectedReciter(reciter);
  }

  @override
  Future<AudioFileEntity> getAudioFile(int surahId, int reciterId) async {
    return await _remoteDataSource.getAudioFile(surahId, reciterId);
  }

  @override
  Future<List<VerseTimingEntity>> getVerseTimings(
    int surahId,
    int reciterId,
  ) async {
    // Ensure reciter database is available
    final exists = await ReciterDatabaseManager.doesReciterDatabaseExist(
      reciterId,
    );
    if (!exists) {
      final success = await ReciterDatabaseManager.downloadReciterDatabase(
        reciterId,
      );
      if (!success) {
        return [];
      }
    }

    return await ReciterDatabaseManager.getVerseTimingsBySurahId(
      reciterId,
      surahId,
    );
  }

  @override
  Future<bool> isSurahDownloaded(int surahId, int reciterId) async {
    return await _localDataSource.isSurahDownloaded(surahId, reciterId);
  }

  @override
  Future<String> downloadSurahAudio(
    int surahId,
    int reciterId, {
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    // Get audio file info
    final audioFile = await getAudioFile(surahId, reciterId);

    // Generate local save path
    final savePath = await _localDataSource.generateAudioFilePath(
      surahId,
      reciterId,
    );

    // Download the file
    await _remoteDataSource.downloadAudioFile(
      audioFile.audioLink,
      savePath,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );

    // Save path to local cache
    await _localDataSource.saveSurahAudioPath(surahId, reciterId, savePath);

    return savePath;
  }

  @override
  Future<void> deleteSurahAudio(int surahId, int reciterId) async {
    await _localDataSource.deleteSurahAudio(surahId, reciterId);
  }

  @override
  Future<String?> getLocalAudioPath(int surahId, int reciterId) async {
    return await _localDataSource.getLocalAudioPath(surahId, reciterId);
  }

  @override
  Future<List<int>> getDownloadedSurahIds(int reciterId) async {
    return await _localDataSource.getDownloadedSurahIds(reciterId);
  }

  @override
  Future<bool> isReciterDatabaseDownloaded(int reciterId) async {
    return await ReciterDatabaseManager.doesReciterDatabaseExist(reciterId);
  }

  @override
  Future<bool> downloadReciterDatabase(int reciterId) async {
    return await ReciterDatabaseManager.downloadReciterDatabase(reciterId);
  }
}
