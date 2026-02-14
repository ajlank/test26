import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class SehriIftarRow extends StatelessWidget {
  final String sehriTime;
  final String iftarTime;

  const SehriIftarRow({
    super.key,
    required this.sehriTime,
    required this.iftarTime,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(
        // horizontal: twelvePx,
        vertical: fourteenPx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
        border: Border.all(color: themeColor.borderColor, width: 1),
      ),
      child: Row(
        children: [
          // Iftar Section
          Expanded(
            child: _TimeSection(
              label: l10n.todayIftarTime,
              time: iftarTime,
              iconPath: SvgPath.icColorDhuhr,
              iconBackgroundColor: const Color(0xFFFFF3E0),
            ),
          ),
          // Vertical Divider
          Container(height: fortyPx, width: 1, color: themeColor.borderColor),
          // Suhoor Section
          Expanded(
            child: _TimeSection(
              label: l10n.todaySuhoorTime,
              time: sehriTime,
              iconPath: SvgPath.icColorIsha,
              iconBackgroundColor: const Color(0xFFE3F2FD),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatTimeWithEnglishPeriod(String time, BuildContext context) {
  final parts = time.trim().split(' ');
  if (parts.isEmpty) return time;

  // Localize only the time numbers, keep AM/PM in English
  String localizedTime = parts[0].toLocalizedNumber(context);

  if (parts.length > 1) {
    return '$localizedTime ${parts[1]}';
  }

  return localizedTime;
}

class _TimeSection extends StatelessWidget {
  final String label;
  final String time;
  final String iconPath;
  final Color iconBackgroundColor;

  const _TimeSection({
    required this.label,
    required this.time,
    required this.iconPath,
    required this.iconBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // SizedBox(width: leftGap),
        SvgImage(iconPath, width: twentyEightPx, height: twentyEightPx),
        gapW8,
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label
                    .split(' ')
                    .map(
                      (word) => word.isNotEmpty
                          ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
                          : '',
                    )
                    .join(' '),
                style: textTheme.bodySmall?.copyWith(
                  color: themeColor.textPrimaryColor,
                  fontSize: context.labelExtraSmallFontSize,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              gapH2,
              Text(
                _formatTimeWithEnglishPeriod(time, context),
                style: textTheme.bodyLarge?.copyWith(
                  color: themeColor.titleColor,
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
