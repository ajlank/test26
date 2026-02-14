import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class CurrentPrayerCard extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  final String nextPrayer;
  final String countdown;

  const CurrentPrayerCard({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    required this.nextPrayer,
    required this.countdown,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
        border: Border.all(color: themeColor.borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Now label
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: fourPx,
            ),
            decoration: BoxDecoration(
              color: themeColor.primaryColor10,
              borderRadius: radius6,
            ),
            child: Text(
              l10n.nowLabel,
              style: textTheme.bodySmall?.copyWith(
                color: themeColor.primaryColor,
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          gapH8,
          // Prayer name with icon
          Row(
            children: [
              Text(
                prayerName,
                style: textTheme.titleMedium?.copyWith(
                  color: themeColor.titleColor,
                  fontSize: context.titleMediumFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
              gapW6,
              _getPrayerIcon(prayerName),
            ],
          ),
          gapH4,
          // Prayer time
          Text(
            prayerTime,
            style: textTheme.headlineMedium?.copyWith(
              color: themeColor.titleColor,
              fontSize: context.headlineLargeFontSize,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          // Next prayer countdown
          Text(
            l10n.nextPrayerIn(nextPrayer, countdown),
            style: textTheme.bodySmall?.copyWith(
              color: themeColor.subTitleColor,
              fontSize: context.labelExtraSmallFontSize,
              fontWeight: FontWeight.w400,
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
    return SvgImage(iconPath, width: twentySixPx, height: twentySixPx);
  }
}
