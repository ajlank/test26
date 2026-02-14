package com.ihadis.one_ummah.widget

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Typeface
import androidx.core.content.res.ResourcesCompat
import com.ihadis.one_ummah.R

object WidgetTextHelper {

    enum class FontWeight {
        REGULAR,
        MEDIUM,
        SEMIBOLD,
        BOLD
    }

    /**
     * Creates a bitmap with text rendered using Poppins font.
     *
     * @param context Application context
     * @param text The text to render
     * @param textSizeSp Text size in SP
     * @param textColor Text color (e.g., 0xFFFFFFFF for white)
     * @param fontWeight Font weight to use
     * @param maxWidth Maximum width in pixels (0 for auto)
     * @return Bitmap containing the rendered text
     */
    fun createTextBitmap(
        context: Context,
        text: String,
        textSizeSp: Float,
        textColor: Int,
        fontWeight: FontWeight = FontWeight.REGULAR,
        maxWidth: Int = 0
    ): Bitmap {
        val density = context.resources.displayMetrics.density
        val textSizePx = textSizeSp * density

        // Get the appropriate font resource
        val fontResId = when (fontWeight) {
            FontWeight.REGULAR -> R.font.poppins_regular
            FontWeight.MEDIUM -> R.font.poppins_medium
            FontWeight.SEMIBOLD -> R.font.poppins_semibold
            FontWeight.BOLD -> R.font.poppins_bold
        }

        val typeface = try {
            ResourcesCompat.getFont(context, fontResId) ?: Typeface.DEFAULT
        } catch (e: Exception) {
            Typeface.DEFAULT
        }

        val paint = Paint().apply {
            isAntiAlias = true
            color = textColor
            this.textSize = textSizePx
            this.typeface = typeface
        }

        // Measure text
        val textWidth = paint.measureText(text).toInt()
        val fontMetrics = paint.fontMetrics
        val textHeight = (fontMetrics.descent - fontMetrics.ascent).toInt()

        // Create bitmap with measured dimensions
        val width = if (maxWidth > 0) maxWidth.coerceAtLeast(textWidth) else textWidth.coerceAtLeast(1)
        val height = textHeight.coerceAtLeast(1)

        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        // Draw text (y position is baseline, so use -ascent to position correctly)
        canvas.drawText(text, 0f, -fontMetrics.ascent, paint)

        return bitmap
    }
}
