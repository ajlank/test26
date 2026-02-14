import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

/// Bottom navigation bar for Quran Details page
///
/// Displays 5 action icons: AutoScroll, Translation, Play (center), Book, Copy
class QuranDetailsBottomNavBar extends StatelessWidget {
  final VoidCallback? onLanguageTap;
  final VoidCallback? onBookTap;
  final VoidCallback? onPlayTap;
  final VoidCallback? onAutoScrollTap;
  final VoidCallback? onPasteTap;

  const QuranDetailsBottomNavBar({
    super.key,
    this.onLanguageTap,
    this.onBookTap,
    this.onPlayTap,
    this.onAutoScrollTap,
    this.onPasteTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        border: Border(
          top: BorderSide(color: themeColor.borderColor, width: onePx),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: tenPx),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavIconButton(
              svgPath: SvgPath.icAutoScroll2,
              onTap: onAutoScrollTap,
              iconColor: themeColor.primaryColor,
              borderColor: themeColor.primaryColor.withValues(alpha: 0.15),
            ),
            _NavIconButton(
              svgPath: SvgPath.icTranslation,
              onTap: onLanguageTap,
              iconColor: themeColor.primaryColor,
              borderColor: themeColor.primaryColor.withValues(alpha: 0.15),
            ),
            _NavIconButton(
              svgPath: SvgPath.icPlay,
              onTap: onPlayTap,
              iconColor: themeColor.primaryColor,
              borderColor: themeColor.primaryColor.withValues(alpha: 0.15),
            ),
            _NavIconButton(
              svgPath: SvgPath.icOutlinedOpenBook,
              onTap: onBookTap,
              iconColor: themeColor.primaryColor,
              borderColor: themeColor.primaryColor.withValues(alpha: 0.15),
            ),
            _NavIconButton(
              svgPath: SvgPath.icDoubleCopy,
              onTap: onPasteTap,
              iconColor: themeColor.primaryColor,
              borderColor: themeColor.primaryColor.withValues(alpha: 0.15),
            ),
          ],
        ),
      ),
    );
  }
}

/// Private icon button widget for nav bar with oval container
class _NavIconButton extends StatelessWidget {
  final String svgPath;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color borderColor;

  const _NavIconButton({
    required this.svgPath,
    required this.iconColor,
    required this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OnTapWidget(
      onTap: onTap ?? () {},
      borderRadius: twentyFourPx,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: eighteenPx,
          vertical: sixPx,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(twentyFourPx),
          border: Border.all(color: borderColor, width: onePx),
        ),
        child: SvgPicture.asset(
          svgPath,
          width: twentyPx,
          height: twentyPx,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        ),
      ),
    );
  }
}
