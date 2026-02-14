import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HadithListShimmer extends StatelessWidget {
  const HadithListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final topPadding =
        kToolbarHeight + sixteenPx + MediaQuery.of(context).padding.top;

    return Skeletonizer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(top: topPadding),
        child: Column(
          children: [
            // Chapter header shimmer
            _buildChapterHeaderShimmer(themeColor),
            gapH12,
            // Hadith card shimmer
            _buildHadithCardShimmer(themeColor),
            gapH16,
            // Second hadith card shimmer
            _buildHadithCardShimmer(themeColor, isSecond: true),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterHeaderShimmer(AppThemeColor themeColor) {
    return Container(
      margin: paddingH12,
      padding: EdgeInsets.all(twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(tenPx),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter label
          Container(
            width: sixtyPx,
            height: fourteenPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          gapH8,
          // Chapter title
          Container(
            width: double.infinity,
            height: sixteenPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHadithCardShimmer(
    AppThemeColor themeColor, {
    bool isSecond = false,
  }) {
    return Container(
      margin: paddingH12,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hadith header with avatar
          Padding(
            padding: EdgeInsets.all(twelvePx),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: fortyPx,
                  height: fortyPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius8,
                  ),
                ),
                gapW12,
                // Hadith number and book info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: eightyPx,
                        height: fourteenPx,
                        decoration: BoxDecoration(
                          color: themeColor.iconShadeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      gapH4,
                      Container(
                        width: fiftyPx,
                        height: twelvePx,
                        decoration: BoxDecoration(
                          color: themeColor.iconShadeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
                // Badge
                Container(
                  width: seventyPx,
                  height: twentyFourPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
          // Divider
          Divider(height: onePx, color: themeColor.primaryColor10),
          // Arabic text area
          Padding(
            padding: EdgeInsets.all(twelvePx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: double.infinity,
                  height: twentyPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH8,
                Container(
                  width: double.infinity,
                  height: twentyPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH8,
                Container(
                  width: oneHundredFortyPx,
                  height: twentyPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
          // Divider
          if (!isSecond)
            Divider(height: onePx, color: themeColor.primaryColor10),
          // Translation text area
          if (!isSecond)
            Padding(
              padding: EdgeInsets.all(twelvePx),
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
                  gapH8,
                  Container(
                    width: double.infinity,
                    height: fourteenPx,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  gapH8,
                  Container(
                    width: oneHundredFortyPx,
                    height: fourteenPx,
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
