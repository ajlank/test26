import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DuaDetailsShimmer extends StatelessWidget {
  final double topPadding;
  final double bottomPadding;

  const DuaDetailsShimmer({
    super.key,
    required this.topPadding,
    required this.bottomPadding,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Skeletonizer(
      child: ListView.builder(
        padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final Widget item = index == 0
              ? _buildSectionHeaderShimmer(themeColor)
              : _buildDuaCardShimmer(themeColor, index: index);
          return _wrapResponsive(context, item);
        },
      ),
    );
  }

  Widget _wrapResponsive(BuildContext context, Widget child) {
    final mediaQuery = MediaQuery.maybeOf(context);
    if (mediaQuery == null) {
      return Padding(padding: paddingH12, child: child);
    }

    final double width = mediaQuery.size.width;
    const horizontalMargin = responsiveCardHorizontalMargin;
    const maxCardWidth = responsiveCardMaxWidth;

    final double targetWidth = (width - horizontalMargin)
        .clamp(0.0, maxCardWidth)
        .toDouble();

    return Padding(
      padding: paddingH12,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: targetWidth),
          child: child,
        ),
      ),
    );
  }

  Widget _block({
    required double height,
    double? width,
    required dynamic themeColor,
    double radius = 6,
    BoxShape shape = BoxShape.rectangle,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: themeColor.iconShadeColor,
        shape: shape,
        borderRadius: shape == BoxShape.circle
            ? null
            : BorderRadius.circular(radius),
      ),
    );
  }

  Widget _buildSectionHeaderShimmer(dynamic themeColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: twelvePx),
      child: Container(
        padding: paddingH17V20,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: BorderRadius.circular(twelvePx),
        ),
        child: Row(
          children: [
            _block(height: 16, width: 60, themeColor: themeColor, radius: 4),
            gapW8,
            Expanded(
              child: _block(height: 16, themeColor: themeColor, radius: 4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDuaCardShimmer(dynamic themeColor, {required int index}) {
    final bool showArabicBlock = index.isOdd; // mimic mixed dua layouts

    return Padding(
      padding: const EdgeInsets.only(bottom: sixteenPx),
      child: Container(
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: BorderRadius.circular(sixteenPx),
        ),
        padding: const EdgeInsets.symmetric(vertical: twentyPx),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header row: avatar + title (no trailing menu in real card)
            Padding(
              padding: const EdgeInsets.only(left: twelvePx, right: sixteenPx),
              child: Row(
                children: [
                  _block(
                    height: thirtySixPx,
                    width: thirtySixPx,
                    themeColor: themeColor,
                    shape: BoxShape.circle,
                  ),
                  const SizedBox(width: fifteenPx),
                  Expanded(
                    child: _block(height: fourteenPx, themeColor: themeColor),
                  ),
                ],
              ),
            ),
            gapH20,

            // Main text area (translation/transliteration)
            Padding(
              padding: paddingH12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _block(height: fourteenPx, themeColor: themeColor, radius: 4),
                  gapH8,
                  _block(height: fourteenPx, themeColor: themeColor, radius: 4),
                  gapH8,
                  _block(
                    height: fourteenPx,
                    width: 220,
                    themeColor: themeColor,
                    radius: 4,
                  ),
                ],
              ),
            ),

            if (showArabicBlock) ...[
              gapH20,
              // Arabic block (only for some items)
              Padding(
                padding: paddingH12,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _block(
                    height: eightyPx,
                    themeColor: themeColor,
                    radius: 8,
                  ),
                ),
              ),
            ],

            gapH20,
            // Reference section (label + value, stacked)
            Padding(
              padding: paddingH12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _block(height: twelvePx, width: 90, themeColor: themeColor),
                  gapH4,
                  _block(height: twelvePx, width: 160, themeColor: themeColor),
                ],
              ),
            ),

            gapH24,
            // Action buttons (5 icons across)
            Padding(
              padding: paddingH12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  5,
                  (_) => _block(
                    height: twentySixPx,
                    width: twentySixPx,
                    themeColor: themeColor,
                    radius: 8,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
