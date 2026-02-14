import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/home_shimmer_template.dart';

class HadithHomeShimmer extends StatelessWidget {
  const HadithHomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeShimmerTemplate(
      showSearchBar: true,
      showQuickActions: true,
      showRecentActivity: true,
      showTabBar: true,
      listItemCount: 6,
      listItemBottomPadding: twelvePx,
      listItemBuilder: (context, themeColor) =>
          _buildHadithBookItemShimmer(themeColor),
    );
  }

  Widget _buildHadithBookItemShimmer(dynamic themeColor) {
    return Container(
      padding: padding8,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.primaryColor10),
      ),
      child: Row(
        children: [
          // Hexagonal/circular avatar
          Container(
            width: fortyFourPx,
            height: fortyFourPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              shape: BoxShape.circle,
            ),
          ),
          gapW10,
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: oneHundredPx,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH6,
                Container(
                  width: seventyPx,
                  height: twelvePx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
          // Trailing count and label
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: thirtyFivePx,
                height: fourteenPx,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              gapH4,
              Container(
                width: thirtyFivePx,
                height: twelvePx,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
          gapW8,
        ],
      ),
    );
  }
}
