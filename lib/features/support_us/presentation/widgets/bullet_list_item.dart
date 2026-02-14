import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/features/support_us/presentation/support_us_constants.dart';

class BulletListItem extends StatelessWidget {
  final String text;
  final String? bulletIcon;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? spacing;
  final EdgeInsets? bulletPadding;
  final CrossAxisAlignment? crossAxisAlignment;

  const BulletListItem({
    super.key,
    required this.text,
    this.bulletIcon,
    this.textColor,
    this.textStyle,
    this.spacing,
    this.bulletPadding,
    this.crossAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      children: [
        Padding(
          padding: bulletPadding ?? EdgeInsets.only(top: fourPx),
          child: SvgPicture.asset(
            bulletIcon ?? SupportUsConstants.bulletPointIcon,
          ),
        ),
        SizedBox(width: spacing ?? twelvePx),
        Expanded(
          child: Text(
            text,
            style:
                textStyle ??
                TextStyle(
                  fontSize: sixteenPx,
                  color: textColor ?? AppColor.supportUsTextColor,
                  height: 1.6,
                ),
          ),
        ),
      ],
    );
  }
}
