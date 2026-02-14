import 'package:flutter/services.dart';

/// Service to sync prayer time data with Android home screen widget
class WidgetDataService {
  static const _channel = MethodChannel('com.ihadis.one_ummah/widget');

  /// Update the widget with prayer time data
  Future<void> updateWidgetData({
    required String fajr,
    required String sunrise,
    required String dhuhr,
    required String asr,
    required String maghrib,
    required String isha,
    required String currentPrayer,
    required String nextPrayer,
    required String nextPrayerTime,
    required String remainingTime,
    required String remainingTimeFormatted,
    required String islamicDate,
    required String gregorianDate,
    required int progressPercentage,
    required String location,
    required double latitude,
    required double longitude,
    // Localized strings for notification
    String localizedNext = 'Next:',
    String localizedFajr = 'Fajr',
    String localizedDhuhr = 'Dhuhr',
    String localizedAsr = 'Asr',
    String localizedMaghrib = 'Maghrib',
    String localizedIsha = 'Isha',
  }) async {
    try {
      await _channel.invokeMethod('updatePrayerTimes', {
        'fajr': fajr,
        'sunrise': sunrise,
        'dhuhr': dhuhr,
        'asr': asr,
        'maghrib': maghrib,
        'isha': isha,
        'currentPrayer': currentPrayer,
        'nextPrayer': nextPrayer,
        'nextPrayerTime': nextPrayerTime,
        'remainingTime': remainingTime,
        'remainingTimeFormatted': remainingTimeFormatted,
        'islamicDate': islamicDate,
        'gregorianDate': gregorianDate,
        'progressPercentage': progressPercentage,
        'location': location,
        'latitude': latitude,
        'longitude': longitude,
        // Pass localized strings
        'localizedNext': localizedNext,
        'localizedFajr': localizedFajr,
        'localizedDhuhr': localizedDhuhr,
        'localizedAsr': localizedAsr,
        'localizedMaghrib': localizedMaghrib,
        'localizedIsha': localizedIsha,
      });
    } on PlatformException catch (_) {
      // Silently fail on non-Android platforms or if widget not available
    }
  }

  /// Request immediate widget refresh
  Future<void> refreshWidget() async {
    try {
      await _channel.invokeMethod('refreshWidget');
    } on PlatformException catch (_) {
      // Ignore errors
    }
  }
}
