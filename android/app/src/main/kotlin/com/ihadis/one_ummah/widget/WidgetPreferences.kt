package com.ihadis.one_ummah.widget

import android.content.Context
import android.content.SharedPreferences

object WidgetPreferences {
    const val PREFS_NAME = "prayer_widget_prefs"

    const val KEY_FAJR = "fajr_time"
    const val KEY_SUNRISE = "sunrise_time"
    const val KEY_DHUHR = "dhuhr_time"
    const val KEY_ASR = "asr_time"
    const val KEY_MAGHRIB = "maghrib_time"
    const val KEY_ISHA = "isha_time"
    const val KEY_CURRENT_PRAYER = "current_prayer"
    const val KEY_NEXT_PRAYER = "next_prayer"
    const val KEY_NEXT_PRAYER_TIME = "next_prayer_time"
    const val KEY_ISLAMIC_DATE = "islamic_date"
    const val KEY_LOCATION = "location"
    const val KEY_LATITUDE = "latitude"
    const val KEY_LONGITUDE = "longitude"
    const val KEY_LAST_UPDATE = "last_update"
    const val KEY_REMAINING_TIME = "remaining_time"
    const val KEY_REMAINING_TIME_FORMATTED = "remaining_time_formatted"
    const val KEY_PROGRESS_PERCENTAGE = "progress_percentage"
    const val KEY_GREGORIAN_DATE = "gregorian_date"

    // Localized strings keys
    const val KEY_LOCALIZED_NEXT = "localized_next"
    const val KEY_LOCALIZED_FAJR = "localized_fajr"
    const val KEY_LOCALIZED_DHUHR = "localized_dhuhr"
    const val KEY_LOCALIZED_ASR = "localized_asr"
    const val KEY_LOCALIZED_MAGHRIB = "localized_maghrib"
    const val KEY_LOCALIZED_ISHA = "localized_isha"

    fun getPrefs(context: Context): SharedPreferences {
        return context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
    }
}
