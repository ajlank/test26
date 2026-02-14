import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Reusable Notification Time picker - can be used anywhere
class NotificationTimeItem extends StatelessWidget {
  const NotificationTimeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final bool isEnabled =
            presenter.currentUiState.dailyNotificationEnabled;
        final TimeOfDay notificationTime =
            presenter.currentUiState.notificationTime;

        return AnimatedOpacity(
          opacity: isEnabled ? 1.0 : 0.5,
          duration: const Duration(milliseconds: 200),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.setTime,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.bodyMediumFontSize,
                ),
              ),
              GestureDetector(
                onTap: isEnabled
                    ? () =>
                          _showTimePicker(context, presenter, notificationTime)
                    : null,
                child: Container(
                  height: fortyPx,
                  padding: padding10,
                  decoration: BoxDecoration(
                    color: themeColor.primaryColor.withValues(alpha: 0.08),
                    borderRadius: radius6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTimeOfDay(notificationTime, l10n),
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: themeColor.textSecondaryColor,
                        ),
                      ),
                      gapW5,
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: twentyPx,
                        color: themeColor.textSecondaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Format TimeOfDay to readable string with localized AM/PM
  String _formatTimeOfDay(TimeOfDay time, AppLocalizations l10n) {
    final int hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final String minute = time.minute.toString().padLeft(2, '0');
    final String period = time.period == DayPeriod.am ? "AM" : "PM";
    return '$hour:$minute $period';
  }

  /// Show time picker dialog (dial mode only, no toggle button)
  Future<void> _showTimePicker(
    BuildContext context,
    SettingsPresenter presenter,
    TimeOfDay initialTime,
  ) async {
    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
      initialEntryMode: TimePickerEntryMode.dialOnly,
      builder: (BuildContext context, Widget? child) {
        // Force English locale for time picker to avoid Bangla numeral issues
        return Localizations.override(
          context: context,
          locale: const Locale('en'),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
            child: child!,
          ),
        );
      },
    );

    if (selectedTime != null) {
      presenter.changeNotificationTime(selectedTime);
    }
  }
}
