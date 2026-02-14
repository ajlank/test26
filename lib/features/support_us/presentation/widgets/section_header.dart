import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String svgIcon;
  final Color? titleColor;
  final Color? iconBackgroundColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final EdgeInsets? iconPadding;
  final double? iconSize;
  final double? spacing;

  const SectionHeader({
    super.key,
    required this.title,
    required this.svgIcon,
    this.titleColor,
    this.iconBackgroundColor,
    this.fontSize,
    this.fontWeight,
    this.iconPadding,
    this.iconSize,
    this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: iconPadding ?? const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconBackgroundColor ?? context.colors.primaryColor10,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            svgIcon,
            height: iconSize ?? twentySevenPx,
            width: iconSize ?? twentySevenPx,
          ),
        ),
        SizedBox(width: spacing ?? twelvePx),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontSize ?? twentyPx,
              fontWeight: fontWeight ?? FontWeight.bold,
              color: titleColor ?? AppColor.supportUsTextDark,
            ),
          ),
        ),
      ],
    );
  }
}
