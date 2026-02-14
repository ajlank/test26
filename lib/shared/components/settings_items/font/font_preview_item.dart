import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Reusable Font Preview widget - displays Arabic and English sample text
class FontPreviewItem extends StatelessWidget {
  const FontPreviewItem({super.key});

  // UI-only: Static default value for preview text
  static const double _defaultPreviewFontSize = 24.0;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: fifteenPx, vertical: twentyPx),
      decoration: BoxDecoration(
        color: themeColor.primaryColor.withValues(alpha: 0.05),
        borderRadius: radius6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: textTheme.bodyMedium?.copyWith(
              fontFamily: FontFamily.amiriQuran,
              fontSize: _defaultPreviewFontSize,
              fontWeight: FontWeight.w400,
              height: twoPx,
              letterSpacing: 0,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          Text(
            'In the name of Allah, the Most Gracious, the Most Merciful',
            textAlign: TextAlign.left,
            textDirection: TextDirection.ltr,
            style: textTheme.bodyMedium?.copyWith(
              fontFamily: FontFamily.inter,
              fontSize: fourteenPx,
              fontWeight: FontWeight.w400,
              color: themeColor.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
