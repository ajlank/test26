import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class QuranDetailsShimmer extends StatelessWidget {
  final double bottomPadding;

  const QuranDetailsShimmer({super.key, required this.bottomPadding});

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Skeletonizer(
      child: ListView.builder(
        padding: EdgeInsets.only(
          top: twelvePx,
          left: tenPx,
          right: tenPx,
          bottom: bottomPadding,
        ),
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final bool isLast = index == 3;

          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : twelvePx),
            child: index == 0
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeaderShimmer(themeColor),
                      gapH12,
                      _buildBismillahShimmer(themeColor),
                      gapH12,
                      _buildAyahShimmer(themeColor),
                    ],
                  )
                : _buildAyahShimmer(themeColor),
          );
        },
      ),
    );
  }

  Widget _buildHeaderShimmer(dynamic themeColor) {
    // Mirrors `SurahHeaderCard` layout (height, padding, right landmark block)
    return ClipRRect(
      borderRadius: radius10,
      child: SizedBox(
        width: double.infinity,
        height: 110,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(child: ColoredBox(color: themeColor.cardBgColor)),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 110,
              child: Padding(
                padding: const EdgeInsets.all(twelvePx),
                child: Container(
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: radius12,
                  ),
                ),
              ),
            ),
            Positioned(
              left: sixteenPx,
              top: tenPx,
              bottom: tenPx,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    height: 18,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  gapH8,
                  Container(
                    width: 110,
                    height: 12,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  gapH6,
                  Container(
                    width: 150,
                    height: 12,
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
      ),
    );
  }

  Widget _buildBismillahShimmer(dynamic themeColor) {
    // Mirrors `PageNumberWidget` - centered Bismillah placeholder
    return Center(
      child: Container(
        width: 280,
        height: 50,
        decoration: BoxDecoration(
          color: themeColor.iconShadeColor,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildAyahShimmer(dynamic themeColor) {
    // Mirrors `ContentCard.quran` layout: badge left, menu right, arabic block, translation lines.
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: twelvePx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: tenPx),
                child: Container(
                  width: 52,
                  height: 22,
                  decoration: BoxDecoration(
                    color: themeColor.primaryColor1.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(sixteenPx),
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
          gapH10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: twelvePx),
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
          gapH20,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: twelvePx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 14,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH8,
                Container(
                  width: 220,
                  height: 14,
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
