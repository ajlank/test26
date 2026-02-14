import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

/// A shared action icon button widget used across content features
/// (e.g., daily dua, daily hadith) for actions like bookmark, share, copy, etc.
class ContentActionIconButton extends StatelessWidget {
  const ContentActionIconButton({
    super.key,
    required this.svgPath,
    required this.onTap,
    this.backgroundColor,
    this.iconColor,
    this.emphasize = false,
  });

  final String svgPath;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return OnTapWidget(
      onTap: onTap,
      borderRadius: twelvePx,
      child: Container(
        width: fortyPx,
        height: fortyPx,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(twelvePx),
          boxShadow: emphasize
              ? [
                  BoxShadow(
                    color: themeColor.primaryColor.withValues(alpha: 0.2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          svgPath,
          width: twentyPx,
          height: twentyPx,
          colorFilter: ColorFilter.mode(
            iconColor ?? themeColor.primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
