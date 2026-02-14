import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/home_shimmer_template.dart';

class QuranListShimmer extends StatelessWidget {
  const QuranListShimmer({super.key});

  static const double _itemHeight = 106.0;
  static const int _itemCount = 8;

  @override
  Widget build(BuildContext context) {
    return HomeShimmerTemplate(
      useListView: true,
      listItemCount: _itemCount,
      listItemHeight: _itemHeight,
      listItemBottomPadding: sixteenPx,
      listItemBuilder: (context, themeColor) => Container(
        padding: const EdgeInsets.all(twelvePx),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: BorderRadius.circular(twelvePx),
        ),
        child: Row(
          children: [
            Container(
              width: fiftyTwoPx,
              height: fiftyTwoPx,
              decoration: BoxDecoration(
                color: themeColor.iconShadeColor,
                shape: BoxShape.circle,
              ),
            ),
            gapW12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 16,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  gapH8,
                  Container(
                    width: 80,
                    height: 12,
                    decoration: BoxDecoration(
                      color: themeColor.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 40,
              height: 28,
              decoration: BoxDecoration(
                color: themeColor.iconShadeColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
