import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class ZakatResultRow extends StatelessWidget {
  final String label;
  final String value;

  const ZakatResultRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: fourteenPx,
            color: themeColor.textPrimaryColor,
          ),
        ),
        gapH8,
        Container(
          padding: const EdgeInsets.symmetric(
            vertical: twelvePx,
            horizontal: twelvePx,
          ),
          decoration: BoxDecoration(
            borderRadius: radius8,
            color: AppColor.inputBackgroundColor1,
            border: Border.all(
              color: AppColor.subTitleColorLight.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: sixteenPx,
                  fontWeight: FontWeight.w600,
                  color: themeColor.primaryColor,
                ),
              ),
              SvgPicture.asset(
                SvgPath.icTaka,
                width: 14,
                height: 14,
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
