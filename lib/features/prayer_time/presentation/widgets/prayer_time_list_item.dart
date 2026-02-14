import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class PrayerTimeListItem extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  final bool isCompleted;
  final bool isAlarmOn;
  final bool isEnabled;
  final String? timeUntilStart;
  final VoidCallback? onCheckboxTap;
  final VoidCallback? onAlarmTap;

  const PrayerTimeListItem({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    required this.isCompleted,
    required this.isAlarmOn,
    this.isEnabled = true,
    this.timeUntilStart,
    this.onCheckboxTap,
    this.onAlarmTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: fourteenPx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
        border: Border.all(color: themeColor.borderColor, width: 1),
      ),
      child: Row(
        children: [
          // Checkbox
          GestureDetector(
            onTap: isEnabled ? onCheckboxTap : null,
            child: Opacity(
              opacity: isEnabled ? 1.0 : 0.4,
              child: Container(
                width: twentyFourPx,
                height: twentyFourPx,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? themeColor.primaryColor
                      : Colors.transparent,
                  border: isCompleted
                      ? null
                      : Border.all(color: themeColor.borderColor, width: twoPx),
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: sixteenPx,
                      )
                    : null,
              ),
            ),
          ),
          gapW12,
          // Prayer name with icon
          Row(
            children: [
              _getPrayerIcon(prayerName),
              gapW6,
              Text(
                prayerName,
                style: textTheme.bodyMedium?.copyWith(
                  color: themeColor.titleColor,
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Time until start (for next prayer)
          if (timeUntilStart != null) ...[
            Text(
              timeUntilStart!.toLocalizedNumber(context),
              style: textTheme.bodySmall?.copyWith(
                color: themeColor.subTitleColor,
                fontSize: context.labelExtraSmallFontSize,
              ),
            ),
            gapW8,
          ],
          // Prayer time
          Text(
            prayerTime,
            style: textTheme.bodyMedium?.copyWith(
              color: themeColor.titleColor,
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          gapW16,
          // Alarm icon
          GestureDetector(
            onTap: onAlarmTap,
            child: Container(
              padding: padding8,
              decoration: BoxDecoration(
                color: themeColor.primaryColor10,
                borderRadius: radius8,
              ),
              child: SvgImage(
                isAlarmOn ? SvgPath.icVolumeHigh : SvgPath.icVolumeSlash,
                width: twentyPx,
                height: twentyPx,
                color: themeColor.subTitleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getPrayerIcon(String prayerName) {
    String iconPath;
    switch (prayerName.toLowerCase()) {
      case 'fajr':
      case 'ফজর':
        iconPath = SvgPath.icColorFajr;
        break;
      case 'dhuhur':
      case 'dhuhr':
      case 'যোহর':
        iconPath = SvgPath.icColorDhuhr;
        break;
      case 'asr':
      case 'আসর':
        iconPath = SvgPath.icColorAsr;
        break;
      case 'maghrib':
      case 'মাগরিব':
        iconPath = SvgPath.icColorMaghrib;
        break;
      case 'isha':
      case 'ইশা':
        iconPath = SvgPath.icColorIsha;
        break;
      default:
        iconPath = SvgPath.icColorDhuhr;
    }
    return SvgImage(iconPath, width: twentyEightPx, height: twentyEightPx);
  }
}
