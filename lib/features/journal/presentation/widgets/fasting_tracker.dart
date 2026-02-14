import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A simple widget for tracking whether the user fasted today
class FastingTracker extends StatelessWidget {
  /// Whether fasting is completed for today
  final bool isFasting;

  /// Callback when the checkbox is toggled
  final ValueChanged<bool> onChanged;

  const FastingTracker({
    super.key,
    required this.isFasting,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: () => onChanged(!isFasting),
      child: Container(
        padding: padding16,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius16,
        ),
        child: Row(
          children: [
            // Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: twentyFourPx,
              height: twentyFourPx,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isFasting
                    ? AppColor.primaryColorLight100
                    : Colors.transparent,
                border: isFasting
                    ? null
                    : Border.all(
                        color: themeColor.subTitleColor,
                        width: twoPx,
                      ),
              ),
              child: isFasting
                  ? const Icon(
                      Icons.check,
                      color: AppColor.white,
                      size: sixteenPx,
                    )
                  : null,
            ),
            gapW12,
            // Label
            Expanded(
              child: Text(
                'Did you fast today?',
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w600,
                  color: themeColor.textPrimaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
