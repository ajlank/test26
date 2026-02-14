import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/static/ui_const.dart' hide twelvePx, sixteenPx;
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/presentation/widgets/prayer_banner_components.dart';

class PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;
  final bool isActive;
  final bool isFirst;
  final bool isLast;

  const PrayerTimeItem({
    super.key,
    required this.name,
    required this.time,
    required this.isActive,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate horizontal padding based on position and active state
    final leftPadding = isFirst ? sixteenPx : twelvePx;
    final rightPadding = isLast ? sixteenPx : twelvePx;

    return Container(
      padding: EdgeInsets.only(left: leftPadding, right: rightPadding),
      decoration: BoxDecoration(
        color: isActive
            ? AppColor.homeAppBarBgColor.withValues(alpha: 0.15)
            : Colors.transparent,
        borderRadius: isActive
            ? BorderRadius.only(
                bottomLeft: isFirst ? Radius.circular(sixteenPx) : Radius.zero,
                bottomRight: isLast ? Radius.circular(sixteenPx) : Radius.zero,
              )
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: isActive ? 0 : twelvePx,
          bottom: twelvePx,
        ),
        child: Column(
          children: [
            // Arrow indicator inside highlighted area
            if (isActive) ...[
              CustomPaint(
                size: const Size(16, 10),
                painter: ArrowPainter(color: AppColor.homeAppBarBgColor),
              ),
              gapH4,
            ],
            Text(
              name,
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w600,
                color: isActive
                    ? AppColor.black
                    : AppColor.textSecondaryColorLight,
              ),
            ),
            gapH4,
            Text(
              time.toLocalizedNumber(context),
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive
                    ? AppColor.homeAppBarBgColor
                    : AppColor.textPrimaryColorLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
