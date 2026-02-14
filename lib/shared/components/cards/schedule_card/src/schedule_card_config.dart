import 'package:flutter/material.dart';

class ScheduleCardConfig {
  final String scheduleName;
  final String totalDua;
  final String scheduleTime;
  final Widget? leadingIcon;
  final VoidCallback? onTap;
  final VoidCallback? onMoreTap;
  final bool enabled;
  final String totalDuaLabel;
  final String scheduleTimeLabel;

  const ScheduleCardConfig({
    required this.scheduleName,
    required this.totalDua,
    required this.scheduleTime,
    this.leadingIcon,
    this.onTap,
    this.onMoreTap,
    this.enabled = true,
    required this.totalDuaLabel,
    required this.scheduleTimeLabel,
  });

  ScheduleCardConfig copyWith({
    String? scheduleName,
    String? totalDua,
    String? scheduleTime,
    Widget? leadingIcon,
    VoidCallback? onTap,
    VoidCallback? onMoreTap,
    bool? enabled,
    String? totalDuaLabel,
    String? scheduleTimeLabel,
  }) {
    return ScheduleCardConfig(
      scheduleName: scheduleName ?? this.scheduleName,
      totalDua: totalDua ?? this.totalDua,
      scheduleTime: scheduleTime ?? this.scheduleTime,
      leadingIcon: leadingIcon ?? this.leadingIcon,
      onTap: onTap ?? this.onTap,
      onMoreTap: onMoreTap ?? this.onMoreTap,
      enabled: enabled ?? this.enabled,
      totalDuaLabel: totalDuaLabel ?? this.totalDuaLabel,
      scheduleTimeLabel: scheduleTimeLabel ?? this.scheduleTimeLabel,
    );
  }
}
