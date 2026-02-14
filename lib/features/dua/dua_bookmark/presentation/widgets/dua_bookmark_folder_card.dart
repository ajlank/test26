import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Card widget for displaying a Dua bookmark folder
class DuaBookmarkFolderCard extends StatelessWidget {
  const DuaBookmarkFolderCard({
    super.key,
    required this.name,
    required this.itemCount,
    required this.color,
    this.onTap,
    this.onMenuTap,
  });

  /// Folder name
  final String name;

  /// Number of items in folder
  final int itemCount;

  /// Folder color
  final Color color;

  /// Callback when card is tapped
  final VoidCallback? onTap;

  /// Callback when menu (3-dot) is tapped
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: tenPx),
        padding: padding12,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
        ),
        child: Row(
          children: [
            // Colored icon container
            Container(
              width: fiftyPx,
              height: fiftyPx,
              padding: padding10,
              child: SvgPicture.asset(
                SvgPath.icFolder,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
            ),
            gapW12,
            // Name + count
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapH4,
                  Text(
                    context.l10n.itemsCount(itemCount),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            // 3-dot menu (only show if onMenuTap is provided)
            if (onMenuTap != null)
              InkWell(
                onTap: onMenuTap,
                borderRadius: radius10,
                child: Padding(
                  padding: padding8,
                  child: SvgPicture.asset(
                    SvgPath.icMenuThreedot,
                    width: twentyPx,
                    height: twentyPx,
                    colorFilter: ColorFilter.mode(
                      themeColor.textSecondaryColor,
                      BlendMode.srcIn,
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
