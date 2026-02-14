import 'dart:convert';
import 'dart:io';

import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'package:one_ummah/features/quran/audio/data/reciters_data.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';

/// Local data source for audio caching and preferences
class AudioLocalDataSource {
  static const String _boxName = 'audio_cache';
  static const String _selectedReciterKey = 'selected_reciter';
  static const String _selectedReciterIdKey = 'selected_reciter_id';

  Box? _box;

  /// Initialize Hive box
  Future<void> init() async {
    if (_box != null && _box!.isOpen) return;
    _box = await Hive.openBox(_boxName);
  }

  /// Ensure box is initialized
  Future<Box> _getBox() async {
    if (_box == null || !_box!.isOpen) {
      await init();
    }
    return _box!;
  }

  /// Save selected reciter
  Future<void> saveSelectedReciter(ReciterEntity reciter) async {
    final box = await _getBox();
    await box.put(_selectedReciterIdKey, reciter.id.toString());
    await box.put(_selectedReciterKey, jsonEncode(reciter.toJson()));
  }

  /// Get selected reciter
  Future<ReciterEntity> getSelectedReciter() async {
    final box = await _getBox();

    // Try to get reciter ID first
    final reciterId = box.get(_selectedReciterIdKey);
    if (reciterId != null) {
      final id = int.tryParse(reciterId.toString());
      if (id != null) {
        final reciter = RecitersData.getReciterById(id);
        if (reciter != null) return reciter;
      }
    }

    // Try to get from stored JSON
    final reciterJson = box.get(_selectedReciterKey);
    if (reciterJson != null) {
      try {
        final Map<String, dynamic> json = jsonDecode(reciterJson);
        return ReciterEntity.fromJson(json);
      } catch (_) {}
    }

    // Return default reciter
    return RecitersData.defaultReciter;
  }

  /// Save downloaded surah path
  Future<void> saveSurahAudioPath(
    int surahId,
    int reciterId,
    String filePath,
  ) async {
    final box = await _getBox();
    final key = _generateAudioPathKey(surahId, reciterId);
    await box.put(key, filePath);

    // Also update the downloaded surah list
    await _addToDownloadedSurahs(surahId, reciterId);
  }

  /// Get local audio path for a surah
  Future<String?> getLocalAudioPath(int surahId, int reciterId) async {
    final box = await _getBox();
    final key = _generateAudioPathKey(surahId, reciterId);
    return box.get(key);
  }

  /// Check if surah audio is downloaded
  Future<bool> isSurahDownloaded(int surahId, int reciterId) async {
    final path = await getLocalAudioPath(surahId, reciterId);
    if (path == null) return false;

    final file = File(path);
    return await file.exists();
  }

  /// Delete surah audio
  Future<void> deleteSurahAudio(int surahId, int reciterId) async {
    final box = await _getBox();
    final path = await getLocalAudioPath(surahId, reciterId);

    if (path != null) {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }

    final key = _generateAudioPathKey(surahId, reciterId);
    await box.delete(key);

    // Update downloaded surah list
    await _removeFromDownloadedSurahs(surahId, reciterId);
  }

  /// Get list of downloaded surah IDs for a reciter
  Future<List<int>> getDownloadedSurahIds(int reciterId) async {
    final box = await _getBox();
    final key = _generateDownloadedSurahsKey(reciterId);
    final data = box.get(key);

    if (data == null) return [];

    try {
      final List<dynamic> list = jsonDecode(data);
      return list.map((e) => int.parse(e.toString())).toList();
    } catch (_) {
      return [];
    }
  }

  /// Get audio directory path
  Future<String> getAudioDirectoryPath(int reciterId) async {
    final docDir = await getApplicationDocumentsDirectory();
    final audioDir = Directory(
      p.join(docDir.path, 'audio', 'reciter_$reciterId'),
    );

    if (!await audioDir.exists()) {
      await audioDir.create(recursive: true);
    }

    return audioDir.path;
  }

  /// Generate audio file path for saving
  Future<String> generateAudioFilePath(int surahId, int reciterId) async {
    final audioDir = await getAudioDirectoryPath(reciterId);
    return p.join(audioDir, 'surah_$surahId.mp3');
  }

  String _generateAudioPathKey(int surahId, int reciterId) {
    return 'audio_path_${reciterId}_$surahId';
  }

  String _generateDownloadedSurahsKey(int reciterId) {
    return 'downloaded_surahs_$reciterId';
  }

  Future<void> _addToDownloadedSurahs(int surahId, int reciterId) async {
    final box = await _getBox();
    final key = _generateDownloadedSurahsKey(reciterId);
    final current = await getDownloadedSurahIds(reciterId);

    if (!current.contains(surahId)) {
      current.add(surahId);
      await box.put(key, jsonEncode(current));
    }
  }

  Future<void> _removeFromDownloadedSurahs(int surahId, int reciterId) async {
    final box = await _getBox();
    final key = _generateDownloadedSurahsKey(reciterId);
    final current = await getDownloadedSurahIds(reciterId);

    current.remove(surahId);
    await box.put(key, jsonEncode(current));
  }
}
