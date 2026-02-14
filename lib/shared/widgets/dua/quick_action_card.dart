import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class QuickActionCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback? onTap;

  const QuickActionCard({
    super.key,
    required this.iconPath,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding12,
        decoration: BoxDecoration(
          color: themeColor.cardColor,
          borderRadius: radius12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              iconPath,
              fit: BoxFit.cover,
              height: twentySixPx,
              width: twentySixPx,
            ),
            gapH12,
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
