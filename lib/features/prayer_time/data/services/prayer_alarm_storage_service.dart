import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';

/// Cache keys for prayer alarm settings
class PrayerAlarmCacheKeys {
  static const String _prefix = 'prayer_alarm_';

  static String forPrayer(PrayerType type) => '$_prefix${type.name}';
}

/// Service to store and retrieve prayer alarm settings from local cache
class PrayerAlarmStorageService {
  final LocalCacheService _cacheService;

  PrayerAlarmStorageService({required LocalCacheService cacheService})
      : _cacheService = cacheService;

  /// Get alarm settings for a specific prayer
  PrayerAlarmSettings getAlarmSettings(PrayerType prayerType) {
    final key = PrayerAlarmCacheKeys.forPrayer(prayerType);
    final jsonString = _cacheService.getData<String>(key: key);

    if (jsonString == null) {
      return PrayerAlarmSettings(prayerType: prayerType);
    }

    try {
      return PrayerAlarmSettings.fromJsonString(jsonString);
    } catch (_) {
      return PrayerAlarmSettings(prayerType: prayerType);
    }
  }

  /// Save alarm settings for a specific prayer
  Future<void> saveAlarmSettings(PrayerAlarmSettings settings) async {
    final key = PrayerAlarmCacheKeys.forPrayer(settings.prayerType);
    await _cacheService.saveData(key: key, value: settings.toJsonString());
  }

  /// Get all prayer alarm settings
  Map<PrayerType, PrayerAlarmSettings> getAllAlarmSettings() {
    final Map<PrayerType, PrayerAlarmSettings> settings = {};

    // Only get settings for the 5 daily prayers (excluding sunrise and sunset)
    final prayerTypes = [
      PrayerType.fajr,
      PrayerType.dhuhr,
      PrayerType.asr,
      PrayerType.maghrib,
      PrayerType.isha,
    ];

    for (final type in prayerTypes) {
      settings[type] = getAlarmSettings(type);
    }

    return settings;
  }

  /// Check if alarm is enabled for a specific prayer
  bool isAlarmEnabled(PrayerType prayerType) {
    return getAlarmSettings(prayerType).isEnabled;
  }

  /// Toggle alarm enabled state for a specific prayer
  Future<PrayerAlarmSettings> toggleAlarmEnabled(PrayerType prayerType) async {
    final currentSettings = getAlarmSettings(prayerType);
    final newSettings = currentSettings.copyWith(
      isEnabled: !currentSettings.isEnabled,
    );
    await saveAlarmSettings(newSettings);
    return newSettings;
  }

  /// Clear all alarm settings
  Future<void> clearAllAlarmSettings() async {
    final prayerTypes = [
      PrayerType.fajr,
      PrayerType.dhuhr,
      PrayerType.asr,
      PrayerType.maghrib,
      PrayerType.isha,
    ];

    for (final type in prayerTypes) {
      final key = PrayerAlarmCacheKeys.forPrayer(type);
      await _cacheService.deleteData(key: key);
    }
  }
}
