import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Card widget for displaying a hadith collection folder (Bookmark or Pin)
class HadithCollectionFolderCard extends StatelessWidget {
  const HadithCollectionFolderCard({
    super.key,
    required this.name,
    required this.itemCount,
    required this.colorValue,
    required this.iconPath,
    this.iconPadding = padding10,
    this.onTap,
    this.onMenuTap,
  });

  /// Folder name
  final String name;

  /// Number of items in folder
  final int itemCount;

  /// Folder color
  final int colorValue;

  /// Icon path for the folder type
  final String iconPath;

  /// Icon padding
  final EdgeInsets iconPadding;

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
              padding: iconPadding,
              decoration: BoxDecoration(borderRadius: radius10),
              child: SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(
                  colorValue.toColor(),
                  BlendMode.srcIn,
                ),
              ),
            ),
            gapW8,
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
            // 3-dot menu (hidden for system folders like Favorites)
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
