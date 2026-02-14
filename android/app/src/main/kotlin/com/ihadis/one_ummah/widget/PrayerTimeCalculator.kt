package com.ihadis.one_ummah.widget

import com.batoulapps.adhan.*
import com.batoulapps.adhan.data.DateComponents
import java.util.*

data class DailyPrayerTimesData(
    val fajr: Date,
    val sunrise: Date,
    val dhuhr: Date,
    val asr: Date,
    val maghrib: Date,
    val isha: Date,
    val currentPrayer: Prayer?,
    val nextPrayer: Prayer?,
    val nextPrayerTime: Date?
)

class PrayerTimeCalculator {

    fun calculatePrayerTimes(latitude: Double, longitude: Double, date: Date = Date()): DailyPrayerTimesData {
        val coordinates = Coordinates(latitude, longitude)
        val dateComponents = DateComponents.from(date)

        val params = CalculationMethod.KARACHI.parameters
        params.madhab = Madhab.SHAFI

        val prayerTimes = PrayerTimes(coordinates, dateComponents, params)

        val currentPrayer = prayerTimes.currentPrayer()
        val nextPrayer = prayerTimes.nextPrayer()
        val nextPrayerTime = if (nextPrayer != null) prayerTimes.timeForPrayer(nextPrayer) else null

        return DailyPrayerTimesData(
            fajr = prayerTimes.fajr,
            sunrise = prayerTimes.sunrise,
            dhuhr = prayerTimes.dhuhr,
            asr = prayerTimes.asr,
            maghrib = prayerTimes.maghrib,
            isha = prayerTimes.isha,
            currentPrayer = currentPrayer,
            nextPrayer = nextPrayer,
            nextPrayerTime = nextPrayerTime
        )
    }

    fun getPrayerName(prayer: Prayer?): String {
        return when (prayer) {
            Prayer.FAJR -> "Fajr"
            Prayer.SUNRISE -> "Sunrise"
            Prayer.DHUHR -> "Dhuhr"
            Prayer.ASR -> "Asr"
            Prayer.MAGHRIB -> "Maghrib"
            Prayer.ISHA -> "Isha"
            else -> "--"
        }
    }
}
