import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_theme.dart';
import 'package:one_ummah/shared/components/switches/app_switch/src/app_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'enums/icon_type.dart';
import 'models/action_list_tile_config.dart';
import 'models/action_list_tile_theme.dart';
import 'widgets/gesture_wrapper.dart';
import 'widgets/icon_builder.dart';

class ActionListTile extends StatelessWidget {
  final ActionListTileConfig config;
  final ActionListTileTheme? theme;
  const ActionListTile({super.key, required this.config, this.theme});
  factory ActionListTile.svg({
    Key? key,
    required String title,
    required String iconPath,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    Widget? trailing,
    bool enabled = true,
    bool applyIconColor = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconPath,
        iconType: IconType.svg,
        onTap: onTap,
        trailing: trailing,
        enabled: enabled,
        applyIconColor: applyIconColor,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.icon({
    Key? key,
    required String title,
    required IconData iconData,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    Widget? trailing,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconData,
        onTap: onTap,
        trailing: trailing,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.radio({
    Key? key,
    required String title,
    required bool radioValue,
    required bool radioGroupValue,
    required ValueChanged<bool?> onRadioChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconType: IconType.radio,
        radioValue: radioValue,
        radioGroupValue: radioGroupValue,
        onRadioChanged: onRadioChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.checkbox({
    Key? key,
    required String title,
    required bool checkboxValue,
    required ValueChanged<bool?> onCheckboxChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconType: IconType.checkbox,
        checkboxValue: checkboxValue,
        onCheckboxChanged: onCheckboxChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.svgWithCheckbox({
    Key? key,
    required String title,
    required String iconPath,
    required bool checkboxValue,
    required ValueChanged<bool?> onCheckboxChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconPath,
        iconType: IconType.svgWithCheckbox,
        checkboxValue: checkboxValue,
        onCheckboxChanged: onCheckboxChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.iconWithCheckbox({
    Key? key,
    required String title,
    required IconData iconData,
    required bool checkboxValue,
    required ValueChanged<bool?> onCheckboxChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconData,
        iconType: IconType.materialIconWithCheckbox,
        checkboxValue: checkboxValue,
        onCheckboxChanged: onCheckboxChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.svgWithRadio({
    Key? key,
    required String title,
    required String iconPath,
    required bool radioValue,
    required bool radioGroupValue,
    required ValueChanged<bool?> onRadioChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconPath,
        iconType: IconType.svgWithRadio,
        radioValue: radioValue,
        radioGroupValue: radioGroupValue,
        onRadioChanged: onRadioChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.iconWithRadio({
    Key? key,
    required String title,
    required IconData iconData,
    required bool radioValue,
    required bool radioGroupValue,
    required ValueChanged<bool?> onRadioChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconData,
        iconType: IconType.materialIconWithRadio,
        radioValue: radioValue,
        radioGroupValue: radioGroupValue,
        onRadioChanged: onRadioChanged,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.svgWithSwitch({
    Key? key,
    required String title,
    required String iconPath,
    required bool switchValue,
    required ValueChanged<bool> onSwitchChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
    bool showSwitch = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconPath,
        iconType: IconType.svg,
        switchValue: switchValue,
        onSwitchChanged: onSwitchChanged,
        showSwitch: showSwitch,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.iconWithSwitch({
    Key? key,
    required String title,
    required IconData iconData,
    required bool switchValue,
    required ValueChanged<bool> onSwitchChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
    bool showSwitch = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        iconData: iconData,
        switchValue: switchValue,
        onSwitchChanged: onSwitchChanged,
        showSwitch: showSwitch,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  factory ActionListTile.switchOnly({
    Key? key,
    required String title,
    required bool switchValue,
    required ValueChanged<bool> onSwitchChanged,
    String? subtitle,
    VoidCallback? onTap,
    ActionListTileTheme? theme,
    bool enabled = true,
    bool showSwitch = true,
  }) {
    return ActionListTile(
      key: key,
      config: ActionListTileConfig(
        title: title,
        subtitle: subtitle,
        switchValue: switchValue,
        onSwitchChanged: onSwitchChanged,
        showSwitch: showSwitch,
        onTap: onTap,
        enabled: enabled,
      ),
      theme: theme,
    );
  }
  @override
  Widget build(BuildContext context) {
    final effectiveTheme = theme ?? const ActionListTileTheme();
    final materialTheme = Theme.of(context);
    final textColor = config.enabled
        ? effectiveTheme.textStyle.color
        : materialTheme.disabledColor;
    final textStyle = effectiveTheme.textStyle.copyWith(color: textColor);

    final subtitleStyle = materialTheme.textTheme.bodySmall?.copyWith(
      color: AppColor.namesOfAllahIconColorLight.withValues(alpha: 0.8),
      fontSize: meaningTextSizeSecond,
      letterSpacing: zeroPointOnePx,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.poppins,
    );
    final iconColor = config.enabled
        ? (effectiveTheme.iconColor ?? materialTheme.primaryColor)
        : materialTheme.disabledColor;
    final checkboxColor = config.enabled
        ? (effectiveTheme.checkboxColor ?? materialTheme.primaryColor)
        : materialTheme.disabledColor;
    final radioColor = config.enabled
        ? (effectiveTheme.radioColor ?? materialTheme.primaryColor)
        : materialTheme.disabledColor;
    final content = Container(
      padding: effectiveTheme.padding,
      constraints: BoxConstraints(
        minHeight: config.subtitle != null
            ? effectiveTheme.containerHeight + 20
            : effectiveTheme.containerHeight,
      ),
      decoration: BoxDecoration(
        color: effectiveTheme.backgroundColor,
        borderRadius: effectiveTheme.borderRadius,
      ),
      child: Row(
        crossAxisAlignment: effectiveTheme.crossAxisAlignment,
        mainAxisAlignment: effectiveTheme.mainAxisAlignment,
        children: [
          if (config.leading != null)
            config.leading!
          else if (config.iconData != null ||
              config.iconType == IconType.radio ||
              config.iconType == IconType.checkbox ||
              config.iconType == IconType.svgWithCheckbox ||
              config.iconType == IconType.materialIconWithCheckbox ||
              config.iconType == IconType.svgWithRadio ||
              config.iconType == IconType.materialIconWithRadio)
            IconBuilder.build(
              iconType: config.iconType,
              iconData: config.iconData,
              size: effectiveTheme.iconSize,
              color: iconColor,
              checkboxColor: checkboxColor,
              radioColor: radioColor,
              radioValue: config.radioValue,
              radioGroupValue: config.radioGroupValue,
              onRadioChanged: config.onRadioChanged,
              checkboxValue: config.checkboxValue,
              onCheckboxChanged: config.onCheckboxChanged,
              applyIconColor: config.applyIconColor,
            ),
          if (config.leading != null ||
              config.iconData != null ||
              config.iconType == IconType.radio ||
              config.iconType == IconType.checkbox ||
              config.iconType == IconType.svgWithCheckbox ||
              config.iconType == IconType.materialIconWithCheckbox ||
              config.iconType == IconType.svgWithRadio ||
              config.iconType == IconType.materialIconWithRadio)
            SizedBox(width: effectiveTheme.iconTextGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  config.title,
                  maxLines: effectiveTheme.maxLines,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
                if (config.subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    config.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                ],
              ],
            ),
          ),
          if (config.showSwitch && config.switchValue != null) ...[
            SizedBox(width: 8),
            AppSwitch(
              key: Key('switch_${config.title}'),
              initialValue: config.switchValue!,
              onChanged: config.enabled ? config.onSwitchChanged : null,
              enabled: config.enabled,
              switchTheme: AppSwitchTheme(
                //scale: 0.88,
                activeTrackColor: materialTheme.primaryColor.withValues(
                  alpha: 0.3,
                ),
                activeThumbColor: materialTheme.primaryColor,
                inactiveThumbColor: materialTheme.textTheme.bodyMedium?.color!
                    .withValues(alpha: 0.5),
                inactiveTrackColor: materialTheme.textTheme.bodyMedium?.color!
                    .withValues(alpha: 0.2),
                trackOutlineWidth: 1.5,
              ),
            ),
          ] else if (config.trailing != null) ...[
            SizedBox(width: 8),
            config.trailing!,
          ],
        ],
      ),
    );
    final keyName =
        'action_list_tile_${config.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_')}';
    return GestureWrapper(
      onTap:
          config.iconType == IconType.radio ||
              config.iconType == IconType.svgWithRadio ||
              config.iconType == IconType.materialIconWithRadio
          ? () => config.onRadioChanged?.call(true)
          : config.iconType == IconType.checkbox ||
                config.iconType == IconType.svgWithCheckbox ||
                config.iconType == IconType.materialIconWithCheckbox
          ? () =>
                config.onCheckboxChanged?.call(!(config.checkboxValue ?? false))
          : config.showSwitch && config.switchValue != null
          ? () => config.onSwitchChanged?.call(!(config.switchValue!))
          : config.onTap,
      enableRipple: effectiveTheme.enableRipple,
      borderRadius: effectiveTheme.borderRadius,
      keyName: keyName,
      enabled: config.enabled,
      child: content,
    );
  }
}
