package com.ihadis.one_ummah.widget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.util.Log
import android.widget.RemoteViews
import com.ihadis.one_ummah.MainActivity
import com.ihadis.one_ummah.widget.CircularProgressHelper
import com.ihadis.one_ummah.widget.WidgetTextHelper
import com.ihadis.one_ummah.R
import java.text.SimpleDateFormat
import java.util.*

class PrayerTimeWidgetProvider : AppWidgetProvider() {

    companion object {
        private const val TAG = "PrayerTimeWidget"
        const val ACTION_REFRESH = "com.ihadis.one_ummah.widget.ACTION_REFRESH"

        fun updateAllWidgets(context: Context) {
            try {
                val appWidgetManager = AppWidgetManager.getInstance(context)
                val componentName = ComponentName(context, PrayerTimeWidgetProvider::class.java)
                val appWidgetIds = appWidgetManager.getAppWidgetIds(componentName)
                Log.d(TAG, "Updating ${appWidgetIds.size} widgets")

                for (appWidgetId in appWidgetIds) {
                    updateAppWidget(context, appWidgetManager, appWidgetId)
                }
            } catch (e: Exception) {
                Log.e(TAG, "Error updating all widgets", e)
            }
        }

        fun updateAppWidget(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int) {
            try {
                Log.d(TAG, "updateAppWidget START for widget $appWidgetId")
                val views = RemoteViews(context.packageName, R.layout.prayer_time_widget)
                Log.d(TAG, "RemoteViews created successfully")
                val prefs = WidgetPreferences.getPrefs(context)

                // Get data from prefs (set by Flutter)
                val fajr = prefs.getString(WidgetPreferences.KEY_FAJR, "--:--") ?: "--:--"
                val dhuhr = prefs.getString(WidgetPreferences.KEY_DHUHR, "--:--") ?: "--:--"
                val asr = prefs.getString(WidgetPreferences.KEY_ASR, "--:--") ?: "--:--"
                val maghrib = prefs.getString(WidgetPreferences.KEY_MAGHRIB, "--:--") ?: "--:--"
                val isha = prefs.getString(WidgetPreferences.KEY_ISHA, "--:--") ?: "--:--"
                val currentPrayer = prefs.getString(WidgetPreferences.KEY_CURRENT_PRAYER, "") ?: ""
                val nextPrayer = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER, "") ?: ""
                val nextPrayerTime = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER_TIME, "--:--") ?: "--:--"
                val islamicDate = prefs.getString(WidgetPreferences.KEY_ISLAMIC_DATE, "--") ?: "--"
                val location = prefs.getString(WidgetPreferences.KEY_LOCATION, "--") ?: "--"
                val remainingTime = prefs.getString(WidgetPreferences.KEY_REMAINING_TIME, "") ?: ""
                val remainingTimeFormatted = prefs.getString(WidgetPreferences.KEY_REMAINING_TIME_FORMATTED, "00:00:00") ?: "00:00:00"
                val progressPercentage = prefs.getInt(WidgetPreferences.KEY_PROGRESS_PERCENTAGE, 65)
                val gregorianDate = prefs.getString(WidgetPreferences.KEY_GREGORIAN_DATE, "") ?: getCurrentGregorianDate()

                // Generate circular progress bitmap
                val progressBitmap = CircularProgressHelper.createCircularProgressBitmap(
                    width = 240,  // 120dp * 2 for density
                    height = 240,
                    progress = progressPercentage,
                    backgroundColor = 0x33FFFFFF.toInt(),
                    foregroundColor = 0xFFFFFFFF.toInt()
                )
                Log.d(TAG, "Circular progress bitmap created: ${progressBitmap.width}x${progressBitmap.height}")
                views.setImageViewBitmap(R.id.iv_circular_progress, progressBitmap)

                // Set current prayer name and time combined (like Flutter design)
                val currentPrayerName = if (currentPrayer.isNotEmpty()) currentPrayer else "Dhuhr"
                val currentPrayerTime = when (currentPrayer.lowercase()) {
                    "fajr" -> fajr
                    "dhuhr" -> dhuhr
                    "asr" -> asr
                    "maghrib" -> maghrib
                    "isha" -> isha
                    else -> dhuhr
                }
                val combinedDisplay = "$currentPrayerName  $currentPrayerTime"

                // Create bitmap text with Poppins font for main elements
                val islamicDateBitmap = WidgetTextHelper.createTextBitmap(
                    context = context,
                    text = islamicDate,
                    textSizeSp = 17f,
                    textColor = 0xFFFFFFFF.toInt(),
                    fontWeight = WidgetTextHelper.FontWeight.SEMIBOLD
                )
                views.setImageViewBitmap(R.id.iv_islamic_date, islamicDateBitmap)

                val gregorianDateBitmap = WidgetTextHelper.createTextBitmap(
                    context = context,
                    text = gregorianDate,
                    textSizeSp = 13f,
                    textColor = 0xCCFFFFFF.toInt(),  // 80% opacity white
                    fontWeight = WidgetTextHelper.FontWeight.REGULAR
                )
                views.setImageViewBitmap(R.id.iv_gregorian_date, gregorianDateBitmap)

                val currentPrayerBitmap = WidgetTextHelper.createTextBitmap(
                    context = context,
                    text = combinedDisplay,  // "Dhuhr  12:00"
                    textSizeSp = 28f,
                    textColor = 0xFFF8F6D2.toInt(),  // widget_prayer_time_color
                    fontWeight = WidgetTextHelper.FontWeight.BOLD
                )
                views.setImageViewBitmap(R.id.iv_current_prayer_display, currentPrayerBitmap)

                // Set countdown pill (just the remaining time like Flutter)
                val pillText = if (remainingTime.isNotEmpty()) {
                    "In $remainingTime"
                } else {
                    "In --"
                }
                views.setTextViewText(R.id.tv_next_prayer_info, pillText)

                // Set circular countdown info (right side)
                val nextPrayerDisplay = if (nextPrayer.isNotEmpty()) nextPrayer else "Isha"
                views.setTextViewText(R.id.tv_next_prayer_name, nextPrayerDisplay)
                // Remove seconds from remaining time (show only HH:mm)
                val remainingTimeHHmm = if (remainingTimeFormatted.length >= 5) {
                    remainingTimeFormatted.substring(0, 5)
                } else {
                    remainingTimeFormatted
                }
                views.setTextViewText(R.id.tv_remaining_time, remainingTimeHHmm)

                // Set prayer times in bottom section
                views.setTextViewText(R.id.tv_fajr_time, fajr)
                views.setTextViewText(R.id.tv_dhuhr_time, dhuhr)
                views.setTextViewText(R.id.tv_asr_time, asr)
                views.setTextViewText(R.id.tv_maghrib_time, maghrib)
                views.setTextViewText(R.id.tv_isha_time, isha)

                // Highlight current prayer in bottom section
                highlightCurrentPrayer(context, views, currentPrayer)

                // Setup click listeners
                setupClickListeners(context, views, appWidgetId)

                Log.d(TAG, "About to update widget $appWidgetId")
                appWidgetManager.updateAppWidget(appWidgetId, views)
                Log.d(TAG, "Widget $appWidgetId updated successfully")
            } catch (e: Exception) {
                Log.e(TAG, "Error updating widget $appWidgetId: ${e.message}", e)
                e.printStackTrace()
            }
        }

        private fun getCurrentGregorianDate(): String {
            val sdf = SimpleDateFormat("EEEE, MMM d yyyy", Locale.getDefault())
            return sdf.format(Date())
        }

        private fun highlightCurrentPrayer(context: Context, views: RemoteViews, currentPrayer: String) {
            val primaryColor = context.getColor(R.color.widget_primary)
            val secondaryColor = context.getColor(R.color.widget_text_secondary)
            val primaryTextColor = context.getColor(R.color.widget_text_primary)

            // Prayer label views
            val labelViews = mapOf(
                "fajr" to R.id.tv_fajr_label,
                "dhuhr" to R.id.tv_dhuhr_label,
                "asr" to R.id.tv_asr_label,
                "maghrib" to R.id.tv_maghrib_label,
                "isha" to R.id.tv_isha_label
            )

            // Prayer time views
            val timeViews = mapOf(
                "fajr" to R.id.tv_fajr_time,
                "dhuhr" to R.id.tv_dhuhr_time,
                "asr" to R.id.tv_asr_time,
                "maghrib" to R.id.tv_maghrib_time,
                "isha" to R.id.tv_isha_time
            )

            val currentKey = currentPrayer.lowercase()

            // Set colors for all prayers
            for ((prayer, labelViewId) in labelViews) {
                val isActive = prayer == currentKey
                views.setTextColor(labelViewId, if (isActive) primaryColor else secondaryColor)
            }

            for ((prayer, timeViewId) in timeViews) {
                val isActive = prayer == currentKey
                views.setTextColor(timeViewId, if (isActive) primaryColor else primaryTextColor)
            }
        }

        private fun setupClickListeners(context: Context, views: RemoteViews, appWidgetId: Int) {
            // Click on widget opens app
            val openAppIntent = Intent(context, MainActivity::class.java)
            val openAppPendingIntent = PendingIntent.getActivity(
                context, 0, openAppIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_container, openAppPendingIntent)

            // Refresh button click
            val refreshIntent = Intent(context, PrayerTimeWidgetProvider::class.java).apply {
                action = ACTION_REFRESH
            }
            val refreshPendingIntent = PendingIntent.getBroadcast(
                context,
                appWidgetId,
                refreshIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.btn_refresh, refreshPendingIntent)
        }
    }

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        WidgetUpdateScheduler.scheduleUpdates(context)
    }

    override fun onDisabled(context: Context) {
        super.onDisabled(context)
        WidgetUpdateScheduler.cancelUpdates(context)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_REFRESH) {
            Log.d(TAG, "Refresh button clicked - triggering immediate update")
            // Trigger the worker to recalculate prayer times instead of just re-reading stale data
            WidgetUpdateScheduler.triggerImmediateUpdate(context)
        }
    }
}
