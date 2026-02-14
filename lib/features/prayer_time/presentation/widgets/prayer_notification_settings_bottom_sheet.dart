import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_theme.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_widget.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Result enum for navigation between bottom sheets
enum _SettingsSheetResult {
  openSoundPicker,
  openReminderPicker,
  saved,
}

/// Bottom sheet for configuring prayer notification settings
class PrayerNotificationSettingsBottomSheet extends StatefulWidget {
  final PrayerType prayerType;
  final bool isEnabled;
  final Set<int> selectedDays;
  final NotificationSound selectedSound;
  final PreAdhanReminder selectedReminder;
  final void Function(PrayerAlarmSettings settings) onSave;

  const PrayerNotificationSettingsBottomSheet({
    super.key,
    required this.prayerType,
    required this.isEnabled,
    required this.selectedDays,
    required this.selectedSound,
    required this.selectedReminder,
    required this.onSave,
  });

  /// Static method to show the bottom sheet with nested navigation support
  static Future<void> show({
    required BuildContext context,
    required PrayerType prayerType,
    required PrayerAlarmSettings initialSettings,
    required void Function(PrayerAlarmSettings settings) onSave,
  }) async {
    if (!context.mounted) return;

    final prayerName = _getPrayerDisplayNameStatic(context, prayerType);
    final title = context.l10n.prayerNotificationSettings(prayerName);

    // Mutable state that persists across bottom sheet reopens
    bool isEnabled = initialSettings.isEnabled;
    Set<int> selectedDays = Set.from(initialSettings.repeatDays);
    NotificationSound selectedSound = initialSettings.notificationSound;
    PreAdhanReminder selectedReminder = initialSettings.preAdhanReminder;

    while (context.mounted) {
      final result = await FlexiBottomSheet.show<_SettingsSheetResult>(
        context: context,
        title: title,
        useDynamicHeight: true,
        backgroundColor: context.colors.cardBgColor,
        child: PrayerNotificationSettingsBottomSheet(
          prayerType: prayerType,
          isEnabled: isEnabled,
          selectedDays: selectedDays,
          selectedSound: selectedSound,
          selectedReminder: selectedReminder,
          onSave: onSave,
        ),
      );

      if (!context.mounted) return;

      if (result == _SettingsSheetResult.openSoundPicker) {
        // Show sound picker
        final newSound = await _showSoundPicker(
          context: context,
          currentSound: selectedSound,
        );

        if (newSound != null) {
          selectedSound = newSound;
        }

        if (!context.mounted) return;
        continue;
      }

      if (result == _SettingsSheetResult.openReminderPicker) {
        // Show reminder picker
        final newReminder = await _showReminderPicker(
          context: context,
          currentReminder: selectedReminder,
        );

        if (newReminder != null) {
          selectedReminder = newReminder;
        }

        if (!context.mounted) return;
        continue;
      }

      // User dismissed or saved - exit loop
      break;
    }
  }

  static String _getPrayerDisplayNameStatic(
    BuildContext context,
    PrayerType type,
  ) {
    switch (type) {
      case PrayerType.fajr:
        return context.l10n.fajr;
      case PrayerType.dhuhr:
        return context.l10n.dhuhr;
      case PrayerType.asr:
        return context.l10n.asr;
      case PrayerType.maghrib:
        return context.l10n.maghrib;
      case PrayerType.isha:
        return context.l10n.isha;
      default:
        return type.name;
    }
  }

