import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class LocalCacheService {
  static const String _boxName = 'one_ummah_cache';
  static Box<Object>? _box;

  static Future<void> setUp() async {
    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);
    _box = await Hive.openBox<Object>(_boxName);
  }

  Future<void> saveData<T extends Object>({
    required String key,
    required T value,
  }) async {
    await _box?.put(key, value);
  }

  T? getData<T>({required String key}) {
    final dynamic data = _box?.get(key);
    if (data == null) return null;
    // Handle int conversion (Hive sometimes stores as different int types)
    if (T == int && data is num) {
      return data.toInt() as T;
    }
    // Handle double conversion
    if (T == double && data is num) {
      return data.toDouble() as T;
    }
    // Try direct cast
    if (data is T) {
      return data;
    }
    // Type mismatch - return null instead of crashing
    return null;
  }

  Future<void> deleteData({required String key}) async {
    await _box?.delete(key);
  }

  Future<void> clearAll() async {
    await _box?.clear();
  }
}

class CacheKeys {
  static const String selectedTranslations = 'selected_translations_key';
  static const String downloadedTranslations = 'downloaded_translations_key';
  static const String lastRead = 'last_read_key';
  static const String duaLastRead = 'dua_last_read_key';
  static const String hadithLastRead = 'hadith_last_read_key';
  static const String showTajweed = 'show_tajweed_key';
  static const String appLanguageCode = 'app_language_code_key';
  static const String selectedDuaLanguage = 'selected_dua_language_key';
  static const String selectedHadithLanguage = 'selected_hadith_language_key';
  static const String wordByWordLanguage = 'word_by_word_language_key';

  // Authentication
  static const String userId = 'user_id_key';
  static const String userEmail = 'user_email_key';

  // Prayer Settings
  static const String prayerLatitude = 'prayer_latitude_key';
  static const String prayerLongitude = 'prayer_longitude_key';
  static const String prayerLocationName = 'prayer_location_name_key';
  static const String prayerCountryIso = 'prayer_country_iso_key';
  static const String prayerUtcOffsetMinutes = 'prayer_utc_offset_minutes_key';
  static const String prayerAutoDetect = 'prayer_auto_detect_key';
  static const String prayerCalculationMethod = 'prayer_calculation_method_key';
  static const String prayerUseAppRecommended =
      'prayer_use_app_recommended_key';
  static const String prayerAsrMethod = 'prayer_asr_method_key';
  static const String prayerFajrCorrection = 'prayer_fajr_correction_key';
  static const String prayerSunriseCorrection = 'prayer_sunrise_correction_key';
  static const String prayerDhuhrCorrection = 'prayer_dhuhr_correction_key';
  static const String prayerAsrCorrection = 'prayer_asr_correction_key';
  static const String prayerMaghribCorrection = 'prayer_maghrib_correction_key';
  static const String prayerIshaCorrection = 'prayer_isha_correction_key';
  static const String prayerHighLatitude = 'prayer_high_latitude_key';
  static const String prayerDstMode = 'prayer_dst_mode_key';
  static const String prayerImsakMinutes = 'prayer_imsak_minutes_key';

  // Notification Settings
  static const String prayerNotificationBarEnabled =
      'prayer_notification_bar_enabled_key';
}
