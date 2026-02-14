package com.ihadis.one_ummah.widget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.widget.RemoteViews
import com.ihadis.one_ummah.MainActivity
import com.ihadis.one_ummah.R

class PrayerTimeWidgetSmallProvider : AppWidgetProvider() {

    companion object {
        const val ACTION_REFRESH = "com.ihadis.one_ummah.widget.ACTION_REFRESH_SMALL"

        fun updateAllWidgets(context: Context) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val componentName = ComponentName(context, PrayerTimeWidgetSmallProvider::class.java)
            val appWidgetIds = appWidgetManager.getAppWidgetIds(componentName)

            for (appWidgetId in appWidgetIds) {
                updateAppWidget(context, appWidgetManager, appWidgetId)
            }
        }

        fun updateAppWidget(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int) {
            val views = RemoteViews(context.packageName, R.layout.prayer_time_widget_small)
            val prefs = WidgetPreferences.getPrefs(context)

            // Apply theme
            applyTheme(context, views)

            // Get data from prefs (set by Flutter)
            val fajr = prefs.getString(WidgetPreferences.KEY_FAJR, "--:--") ?: "--:--"
            val dhuhr = prefs.getString(WidgetPreferences.KEY_DHUHR, "--:--") ?: "--:--"
            val asr = prefs.getString(WidgetPreferences.KEY_ASR, "--:--") ?: "--:--"
            val maghrib = prefs.getString(WidgetPreferences.KEY_MAGHRIB, "--:--") ?: "--:--"
            val isha = prefs.getString(WidgetPreferences.KEY_ISHA, "--:--") ?: "--:--"
            val currentPrayer = prefs.getString(WidgetPreferences.KEY_CURRENT_PRAYER, "") ?: ""
            val nextPrayer = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER, "") ?: ""
            val nextPrayerTime = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER_TIME, "--:--") ?: "--:--"
            val remainingTime = prefs.getString(WidgetPreferences.KEY_REMAINING_TIME, "") ?: ""

            // Set current prayer info
            val currentPrayerDisplay = if (currentPrayer.isNotEmpty()) currentPrayer else "Fajr"
            views.setTextViewText(R.id.tv_current_prayer_name, currentPrayerDisplay)

            // Set current prayer time based on current prayer
            val currentPrayerTime = when (currentPrayer.lowercase()) {
                "fajr" -> fajr
                "dhuhr" -> dhuhr
                "asr" -> asr
                "maghrib" -> maghrib
                "isha" -> isha
                else -> fajr
            }
            views.setTextViewText(R.id.tv_current_prayer_time, currentPrayerTime)

            // Set next prayer info
            val nextInfo = if (nextPrayer.isNotEmpty() && remainingTime.isNotEmpty()) {
                "Next: $nextPrayer in $remainingTime"
            } else if (nextPrayer.isNotEmpty()) {
                "Next: $nextPrayer at $nextPrayerTime"
            } else {
                "Next: --"
            }
            views.setTextViewText(R.id.tv_next_prayer_info, nextInfo)

            // Set prayer icon
            val iconRes = when (currentPrayer.lowercase()) {
                "fajr" -> R.drawable.ic_fajr
                "dhuhr" -> R.drawable.ic_dhuhr
                "asr" -> R.drawable.ic_asr
                "maghrib" -> R.drawable.ic_maghrib
                "isha" -> R.drawable.ic_isha
                else -> R.drawable.ic_fajr
            }
            views.setImageViewResource(R.id.iv_current_prayer_icon, iconRes)

            // Setup click listeners
            setupClickListeners(context, views, appWidgetId)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        private fun applyTheme(context: Context, views: RemoteViews) {
            val isDark = isDarkMode(context)
            if (isDark) {
                views.setInt(R.id.widget_container, "setBackgroundResource", R.drawable.widget_background_dark)
                views.setTextColor(R.id.tv_current_prayer_name, context.getColor(R.color.widget_text_primary_dark))
                views.setTextColor(R.id.tv_current_prayer_time, context.getColor(R.color.widget_text_primary_dark))
                views.setTextColor(R.id.tv_next_prayer_info, context.getColor(R.color.widget_text_secondary_dark))
            } else {
                views.setInt(R.id.widget_container, "setBackgroundResource", R.drawable.widget_background)
            }
        }

        private fun isDarkMode(context: Context): Boolean {
            return when (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) {
                Configuration.UI_MODE_NIGHT_YES -> true
                else -> false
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
            updateAllWidgets(context)
        }
    }
}