  /// Show notification sound picker bottom sheet
  static Future<NotificationSound?> _showSoundPicker({
    required BuildContext context,
    required NotificationSound currentSound,
  }) async {
    final themeColor = context.colors;
    return FlexiBottomSheet.show<NotificationSound>(
      context: context,
      title: context.l10n.selectNotificationSound,
      backgroundColor: themeColor.cardBgColor,
      useDynamicHeight: true,
      children: [
        gapH10,
        ...NotificationSound.values.map((sound) {
          final isSelected = currentSound == sound;
          return ActionListTile.radio(
            title: sound.displayName,
            radioValue: isSelected,
            radioGroupValue: true,
            onRadioChanged: (_) => Navigator.pop(context, sound),
            onTap: () => Navigator.pop(context, sound),
            theme: ActionListTileTheme(
              padding: EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: fourPx,
              ),
              textStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: context.labelSmallFontSize,
                color: themeColor.titleColor,
              ),
            ),
          );
        }),
        gapH18,
      ],
    );
  }

  /// Show pre-adhan reminder picker bottom sheet
  static Future<PreAdhanReminder?> _showReminderPicker({
    required BuildContext context,
    required PreAdhanReminder currentReminder,
  }) async {
    final themeColor = context.colors;
    return FlexiBottomSheet.show<PreAdhanReminder>(
      context: context,
      title: context.l10n.selectPreAdhanReminder,
      backgroundColor: themeColor.cardBgColor,
      useDynamicHeight: true,
      children: [
        gapH10,
        ...PreAdhanReminder.values.map((reminder) {
          final isSelected = currentReminder == reminder;
          return ActionListTile.radio(
            title: reminder.displayName,
            radioValue: isSelected,
            radioGroupValue: true,
            onRadioChanged: (_) => Navigator.pop(context, reminder),
            onTap: () => Navigator.pop(context, reminder),
            theme: ActionListTileTheme(
              padding: EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: fourPx,
              ),
              textStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: context.labelSmallFontSize,
                color: themeColor.titleColor,
              ),
            ),
          );
        }),
        gapH18,
      ],
    );
  }

  @override
  State<PrayerNotificationSettingsBottomSheet> createState() =>
      _PrayerNotificationSettingsBottomSheetState();
}

