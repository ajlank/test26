import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HadithSectionsShimmer extends StatelessWidget {
  const HadithSectionsShimmer({super.key});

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
            // Section list shimmer
            Padding(
              padding: paddingH12,
              child: Column(
                children: [
                  // First item with longer preface text
                  _buildSectionItemShimmer(themeColor, hasPreface: true),
                  // Rest of items
                  ...List.generate(
                    5,
                    (index) => _buildSectionItemShimmer(themeColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionItemShimmer(
    AppThemeColor themeColor, {
    bool hasPreface = false,
  }) {
    return Container(
      margin: paddingBottom12,
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          // Title and optional preface
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                if (hasPreface) ...[
                  gapH8,
                  Container(
                    width: double.infinity,
                    height: twelvePx,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  gapH4,
                  Container(
                    width: oneHundredFortyPx,
                    height: twelvePx,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
