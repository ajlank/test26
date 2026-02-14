package com.ihadis.one_ummah.notification

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.os.Build
import android.widget.RemoteViews
import androidx.core.app.NotificationCompat
import com.ihadis.one_ummah.MainActivity
import com.ihadis.one_ummah.R
import com.ihadis.one_ummah.widget.WidgetPreferences

/**
 * Service to show a dismissible prayer times notification in the notification bar.
 * Similar to the home screen widget but as a notification.
 */
object PrayerTimeNotificationService {
    private const val CHANNEL_ID = "com.ihadis.one_ummah_prayer_notification_bar"
    private const val CHANNEL_NAME = "Prayer Times Notification"
    private const val CHANNEL_DESCRIPTION = "Shows current prayer times in the notification bar"
    const val NOTIFICATION_ID = 1001

    private const val PREFS_NAME = "prayer_notification_prefs"
    private const val KEY_NOTIFICATION_ENABLED = "notification_enabled"

    /**
     * Create the notification channel (required for Android O+)
     */
    fun createNotificationChannel(context: Context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                CHANNEL_NAME,
                NotificationManager.IMPORTANCE_LOW // Low importance = no sound, but visible
            ).apply {
                description = CHANNEL_DESCRIPTION
                setShowBadge(false)
                enableLights(false)
                enableVibration(false)
            }

