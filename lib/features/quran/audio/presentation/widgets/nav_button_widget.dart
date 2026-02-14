import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_screen.dart' as screen;
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class NavButtonWidget extends StatelessWidget {
  const NavButtonWidget({
    super.key,
    required this.onTap,
    required this.iconSvgPath,
    this.iconColor,
    this.widget,
    this.badgeText,
    this.maxWidth,
  });

  final VoidCallback onTap;
  final String iconSvgPath;
  final String? badgeText;
  final Widget? widget;
  final Color? iconColor;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(twentyFourPx),
      child: Stack(
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: maxWidth ?? screen.DeviceExt(16).percentWidth,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: eighteenPx,
              vertical: sixPx,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.primaryColor.withAlphaInt(38),
                width: onePx,
              ),
              borderRadius: BorderRadius.circular(twentyFourPx),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgImage(
                  iconSvgPath,
                  color: iconColor ?? theme.primaryColor,
                  width: twentyPx,
                  height: twentyPx,
                ),
                if (widget != null) ...[gapW5, widget!],
              ],
            ),
          ),
          if (badgeText != null)
            Positioned(
              right: fivePx,
              top: fourPx,
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: fourPx),
                constraints: BoxConstraints(
                  maxHeight: fourteenPx,
                  minWidth: fourteenPx,
                ),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: radius20,
                ),
                child: Text(
                  badgeText ?? '0',
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: context.colors.cardBgColor,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    fontSize: eightPx,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
