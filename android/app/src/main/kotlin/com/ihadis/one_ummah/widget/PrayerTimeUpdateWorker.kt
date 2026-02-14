package com.ihadis.one_ummah.widget

import android.content.Context
import android.util.Log
import androidx.work.CoroutineWorker
import androidx.work.WorkerParameters
import com.batoulapps.adhan.Prayer
import java.text.SimpleDateFormat
import java.util.*

class PrayerTimeUpdateWorker(
    context: Context,
    params: WorkerParameters
) : CoroutineWorker(context, params) {

    companion object {
        private const val TAG = "PrayerTimeUpdateWorker"
    }

    override suspend fun doWork(): Result {
        return try {
            Log.d(TAG, "Starting prayer time update")
            val prefs = WidgetPreferences.getPrefs(applicationContext)
            val lat = prefs.getFloat(WidgetPreferences.KEY_LATITUDE, 23.8103f)
            val lng = prefs.getFloat(WidgetPreferences.KEY_LONGITUDE, 90.4125f)

            val calculator = PrayerTimeCalculator()
            val now = Date()
            val prayerTimes = calculator.calculatePrayerTimes(lat.toDouble(), lng.toDouble(), now)

            val timeFormat = SimpleDateFormat("h:mm a", Locale.getDefault())
            val gregorianFormat = SimpleDateFormat("EEEE, MMM d yyyy", Locale.getDefault())

            // Calculate remaining time to next prayer
            val remainingTimeData = calculateRemainingTime(prayerTimes.nextPrayerTime, now)

            // Calculate progress percentage
            val progressPercentage = calculateProgressPercentage(
                prayerTimes.currentPrayer,
                prayerTimes,
                now
            )

            // Get Islamic date (Hijri)
            val islamicDate = getIslamicDate(now)

            prefs.edit().apply {
                putString(WidgetPreferences.KEY_FAJR, timeFormat.format(prayerTimes.fajr))
                putString(WidgetPreferences.KEY_DHUHR, timeFormat.format(prayerTimes.dhuhr))
                putString(WidgetPreferences.KEY_ASR, timeFormat.format(prayerTimes.asr))
                putString(WidgetPreferences.KEY_MAGHRIB, timeFormat.format(prayerTimes.maghrib))
                putString(WidgetPreferences.KEY_ISHA, timeFormat.format(prayerTimes.isha))
                putString(WidgetPreferences.KEY_CURRENT_PRAYER, calculator.getPrayerName(prayerTimes.currentPrayer))
                putString(WidgetPreferences.KEY_NEXT_PRAYER, calculator.getPrayerName(prayerTimes.nextPrayer))
                if (prayerTimes.nextPrayerTime != null) {
                    putString(WidgetPreferences.KEY_NEXT_PRAYER_TIME, timeFormat.format(prayerTimes.nextPrayerTime))
                }
                putString(WidgetPreferences.KEY_REMAINING_TIME, remainingTimeData.first)
                putString(WidgetPreferences.KEY_REMAINING_TIME_FORMATTED, remainingTimeData.second)
                putInt(WidgetPreferences.KEY_PROGRESS_PERCENTAGE, progressPercentage)
                putString(WidgetPreferences.KEY_ISLAMIC_DATE, islamicDate)
                putString(WidgetPreferences.KEY_GREGORIAN_DATE, gregorianFormat.format(now))
                putLong(WidgetPreferences.KEY_LAST_UPDATE, System.currentTimeMillis())
                apply()
            }

            Log.d(TAG, "Prayer times updated - remaining: ${remainingTimeData.first}, progress: $progressPercentage%")

            // Update both widget variants
            PrayerTimeWidgetProvider.updateAllWidgets(applicationContext)
            PrayerTimeWidgetSmallProvider.updateAllWidgets(applicationContext)

            Result.success()
        } catch (e: Exception) {
            Log.e(TAG, "Error updating prayer times", e)
            Result.retry()
        }
    }

    private fun calculateRemainingTime(nextPrayerTime: Date?, now: Date): Pair<String, String> {
        if (nextPrayerTime == null) {
            return Pair("--", "00:00")
        }

        val diffMillis = nextPrayerTime.time - now.time
        if (diffMillis <= 0) {
            return Pair("--", "00:00")
        }

        val totalMinutes = (diffMillis / 1000 / 60).toInt()
        val hours = totalMinutes / 60
        val minutes = totalMinutes % 60

        // Format like "59m" or "1h 30m"
        val remainingTime = when {
            hours > 0 && minutes > 0 -> "${hours}h ${minutes}m"
            hours > 0 -> "${hours}h"
            else -> "${minutes}m"
        }

        // Format like "01:30" (HH:mm)
        val remainingTimeFormatted = String.format(Locale.getDefault(), "%02d:%02d", hours, minutes)

        return Pair(remainingTime, remainingTimeFormatted)
    }

    private fun calculateProgressPercentage(
        currentPrayer: Prayer?,
        prayerTimes: DailyPrayerTimesData,
        now: Date
    ): Int {
        if (currentPrayer == null) return 0

        val currentPrayerTime = when (currentPrayer) {
            Prayer.FAJR -> prayerTimes.fajr
            Prayer.SUNRISE -> prayerTimes.sunrise
            Prayer.DHUHR -> prayerTimes.dhuhr
            Prayer.ASR -> prayerTimes.asr
            Prayer.MAGHRIB -> prayerTimes.maghrib
            Prayer.ISHA -> prayerTimes.isha
            else -> return 0
        }

        val nextPrayerTime = prayerTimes.nextPrayerTime ?: return 100

        val totalDuration = nextPrayerTime.time - currentPrayerTime.time
        val elapsed = now.time - currentPrayerTime.time

        if (totalDuration <= 0) return 0

        val percentage = ((elapsed.toDouble() / totalDuration) * 100).toInt()
        return percentage.coerceIn(0, 100)
    }

    private fun getIslamicDate(date: Date): String {
        return try {
            val calendar = Calendar.getInstance()
            calendar.time = date

            val islamicCalendar = android.icu.util.IslamicCalendar()
            islamicCalendar.timeInMillis = date.time

            val day = islamicCalendar.get(Calendar.DAY_OF_MONTH)
            val month = islamicCalendar.get(Calendar.MONTH)
            val year = islamicCalendar.get(Calendar.YEAR)

            val monthNames = arrayOf(
                "Muharram", "Safar", "Rabi' al-Awwal", "Rabi' al-Thani",
                "Jumada al-Awwal", "Jumada al-Thani", "Rajab", "Sha'ban",
                "Ramadan", "Shawwal", "Dhu al-Qi'dah", "Dhu al-Hijjah"
            )

            "$day ${monthNames[month]}, $year"
        } catch (e: Exception) {
            Log.e(TAG, "Error calculating Islamic date", e)
            "--"
        }
    }
}
