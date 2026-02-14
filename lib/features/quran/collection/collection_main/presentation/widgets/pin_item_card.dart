import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/pin_item_entity.dart';

/// Card widget for displaying a pin item
class PinItemCard extends StatelessWidget {
  const PinItemCard({
    super.key,
    required this.pin,
    required this.surahName,
    this.onTap,
    this.onMenuTap,
  });

  /// The pin item to display
  final PinItemEntity pin;

  /// Name of the surah
  final String surahName;

  /// Callback when card is tapped (navigates to ayah)
  final VoidCallback? onTap;

  /// Callback when 3-dot menu is tapped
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
          border: Border.all(color: themeColor.primaryColor10),
        ),
        child: Row(
          children: [
            // Colored pin icon
            Container(
              width: fiftyPx,
              height: fiftyPx,
              padding: padding10,
              child: SvgPicture.asset(
                SvgPath.icPin,
                colorFilter: ColorFilter.mode(pin.folderColor, BlendMode.srcIn),
              ),
            ),
            gapW12,
            // Folder name + surah-ayah info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    pin.folderName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapH4,
                  Text(
                    '$surahName - ${context.l10n.ayah} ${pin.ayahNumber.toLocalizedString(context)}',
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
