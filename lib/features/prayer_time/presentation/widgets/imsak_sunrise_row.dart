import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class ImsakSunriseRow extends StatelessWidget {
  final String imsakTime;
  final String sunriseTime;

  const ImsakSunriseRow({
    super.key,
    required this.imsakTime,
    required this.sunriseTime,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: sixPx, horizontal: tenPx),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(color: themeColor.borderColor, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              l10n.imsakWithTime(imsakTime).toLocalizedNumber(context),
              style: textTheme.bodySmall?.copyWith(
                color: themeColor.textPrimaryColor,
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
            gapW8,
            Container(
              width: fourPx,
              height: fourPx,
              decoration: BoxDecoration(
                color: themeColor.subTitleColor,
                shape: BoxShape.circle,
              ),
            ),
            gapW8,
            Text(
              l10n.sunriseWithTime(sunriseTime).toLocalizedNumber(context),
              style: textTheme.bodySmall?.copyWith(
                color: themeColor.textPrimaryColor,
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
