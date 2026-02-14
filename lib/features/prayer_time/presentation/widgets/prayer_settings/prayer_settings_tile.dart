import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_theme.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_widget.dart';

/// A reusable settings tile widget for prayer settings pages.
/// Supports navigation tiles, switch tiles, and info-only tiles.
class PrayerSettingsTile extends StatelessWidget {
  const PrayerSettingsTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.showArrow = true,
    this.enabled = true,
  });

  /// Creates a tile with a trailing arrow for navigation
  factory PrayerSettingsTile.navigation({
    Key? key,
    required String title,
    String? subtitle,
    Widget? leading,
    required VoidCallback onTap,
    bool enabled = true,
  }) {
    return PrayerSettingsTile(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: leading,
      onTap: onTap,
      showArrow: true,
      enabled: enabled,
    );
  }

  /// Creates a tile with a switch toggle
  factory PrayerSettingsTile.toggle({
    Key? key,
    required String title,
    String? subtitle,
    Widget? leading,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
  }) {
    return PrayerSettingsTile(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: leading,
      trailing: _SwitchTrailing(value: value, onChanged: onChanged),
      showArrow: false,
      onTap: () => onChanged(!value),
      enabled: enabled,
    );
  }

  /// Creates an info-only tile without any trailing widget
  factory PrayerSettingsTile.info({
    Key? key,
    required String title,
    String? subtitle,
    Widget? leading,
    VoidCallback? onTap,
    bool enabled = true,
  }) {
    return PrayerSettingsTile(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: leading,
      showArrow: false,
      onTap: onTap,
      enabled: enabled,
    );
  }

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showArrow;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: radius12,
        child: Padding(
          padding: paddingV12,
          child: Row(
            children: [
              if (leading != null) ...[leading!, gapW12],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: enabled
                            ? themeColor.titleColor
                            : themeColor.subTitleColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      gapH4,
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: context.bodySmallFontSize,
                          color: themeColor.subTitleColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null)
                trailing!
              else if (showArrow)
                Icon(
                  Icons.chevron_right_rounded,
                  color: themeColor.subTitleColor,
                  size: twentyFourPx,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwitchTrailing extends StatelessWidget {
  const _SwitchTrailing({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppSwitch(
      initialValue: value,
      onChanged: onChanged,
      switchTheme: AppSwitchTheme(
        activeTrackColor: theme.primaryColor.withValues(alpha: 0.3),
        activeThumbColor: theme.primaryColor,
        inactiveThumbColor: theme.textTheme.bodyMedium?.color?.withValues(
          alpha: 0.5,
        ),
        inactiveTrackColor: theme.textTheme.bodyMedium?.color?.withValues(
          alpha: 0.2,
        ),
        trackOutlineWidth: 1.5,
      ),
    );
  }
}
