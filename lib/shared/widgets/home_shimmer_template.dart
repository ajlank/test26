import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// A reusable shimmer loading template for home screens.
///
/// This widget provides a configurable shimmer loading skeleton that can be
/// customized to match different home screen layouts across the app.
class HomeShimmerTemplate extends StatelessWidget {
  const HomeShimmerTemplate({
    super.key,
    this.showSearchBar = false,
    this.showQuickActions = false,
    this.showRecentActivity = false,
    this.showTabBar = false,
    this.listItemBuilder,
    this.listItemCount = 0,
    this.listItemBottomPadding = sixteenPx,
    this.useListView = false,
    this.listItemHeight,
  });

  /// Whether to show the search bar shimmer at the top
  final bool showSearchBar;

  /// Whether to show the quick action cards grid
  final bool showQuickActions;

  /// Whether to show the recent activity tile
  final bool showRecentActivity;

  /// Whether to show the tab bar shimmer
  final bool showTabBar;

  /// Custom builder for list items. If null, uses default list item.
  final Widget Function(BuildContext, dynamic)? listItemBuilder;

  /// Number of list items to generate
  final int listItemCount;

  /// Bottom padding for each list item
  final double listItemBottomPadding;

  /// Whether to use ListView.builder instead of Column with List.generate
  final bool useListView;

  /// Height of each list item (only used when useListView is true)
  final double? listItemHeight;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    if (useListView && listItemBuilder != null) {
      return Skeletonizer(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(
            twelvePx,
            0,
            twelvePx,
            oneHundredPx,
          ),
          itemCount: listItemCount,
          itemExtent: listItemHeight,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(bottom: listItemBottomPadding),
            child: listItemBuilder!(context, themeColor),
          ),
        ),
      );
    }

    return Skeletonizer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            if (showSearchBar ||
                showQuickActions ||
                showRecentActivity ||
                showTabBar)
              gapH14,

            // Search bar shimmer
            if (showSearchBar)
              Padding(
                padding: paddingH12,
                child: Container(
                  height: fiftyPx,
                  decoration: BoxDecoration(
                    color: themeColor.cardBgColor,
                    borderRadius: radius12,
                    border: Border.all(color: themeColor.primaryColor10),
                  ),
                ),
              ),

            // Quick action grid shimmer
            if (showQuickActions)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: twelvePx,
                  vertical: eightPx,
                ),
                child: Row(
                  children: [
                    Expanded(child: _buildQuickActionCardShimmer(themeColor)),
                    gapW10,
                    Expanded(child: _buildQuickActionCardShimmer(themeColor)),
                    gapW10,
                    Expanded(child: _buildQuickActionCardShimmer(themeColor)),
                  ],
                ),
              ),

            // Recent activity tile shimmer
            if (showRecentActivity)
              Padding(
                padding: paddingH12,
                child: _buildRecentActivityShimmer(themeColor),
              ),

            if (showRecentActivity && showTabBar) gapH7,

            // Tab bar shimmer
            if (showTabBar)
              Padding(
                padding: paddingH12,
                child: Container(
                  height: fortySixPx,
                  decoration: BoxDecoration(
                    color: themeColor.cardBgColor,
                    borderRadius: radius12,
                    border: Border.all(color: themeColor.primaryColor10),
                  ),
                ),
              ),

            if (showTabBar && listItemCount > 0) gapH14,

            // List items
            if (listItemCount > 0 && listItemBuilder != null)
              ...List.generate(
                listItemCount,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    left: twelvePx,
                    right: twelvePx,
                    bottom: listItemBottomPadding,
                  ),
                  child: listItemBuilder!(context, themeColor),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionCardShimmer(dynamic themeColor) {
    return Container(
      height: eightyFivePx,
      padding: padding12,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: twentySixPx,
            height: twentySixPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          gapH12,
          Container(
            width: sixtyPx,
            height: eightPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityShimmer(dynamic themeColor) {
    return Container(
      height: seventyFivePx,
      decoration: BoxDecoration(
        borderRadius: radius12,
        color: themeColor.cardBgColor,
      ),
      padding: const EdgeInsets.symmetric(horizontal: twelvePx),
      child: Row(
        children: [
          Container(
            width: fiftyPx,
            height: fiftyPx,
            decoration: BoxDecoration(
              color: themeColor.iconShadeColor,
              borderRadius: radius8,
            ),
          ),
          gapW12,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: sixtyPx,
                  height: eightPx,
                  decoration: BoxDecoration(
                    color: themeColor.iconShadeColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                gapH8,
                Container(
                  width: oneHundredPx,
                  height: sixteenPx,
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