            val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }

    /**
     * Check if notification is enabled in preferences
     */
    fun isNotificationEnabled(context: Context): Boolean {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        return prefs.getBoolean(KEY_NOTIFICATION_ENABLED, false)
    }

    /**
     * Set notification enabled state
     */
    fun setNotificationEnabled(context: Context, enabled: Boolean) {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        prefs.edit().putBoolean(KEY_NOTIFICATION_ENABLED, enabled).apply()

        if (enabled) {
            showNotification(context)
        } else {
            cancelNotification(context)
        }
    }

    /**
     * Show the prayer times notification
     */
    fun showNotification(context: Context) {
        if (!isNotificationEnabled(context)) return

        createNotificationChannel(context)

        val prefs = WidgetPreferences.getPrefs(context)

        // Get prayer times from shared preferences (same as widget)
        val fajr = prefs.getString(WidgetPreferences.KEY_FAJR, "--:--") ?: "--:--"
        val dhuhr = prefs.getString(WidgetPreferences.KEY_DHUHR, "--:--") ?: "--:--"
        val asr = prefs.getString(WidgetPreferences.KEY_ASR, "--:--") ?: "--:--"
        val maghrib = prefs.getString(WidgetPreferences.KEY_MAGHRIB, "--:--") ?: "--:--"
        val isha = prefs.getString(WidgetPreferences.KEY_ISHA, "--:--") ?: "--:--"
        val nextPrayer = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER, "Fajr") ?: "Fajr"
        val nextPrayerTime = prefs.getString(WidgetPreferences.KEY_NEXT_PRAYER_TIME, "--:--") ?: "--:--"

        // Get localized strings
        val localizedNext = prefs.getString(WidgetPreferences.KEY_LOCALIZED_NEXT, "Next:") ?: "Next:"
        val localizedFajr = prefs.getString(WidgetPreferences.KEY_LOCALIZED_FAJR, "Fajr") ?: "Fajr"
        val localizedDhuhr = prefs.getString(WidgetPreferences.KEY_LOCALIZED_DHUHR, "Dhuhr") ?: "Dhuhr"
        val localizedAsr = prefs.getString(WidgetPreferences.KEY_LOCALIZED_ASR, "Asr") ?: "Asr"
        val localizedMaghrib = prefs.getString(WidgetPreferences.KEY_LOCALIZED_MAGHRIB, "Maghrib") ?: "Maghrib"
        val localizedIsha = prefs.getString(WidgetPreferences.KEY_LOCALIZED_ISHA, "Isha") ?: "Isha"

        // Get localized next prayer name
        val localizedNextPrayer = getLocalizedPrayerName(nextPrayer, localizedFajr, localizedDhuhr, localizedAsr, localizedMaghrib, localizedIsha)

        // Create custom notification layout
        val notificationLayout = RemoteViews(context.packageName, R.layout.notification_prayer_times)
        val notificationLayoutExpanded = RemoteViews(context.packageName, R.layout.notification_prayer_times_expanded)

        // Set prayer times in collapsed view (with localized strings)
        notificationLayout.setTextViewText(R.id.tv_next_prayer_name, "$localizedNext $localizedNextPrayer")
        notificationLayout.setTextViewText(R.id.tv_next_prayer_time, nextPrayerTime)

        // Set prayer times in expanded view (with localized strings)
        notificationLayoutExpanded.setTextViewText(R.id.tv_next_prayer_name, "$localizedNext $localizedNextPrayer")
        notificationLayoutExpanded.setTextViewText(R.id.tv_next_prayer_time, nextPrayerTime)

        // Set individual prayer times with localized labels
        notificationLayoutExpanded.setTextViewText(R.id.tv_fajr_label, localizedFajr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_fajr_time, fajr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_dhuhr_label, localizedDhuhr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_dhuhr_time, dhuhr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_asr_label, localizedAsr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_asr_time, asr)
        notificationLayoutExpanded.setTextViewText(R.id.tv_maghrib_label, localizedMaghrib)
        notificationLayoutExpanded.setTextViewText(R.id.tv_maghrib_time, maghrib)
        notificationLayoutExpanded.setTextViewText(R.id.tv_isha_label, localizedIsha)
        notificationLayoutExpanded.setTextViewText(R.id.tv_isha_time, isha)

        // Highlight current/next prayer
        highlightNextPrayer(notificationLayoutExpanded, nextPrayer)

        // Create intent to open the app
        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            context,
            0,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        // Build the notification
        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.drawable.res_notification_icon)
            .setCustomContentView(notificationLayout)
            .setCustomBigContentView(notificationLayoutExpanded)
            .setStyle(NotificationCompat.DecoratedCustomViewStyle())
            .setContentIntent(pendingIntent)
            .setAutoCancel(false) // Don't dismiss on tap
            .setOngoing(false) // Allow user to dismiss
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setCategory(NotificationCompat.CATEGORY_STATUS)
            .build()

        val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        notificationManager.notify(NOTIFICATION_ID, notification)
    }

    /**
     * Cancel the notification
     */
    fun cancelNotification(context: Context) {
        val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        notificationManager.cancel(NOTIFICATION_ID)
    }

    /**
     * Update the notification if it's currently shown
     */
    fun updateNotification(context: Context) {
        if (isNotificationEnabled(context)) {
            showNotification(context)
        }
    }

    /**
     * Get localized prayer name based on the prayer key
     */
    private fun getLocalizedPrayerName(
        prayerKey: String,
        localizedFajr: String,
        localizedDhuhr: String,
        localizedAsr: String,
        localizedMaghrib: String,
        localizedIsha: String
    ): String {
        return when (prayerKey.lowercase()) {
            "fajr" -> localizedFajr
            "dhuhr" -> localizedDhuhr
            "asr" -> localizedAsr
            "maghrib" -> localizedMaghrib
            "isha" -> localizedIsha
            else -> prayerKey
        }
    }

    /**
     * Highlight the next prayer in the expanded notification
     */
    private fun highlightNextPrayer(views: RemoteViews, nextPrayer: String) {
        val highlightColor = Color.parseColor("#1B7D4E") // Primary green color
        val normalColor = Color.parseColor("#666666")

        // Reset all to normal color
        views.setTextColor(R.id.tv_fajr_label, normalColor)
        views.setTextColor(R.id.tv_fajr_time, normalColor)
        views.setTextColor(R.id.tv_dhuhr_label, normalColor)
        views.setTextColor(R.id.tv_dhuhr_time, normalColor)
        views.setTextColor(R.id.tv_asr_label, normalColor)
        views.setTextColor(R.id.tv_asr_time, normalColor)
        views.setTextColor(R.id.tv_maghrib_label, normalColor)
        views.setTextColor(R.id.tv_maghrib_time, normalColor)
        views.setTextColor(R.id.tv_isha_label, normalColor)
        views.setTextColor(R.id.tv_isha_time, normalColor)

        // Highlight the next prayer
        when (nextPrayer.lowercase()) {
            "fajr" -> {
                views.setTextColor(R.id.tv_fajr_label, highlightColor)
                views.setTextColor(R.id.tv_fajr_time, highlightColor)
            }
            "dhuhr" -> {
                views.setTextColor(R.id.tv_dhuhr_label, highlightColor)
                views.setTextColor(R.id.tv_dhuhr_time, highlightColor)
            }
            "asr" -> {
                views.setTextColor(R.id.tv_asr_label, highlightColor)
                views.setTextColor(R.id.tv_asr_time, highlightColor)
            }
            "maghrib" -> {
                views.setTextColor(R.id.tv_maghrib_label, highlightColor)
                views.setTextColor(R.id.tv_maghrib_time, highlightColor)
            }
            "isha" -> {
                views.setTextColor(R.id.tv_isha_label, highlightColor)
                views.setTextColor(R.id.tv_isha_time, highlightColor)
            }
        }
    }
}
