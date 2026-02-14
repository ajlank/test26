import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/animate_do/fades.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Auto-scroll control widget that replaces bottom nav bar when active
class AutoScrollControlWidget extends StatelessWidget {
  final VoidCallback? onStopTap;
  final VoidCallback? onPlayPauseTap;
  final VoidCallback? onPreviousTap;
  final VoidCallback? onSpeedIncrease;
  final VoidCallback? onSpeedDecrease;
  final bool isScrolling;
  final double speed;

  const AutoScrollControlWidget({
    super.key,
    this.onStopTap,
    this.onPlayPauseTap,
    this.onPreviousTap,
    this.onSpeedIncrease,
    this.onSpeedDecrease,
    this.isScrolling = false,
    this.speed = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return Container(
      decoration: BoxDecoration(
        // borderRadius: BorderRadius.vertical(top: Radius.circular(twentyPx)),
        color: themeColor.cardBgColor,
      ),
      child: SafeArea(
        top: false,
        child: FadeIn(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: twentyPx,
              vertical: eightPx,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Play/Pause button
                _ControlButton(
                  iconPath: isScrolling ? SvgPath.icPause : SvgPath.icPlay2,
                  themeColor: themeColor,
                  onTap: onPlayPauseTap ?? () {},
                ),
                gapW15,
                // Scroll Up button
                _ControlButton(
                  iconPath: SvgPath.icPrevious,
                  themeColor: themeColor,
                  onTap: onPreviousTap ?? () {},
                ),
                gapW15,
                // Speed control
                _SpeedControl(
                  theme: theme,
                  themeColor: themeColor,
                  speed: speed,
                  onDecrease: onSpeedDecrease,
                  onIncrease: onSpeedIncrease,
                ),
                gapW15,
                // Stop/Close button
                _ControlButton(
                  iconPath: SvgPath.icX,
                  themeColor: themeColor,
                  onTap: onStopTap ?? () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Private control button widget
class _ControlButton extends StatelessWidget {
  final String iconPath;
  final AppThemeColor themeColor;
  final VoidCallback onTap;

  const _ControlButton({
    required this.iconPath,
    required this.themeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(twentyFourPx),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: eighteenPx, vertical: sixPx),
        decoration: BoxDecoration(
          border: Border.all(
            color: themeColor.primaryColor.withValues(alpha: 0.15),
            width: onePx,
          ),
          borderRadius: BorderRadius.circular(twentyFourPx),
        ),
        child: SvgImage(
          iconPath,
          color: themeColor.primaryColor,
          width: twentyPx,
          height: twentyPx,
        ),
      ),
    );
  }
}

/// Private speed control widget
class _SpeedControl extends StatelessWidget {
  final ThemeData theme;
  final AppThemeColor themeColor;
  final double speed;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;

  const _SpeedControl({
    required this.theme,
    required this.themeColor,
    required this.speed,
    this.onDecrease,
    this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: sixPx),
      decoration: BoxDecoration(
        border: Border.all(
          color: themeColor.primaryColor.withValues(alpha: 0.15),
          width: onePx,
        ),
        borderRadius: BorderRadius.circular(twentyFourPx),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Minus button
          InkWell(
            onTap: speed > 1.0 ? onDecrease : null,
            child: SvgImage(
              SvgPath.icMinus,
              color: speed > 1.0
                  ? themeColor.primaryColor
                  : themeColor.textSecondaryColor.withValues(alpha: 0.3),
              width: twentyPx,
              height: twentyPx,
            ),
          ),
          gapW20,
          // Speed display
          Text(
            '${speed.toStringAsFixed(1)}X',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: themeColor.primaryColor,
              fontSize: context.bodySmallFontSize,
            ),
          ),
          gapW20,
          // Plus button
          InkWell(
            onTap: speed < 10.0 ? onIncrease : null,
            child: SvgImage(
              SvgPath.icAdd,
              color: speed < 10.0
                  ? themeColor.primaryColor
                  : themeColor.textSecondaryColor.withValues(alpha: 0.3),
              width: twentyPx,
              height: twentyPx,
            ),
          ),
        ],
      ),
    );
  }
}
