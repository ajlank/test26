package com.ihadis.one_ummah.widget

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF

object CircularProgressHelper {

    /**
     * Creates a circular progress indicator bitmap.
     *
     * @param width The width of the bitmap in pixels
     * @param height The height of the bitmap in pixels
     * @param progress The progress value from 0 to 100 (percentage)
     * @param backgroundColor The color for the background ring (default: semi-transparent white #33FFFFFF)
     * @param foregroundColor The color for the progress arc (default: solid white #FFFFFF)
     * @return A Bitmap containing the circular progress indicator
     */
    fun createCircularProgressBitmap(
        width: Int,
        height: Int,
        progress: Int,
        backgroundColor: Int = 0x33FFFFFF,
        foregroundColor: Int = 0xFFFFFFFF.toInt()
    ): Bitmap {
        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        // Calculate stroke width (approximately 5% of size, matching Flutter implementation)
        val strokeWidth = (minOf(width, height) * 0.05f).coerceAtLeast(4f)

        // Calculate the bounds for the arc, accounting for stroke width
        val padding = strokeWidth / 2
        val rect = RectF(
            padding,
            padding,
            width - padding,
            height - padding
        )

        // Paint for background circle ring
        val backgroundPaint = Paint().apply {
            isAntiAlias = true
            style = Paint.Style.STROKE
            this.strokeWidth = strokeWidth
            color = backgroundColor
            strokeCap = Paint.Cap.ROUND
        }

        // Paint for foreground progress arc
        val foregroundPaint = Paint().apply {
            isAntiAlias = true
            style = Paint.Style.STROKE
            this.strokeWidth = strokeWidth
            color = foregroundColor
            strokeCap = Paint.Cap.ROUND
        }

        // Draw background circle (full 360 degrees)
        canvas.drawArc(rect, 0f, 360f, false, backgroundPaint)

        // Draw progress arc starting from top (-90 degrees)
        // Clamp progress between 0 and 100
        val clampedProgress = progress.coerceIn(0, 100)
        val sweepAngle = (clampedProgress / 100f) * 360f

        if (sweepAngle > 0) {
            canvas.drawArc(rect, -90f, sweepAngle, false, foregroundPaint)
        }

        return bitmap
    }
}
