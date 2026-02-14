import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/home_shimmer_template.dart';

class DuaHomeShimmer extends StatelessWidget {
  const DuaHomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeShimmerTemplate(
      showSearchBar: true,
      showQuickActions: true,
      showRecentActivity: true,
      showTabBar: true,
      listItemCount: 5,
      listItemBottomPadding: fourteenPx,
      listItemBuilder: (context, themeColor) =>
          _buildCategoryItemShimmer(themeColor),
    );
  }

  Widget _buildCategoryItemShimmer(dynamic themeColor) {
    return Container(
      padding: const EdgeInsets.fromLTRB(sixteenPx, eightPx, eightPx, eightPx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.primaryColor10),
      ),
      child: Row(
        children: [
          // Category icon
          Container(
            width: fiftyPx,
            height: fiftyPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: radius12,
            ),
          ),
          gapW14,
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
                gapH8,
                Container(
                  width: eightyPx,
                  height: twelvePx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
          // Trailing count
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: thirtyPx,
                height: fourteenPx,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              gapH4,
              Container(
                width: fortyPx,
                height: twelvePx,
                decoration: BoxDecoration(
                  color: themeColor.iconShadeColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
          gapW10,
        ],
      ),
    );
  }
}
