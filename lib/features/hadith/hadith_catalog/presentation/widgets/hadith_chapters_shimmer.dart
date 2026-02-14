import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HadithChaptersShimmer extends StatelessWidget {
  const HadithChaptersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Skeletonizer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            // Search bar shimmer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
              child: Container(
                height: fiftyPx,
                decoration: BoxDecoration(
                  color: themeColor.cardBgColor,
                  borderRadius: radius12,
                  border: Border.all(color: themeColor.primaryColor10),
                ),
              ),
            ),
            // Chapter list shimmer
            Padding(
              padding: paddingH12,
              child: Column(
                children: List.generate(
                  7,
                  (index) => _buildChapterItemShimmer(themeColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterItemShimmer(AppThemeColor themeColor) {
    return Container(
      margin: paddingBottom12,
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Row(
        children: [
          // Hexagonal avatar placeholder
          Container(
            width: fortyTwoPx,
            height: fortyTwoPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              shape: BoxShape.circle,
            ),
          ),
          gapW14,
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: oneHundredFortyPx,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH8,
                Container(
                  width: sixtyPx,
                  height: twelvePx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
