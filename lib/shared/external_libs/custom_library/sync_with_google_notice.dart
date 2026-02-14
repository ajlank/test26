import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Notice widget prompting user to sync with Google
/// Styled similar to Quran-Majeed's AwesomeSnackbarContent
class SyncWithGoogleNotice extends StatelessWidget {
  const SyncWithGoogleNotice({
    super.key,
    required this.visible,
    required this.onClose,
  });

  /// Whether the notice is visible
  final bool visible;

  /// Callback when close button is tapped
  final VoidCallback onClose;

  /// Help blue color for the notice background
  static const Color _helpBlue = Color(0xFF3282B8);

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return const SizedBox.shrink();
    }

    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final Size size = MediaQuery.of(context).size;
    final bool isRTL = Directionality.of(context) == TextDirection.rtl;
    final bool isMobile = size.width <= 768;

    // Calculate spacing based on screen width
    final double leftSpace = size.width * 0.12;
    final double rightSpace = size.width * 0.12;

    // Create darker shade for the bubble
    final HSLColor hsl = HSLColor.fromColor(_helpBlue);
    final HSLColor hslDark = hsl.withLightness(
      (hsl.lightness - 0.1).clamp(0.0, 1.0),
    );

    return SizedBox(
      height: isMobile ? 130 : 150,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // Background container
          Container(
            width: size.width,
            decoration: BoxDecoration(color: themeColor.cardBgColor),
          ),

          // Speech bubble with help icon
          Positioned(
            top: -size.height * 0.015,
            left: !isRTL
                ? leftSpace -
                      8 -
                      (isMobile ? size.width * 0.075 : size.width * 0.035)
                : null,
            right: isRTL
                ? rightSpace -
                      8 -
                      (isMobile ? size.width * 0.075 : size.width * 0.035)
                : null,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  SvgPath.icSpeechBubble,
                  height: fortyFivePx,
                  colorFilter: ColorFilter.mode(
                    hslDark.toColor(),
                    ui.BlendMode.srcIn,
                  ),
                ),
                Positioned(
                  top: size.height * 0.015,
                  child: SvgPicture.asset(SvgPath.icHelp, height: eighteenPx),
                ),
              ],
            ),
          ),

          // Content (title, message, close button)
          Positioned.fill(
            left: isRTL ? size.width * 0.03 : leftSpace,
            right: isRTL ? rightSpace : size.width * 0.03,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapH5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Expanded(
                      flex: 3,
                      child: Text(
                        context.l10n.syncWithGoogle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: themeColor.titleColor,
                        ),
                      ),
                    ),
                    // Close button
                    IconButton(
                      onPressed: onClose,
                      icon: Icon(
                        Icons.close,
                        color: themeColor.textSecondaryColor,
                        size: size.height * 0.022,
                      ),
                    ),
                  ],
                ),
                // Message
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    context.l10n.syncWithGoogleMessage,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: themeColor.textSecondaryColor,
                    ),
                    maxLines: isMobile ? 2 : 3,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                gapH5,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
