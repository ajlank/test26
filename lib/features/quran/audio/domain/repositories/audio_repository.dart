import 'package:dio/dio.dart';

import 'package:one_ummah/features/quran/audio/domain/entities/audio_file_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/verse_timing_entity.dart';

/// Abstract repository interface for audio operations
abstract class AudioRepository {
  /// Get all available reciters
  Future<List<ReciterEntity>> getReciters();

  /// Get currently selected reciter
  Future<ReciterEntity> getSelectedReciter();

  /// Save selected reciter preference
  Future<void> saveSelectedReciter(ReciterEntity reciter);

  /// Get audio file info for a specific surah and reciter
  Future<AudioFileEntity> getAudioFile(int surahId, int reciterId);

  /// Get verse timings for synchronized playback
  Future<List<VerseTimingEntity>> getVerseTimings(int surahId, int reciterId);

  /// Check if a surah audio is downloaded for offline playback
  Future<bool> isSurahDownloaded(int surahId, int reciterId);

  /// Download surah audio for offline playback
  /// Returns the local file path
  Future<String> downloadSurahAudio(
    int surahId,
    int reciterId, {
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  });

  /// Delete downloaded surah audio
  Future<void> deleteSurahAudio(int surahId, int reciterId);

  /// Get local path for downloaded audio
  Future<String?> getLocalAudioPath(int surahId, int reciterId);

  /// Get list of downloaded surah IDs for a reciter
  Future<List<int>> getDownloadedSurahIds(int reciterId);

  /// Check if reciter database exists locally
  Future<bool> isReciterDatabaseDownloaded(int reciterId);

  /// Download reciter database (contains audio URLs and verse timings)
  Future<bool> downloadReciterDatabase(int reciterId);
}