class _PrayerNotificationSettingsBottomSheetState
    extends State<PrayerNotificationSettingsBottomSheet> {
  late bool _isEnabled;
  late Set<int> _selectedDays;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.isEnabled;
    _selectedDays = Set.from(widget.selectedDays);
  }

  String _getRepeatDaysDisplay() {
    final l10n = context.l10n;
    if (_selectedDays.length == 7) return l10n.everyday;
    if (_selectedDays.isEmpty) return l10n.never;

    final dayNames = [
      l10n.sunShort,
      l10n.monShort,
      l10n.tueShort,
      l10n.wedShort,
      l10n.thuShort,
      l10n.friShort,
      l10n.satShort,
    ];
    final selectedDays = _selectedDays.toList()..sort();
    return selectedDays.map((d) => dayNames[d]).join(', ');
  }

  void _toggleDay(int day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        _selectedDays.remove(day);
      } else {
        _selectedDays.add(day);
      }
    });
  }

  void _saveSettings() {
    final settings = PrayerAlarmSettings(
      prayerType: widget.prayerType,
      isEnabled: _isEnabled,
      repeatDays: _selectedDays,
      notificationSound: widget.selectedSound,
      preAdhanReminder: widget.selectedReminder,
    );
    widget.onSave(settings);
    context.navigatorPop(result: _SettingsSheetResult.saved);
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: paddingH12,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH16,

          // Notify toggle
          _buildNotifyToggle(context, textTheme, themeColor),
          gapH20Pixels,

          // Repeats section
          _buildRepeatsSection(context, textTheme, themeColor),
          gapH20Pixels,

          // Notification sound
          _buildNotificationSoundTile(context, textTheme, themeColor),
          gapH16,

          // Pre-Adhan Reminder
          _buildPreAdhanReminderTile(context, textTheme, themeColor),
          gapH24,

          // Save button
          SubmitButton(
            title: context.l10n.save,
            buttonColor: themeColor.primaryColor,
            textColor: AppColor.white,
            buttonRadius: twelvePx,
            buttonHeight: fiftyPx,
            fontSize: context.buttonTextFontSize,
            fontWeight: FontWeight.w500,
            onTap: _saveSettings,
          ),
          gapH18,
        ],
      ),
    );
  }

  Widget _buildNotifyToggle(
    BuildContext context,
    TextTheme textTheme,
    dynamic themeColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.l10n.notify,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: context.bodyMediumFontSize,
            color: themeColor.titleColor,
          ),
        ),
        AppSwitch(
          initialValue: _isEnabled,
          onChanged: (value) {
            setState(() {
              _isEnabled = value;
            });
          },
          switchTheme: AppSwitchTheme(
            activeTrackColor: themeColor.primaryColor.withValues(alpha: 0.3),
            activeThumbColor: themeColor.primaryColor,
            inactiveThumbColor: themeColor.titleColor.withValues(alpha: 0.5),
            inactiveTrackColor: themeColor.titleColor.withValues(alpha: 0.2),
            trackOutlineWidth: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildRepeatsSection(
    BuildContext context,
    TextTheme textTheme,
    dynamic themeColor,
  ) {
    final l10n = context.l10n;
    final dayLabels = [
      l10n.sunLetter,
      l10n.monLetter,
      l10n.tueLetter,
      l10n.wedLetter,
      l10n.thuLetter,
      l10n.friLetter,
      l10n.satLetter,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.repeats,
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: context.bodyMediumFontSize,
                color: themeColor.titleColor,
              ),
            ),
            Text(
              _getRepeatDaysDisplay(),
              style: textTheme.bodyMedium?.copyWith(
                color: themeColor.subTitleColor,
                fontSize: context.bodyMediumFontSize,
              ),
            ),
          ],
        ),
        gapH12,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(7, (index) {
            final isSelected = _selectedDays.contains(index);
            return GestureDetector(
              onTap: () => _toggleDay(index),
              child: Container(
                width: fortyPx,
                height: fortyPx,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? themeColor.primaryColor
                      : themeColor.primaryColor10,
                ),
                alignment: Alignment.center,
                child: Text(
                  dayLabels[index],
                  style: textTheme.bodyMedium?.copyWith(
                    color: isSelected ? AppColor.white : themeColor.titleColor,
                    fontWeight: FontWeight.w600,
                    fontSize: context.labelSmallFontSize,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildNotificationSoundTile(
    BuildContext context,
    TextTheme textTheme,
    dynamic themeColor,
  ) {
    return GestureDetector(
      onTap: () {
        // Close this sheet and signal to open sound picker
        context.navigatorPop(result: _SettingsSheetResult.openSoundPicker);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            context.l10n.notificationSound,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: context.bodyMediumFontSize,
              color: themeColor.titleColor,
            ),
          ),
          Row(
            children: [
              Text(
                widget.selectedSound.displayName,
                style: textTheme.bodyMedium?.copyWith(
                  color: themeColor.subTitleColor,
                  fontSize: context.bodyMediumFontSize,
                ),
              ),
              gapW4,
              Icon(
                Icons.chevron_right_rounded,
                color: themeColor.subTitleColor,
                size: twentyFourPx,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPreAdhanReminderTile(
    BuildContext context,
    TextTheme textTheme,
    dynamic themeColor,
  ) {
    return GestureDetector(
      onTap: () {
        // Close this sheet and signal to open reminder picker
        context.navigatorPop(result: _SettingsSheetResult.openReminderPicker);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            context.l10n.preAdhanReminder,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: context.bodyMediumFontSize,
              color: themeColor.titleColor,
            ),
          ),
          Row(
            children: [
              Text(
                widget.selectedReminder.displayName,
                style: textTheme.bodyMedium?.copyWith(
                  color: themeColor.subTitleColor,
                  fontSize: context.bodyMediumFontSize,
                ),
              ),
              gapW4,
              Icon(
                Icons.chevron_right_rounded,
                color: themeColor.subTitleColor,
                size: twentyFourPx,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
