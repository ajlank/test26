import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DailyDuaShimmer extends StatelessWidget {
  const DailyDuaShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Skeletonizer(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(sixteenPx),
              child: Container(
                decoration: BoxDecoration(
                  color: themeColor.cardBgColor,
                  borderRadius: BorderRadius.circular(twelvePx),
                ),
                padding: const EdgeInsets.fromLTRB(
                  twelvePx,
                  sixteenPx,
                  sixteenPx,
                  sixteenPx,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header row with title and more button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 150,
                          height: 20,
                          decoration: BoxDecoration(
                            color: themeColor.iconShadeColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: themeColor.iconShadeColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                    gapH24,
                    // Arabic text shimmer (right aligned)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: double.infinity,
                        height: 80,
                        decoration: BoxDecoration(
                          color: themeColor.iconShadeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    gapH24,
                    // Transliteration shimmer
                    Container(
                      width: double.infinity,
                      height: 18,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    gapH8,
                    Container(
                      width: 250,
                      height: 18,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    gapH24,
                    // Translation shimmer
                    Container(
                      width: double.infinity,
                      height: 16,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    gapH8,
                    Container(
                      width: double.infinity,
                      height: 16,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    gapH8,
                    Container(
                      width: 200,
                      height: 16,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    gapH24,
                    // Reference shimmer
                    Container(
                      width: 120,
                      height: 14,
                      decoration: BoxDecoration(
                        color: themeColor.iconShadeColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Action card shimmer at bottom
          SafeArea(
            top: false,
            child: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: eightPx,
              ),
              padding: const EdgeInsets.all(sixteenPx),
              decoration: BoxDecoration(
                color: themeColor.cardBgColor,
                borderRadius: BorderRadius.circular(twelvePx),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
