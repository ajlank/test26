import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/settings/translation_selection/data/models/translation_config_model.dart';

abstract class TranslationLocalDataSource {
  Future<TranslationConfigModel> loadTranslationConfig();
  Future<void> saveSelectedTranslations(List<String> selections);
  Future<List<String>> getSelectedTranslations();
  Future<void> saveDownloadedTranslations(List<String> fileNames);
  Future<List<String>> getDownloadedTranslations();
}

class TranslationLocalDataSourceImpl implements TranslationLocalDataSource {
  static const String _configPath = 'assets/json/trans_tafseer.json';
  final LocalCacheService _cacheService;

  TranslationLocalDataSourceImpl(this._cacheService);

  @override
  Future<TranslationConfigModel> loadTranslationConfig() async {
    try {
      final jsonString = await rootBundle.loadString(_configPath);
      final jsonData = json.decode(jsonString) as Map<String, dynamic>;
      return TranslationConfigModel.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load translation config: $e');
    }
  }

  @override
  Future<void> saveSelectedTranslations(List<String> selections) async {
    await _cacheService.saveData(
      key: CacheKeys.selectedTranslations,
      value: selections,
    );
  }

  @override
  Future<List<String>> getSelectedTranslations() async {
    final List<dynamic>? cached = _cacheService.getData(
      key: CacheKeys.selectedTranslations,
    );

    if (cached == null) {
      return ['en_sahih'];
    }

    return List<String>.from(cached);
  }

  @override
  Future<void> saveDownloadedTranslations(List<String> fileNames) async {
    await _cacheService.saveData(
      key: CacheKeys.downloadedTranslations,
      value: fileNames,
    );
  }

  @override
  Future<List<String>> getDownloadedTranslations() async {
    final List<dynamic>? cached = _cacheService.getData(
      key: CacheKeys.downloadedTranslations,
    );

    if (cached == null) return [];

    return List<String>.from(cached);
  }
}
