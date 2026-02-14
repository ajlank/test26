package com.ihadis.one_ummah

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.ihadis.one_ummah.widget.WidgetPreferences
import com.ihadis.one_ummah.widget.PrayerTimeWidgetProvider
import com.ihadis.one_ummah.widget.PrayerTimeWidgetSmallProvider
import com.ihadis.one_ummah.widget.WidgetUpdateScheduler
import com.ihadis.one_ummah.notification.PrayerTimeNotificationService

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.ihadis.one_ummah/widget"
    private val NOTIFICATION_CHANNEL = "com.ihadis.one_ummah/notification"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Widget Method Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "updatePrayerTimes" -> {
                    @Suppress("UNCHECKED_CAST")
                    val args = call.arguments as? Map<String, Any>
                    if (args != null) {
                        savePrayerTimesToPrefs(args)
                        updateAllWidgets()
                        // Also update notification if enabled
                        PrayerTimeNotificationService.updateNotification(this)
                        result.success(null)
                    } else {
                        result.error("INVALID_ARGS", "Arguments must be a map", null)
                    }
                }
                "refreshWidget" -> {
                    updateAllWidgets()
                    WidgetUpdateScheduler.triggerImmediateUpdate(this)
                    // Also update notification if enabled
                    PrayerTimeNotificationService.updateNotification(this)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Notification Method Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NOTIFICATION_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "setNotificationEnabled" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    PrayerTimeNotificationService.setNotificationEnabled(this, enabled)
                    result.success(null)
                }
                "isNotificationEnabled" -> {
                    val enabled = PrayerTimeNotificationService.isNotificationEnabled(this)
                    result.success(enabled)
                }
                "showNotification" -> {
                    PrayerTimeNotificationService.showNotification(this)
                    result.success(null)
                }
                "cancelNotification" -> {
                    PrayerTimeNotificationService.cancelNotification(this)
                    result.success(null)
                }
                "updateNotification" -> {
                    PrayerTimeNotificationService.updateNotification(this)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun savePrayerTimesToPrefs(data: Map<String, Any>) {
        val prefs = WidgetPreferences.getPrefs(this)
        prefs.edit().apply {
            putString(WidgetPreferences.KEY_FAJR, data["fajr"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_SUNRISE, data["sunrise"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_DHUHR, data["dhuhr"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_ASR, data["asr"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_MAGHRIB, data["maghrib"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_ISHA, data["isha"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_CURRENT_PRAYER, data["currentPrayer"] as? String ?: "")
            putString(WidgetPreferences.KEY_NEXT_PRAYER, data["nextPrayer"] as? String ?: "")
            putString(WidgetPreferences.KEY_NEXT_PRAYER_TIME, data["nextPrayerTime"] as? String ?: "--:--")
            putString(WidgetPreferences.KEY_REMAINING_TIME, data["remainingTime"] as? String ?: "")
            putString(WidgetPreferences.KEY_REMAINING_TIME_FORMATTED, data["remainingTimeFormatted"] as? String ?: "00:00:00")
            putString(WidgetPreferences.KEY_ISLAMIC_DATE, data["islamicDate"] as? String ?: "--")
            putString(WidgetPreferences.KEY_GREGORIAN_DATE, data["gregorianDate"] as? String ?: "")
            putInt(WidgetPreferences.KEY_PROGRESS_PERCENTAGE, (data["progressPercentage"] as? Int) ?: 65)
            putString(WidgetPreferences.KEY_LOCATION, data["location"] as? String ?: "--")
            putFloat(WidgetPreferences.KEY_LATITUDE, (data["latitude"] as? Double)?.toFloat() ?: 23.8103f)
            putFloat(WidgetPreferences.KEY_LONGITUDE, (data["longitude"] as? Double)?.toFloat() ?: 90.4125f)
            putLong(WidgetPreferences.KEY_LAST_UPDATE, System.currentTimeMillis())
            // Save localized strings
            putString(WidgetPreferences.KEY_LOCALIZED_NEXT, data["localizedNext"] as? String ?: "Next:")
            putString(WidgetPreferences.KEY_LOCALIZED_FAJR, data["localizedFajr"] as? String ?: "Fajr")
            putString(WidgetPreferences.KEY_LOCALIZED_DHUHR, data["localizedDhuhr"] as? String ?: "Dhuhr")
            putString(WidgetPreferences.KEY_LOCALIZED_ASR, data["localizedAsr"] as? String ?: "Asr")
            putString(WidgetPreferences.KEY_LOCALIZED_MAGHRIB, data["localizedMaghrib"] as? String ?: "Maghrib")
            putString(WidgetPreferences.KEY_LOCALIZED_ISHA, data["localizedIsha"] as? String ?: "Isha")
            apply()
        }
    }

    private fun updateAllWidgets() {
        PrayerTimeWidgetProvider.updateAllWidgets(this)
        PrayerTimeWidgetSmallProvider.updateAllWidgets(this)
    }
}
