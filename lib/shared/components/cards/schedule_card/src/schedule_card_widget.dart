import 'package:flutter/material.dart';
import 'schedule_card_config.dart';
import 'schedule_card_theme.dart';

class ScheduleCard extends StatelessWidget {
  final ScheduleCardConfig config;
  final ScheduleCardTheme? theme;

  const ScheduleCard({super.key, required this.config, this.theme});

  factory ScheduleCard.basic({
    Key? key,
    required String scheduleName,
    required String totalDua,
    required String scheduleTime,
    VoidCallback? onTap,
    VoidCallback? onMoreTap,
    ScheduleCardTheme? theme,
    bool enabled = true,
    String totalDuaLabel = 'Total Dua:',
    String scheduleTimeLabel = 'Schedule time:',
  }) {
    return ScheduleCard(
      key: key,
      config: ScheduleCardConfig(
        scheduleName: scheduleName,
        totalDua: totalDua,
        scheduleTime: scheduleTime,
        onTap: onTap,
        onMoreTap: onMoreTap,
        enabled: enabled,
        totalDuaLabel: totalDuaLabel,
        scheduleTimeLabel: scheduleTimeLabel,
      ),
      theme: theme,
    );
  }

  factory ScheduleCard.withCustomIcon({
    Key? key,
    required String scheduleName,
    required String totalDua,
    required String scheduleTime,
    required Widget leadingIcon,
    VoidCallback? onTap,
    VoidCallback? onMoreTap,
    ScheduleCardTheme? theme,
    bool enabled = true,
    String totalDuaLabel = 'Total Dua:',
    String scheduleTimeLabel = 'Schedule time:',
  }) {
    return ScheduleCard(
      key: key,
      config: ScheduleCardConfig(
        scheduleName: scheduleName,
        totalDua: totalDua,
        scheduleTime: scheduleTime,
        leadingIcon: leadingIcon,
        onTap: onTap,
        onMoreTap: onMoreTap,
        enabled: enabled,
        totalDuaLabel: totalDuaLabel,
        scheduleTimeLabel: scheduleTimeLabel,
      ),
      theme: theme,
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveTheme = theme ?? const ScheduleCardTheme();
    final materialTheme = Theme.of(context);

    final titleStyle = effectiveTheme.titleStyle.copyWith(
      color: config.enabled
          ? effectiveTheme.titleColor
          : materialTheme.disabledColor,
    );

    final subtitleStyle = effectiveTheme.subtitleStyle.copyWith(
      color: config.enabled
          ? effectiveTheme.subtitleColor
          : materialTheme.disabledColor,
    );

    final iconColor = config.enabled
        ? effectiveTheme.iconColor
        : materialTheme.disabledColor;

    final moreIconColor = config.enabled
        ? effectiveTheme.moreIconColor
        : materialTheme.disabledColor;

    final content = Container(
      padding: effectiveTheme.padding,
      decoration: BoxDecoration(
        color: effectiveTheme.backgroundColor,
        borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
        border: effectiveTheme.borderColor != null
            ? Border.all(
                color: effectiveTheme.borderColor!,
                width: effectiveTheme.borderWidth ?? 1.0,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: effectiveTheme.iconSize,
                      height: effectiveTheme.iconSize,
                      decoration: BoxDecoration(
                        color: effectiveTheme.iconBackgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child:
                            config.leadingIcon ??
                            Icon(
                              Icons.calendar_today,
                              color: iconColor,
                              size: 20,
                            ),
                      ),
                    ),
                    SizedBox(width: effectiveTheme.iconTextGap),
                    Expanded(
                      child: Text(
                        config.scheduleName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: titleStyle,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: config.enabled ? config.onMoreTap : null,
                icon: Icon(Icons.more_vert, color: moreIconColor, size: 22),
                splashRadius: 16,
              ),
            ],
          ),
          SizedBox(height: effectiveTheme.headerBottomGap),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${config.totalDuaLabel} ${config.totalDua}',
                style: subtitleStyle,
              ),
              SizedBox(height: effectiveTheme.detailsGap),
              Text(
                '${config.scheduleTimeLabel} ${config.scheduleTime}',
                style: subtitleStyle,
              ),
            ],
          ),
        ],
      ),
    );

    final keyName =
        'schedule_card_${config.scheduleName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_')}';

    return InkWell(
      key: Key(keyName),
      onTap: config.enabled ? config.onTap : null,
      borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
      child: content,
    );
  }
}
