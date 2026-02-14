package com.ihadis.one_ummah.widget

import android.content.Context
import androidx.work.*
import java.util.concurrent.TimeUnit

object WidgetUpdateScheduler {
    private const val WORK_NAME = "prayer_widget_update"

    fun scheduleUpdates(context: Context) {
        val workManager = WorkManager.getInstance(context)

        val constraints = Constraints.Builder()
            .setRequiresBatteryNotLow(false)
            .build()

        val periodicWork = PeriodicWorkRequestBuilder<PrayerTimeUpdateWorker>(
            15, TimeUnit.MINUTES
        )
            .setConstraints(constraints)
            .build()

        workManager.enqueueUniquePeriodicWork(
            WORK_NAME,
            ExistingPeriodicWorkPolicy.KEEP,
            periodicWork
        )
    }

    fun cancelUpdates(context: Context) {
        WorkManager.getInstance(context).cancelUniqueWork(WORK_NAME)
    }

    fun triggerImmediateUpdate(context: Context) {
        val workManager = WorkManager.getInstance(context)

        val oneTimeWork = OneTimeWorkRequestBuilder<PrayerTimeUpdateWorker>()
            .build()

        workManager.enqueue(oneTimeWork)
    }
}
