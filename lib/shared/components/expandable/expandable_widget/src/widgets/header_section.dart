import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import '../models/expandable_config.dart';
import '../models/expandable_theme.dart';

class HeaderSection extends StatelessWidget {
  final ExpandableConfig config;
  final ExpandableTheme theme;
  final ThemeData materialTheme;

  const HeaderSection({
    super.key,
    required this.config,
    required this.theme,
    required this.materialTheme,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle? titleStyle =
        theme.titleStyle ??
        materialTheme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          height: 1.3,
        );

    final TextStyle? subtitleStyle =
        theme.subtitleStyle ??
        materialTheme.textTheme.bodySmall?.copyWith(
          color: materialTheme.textTheme.bodySmall?.color?.withValues(
            alpha: 0.7,
          ),
        );

    return Material(
      color: Colors.transparent,
      child: OnTapWidget(
        onTap: config.enabled ? config.onHeaderTap : null,
        enableRipple: theme.enableRipple,
        splashColor: materialTheme.splashColor.withValues(alpha: 0.1),
        highlightColor: materialTheme.highlightColor.withValues(alpha: 0.05),
        child: Container(
          padding: theme.headerPadding,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (config.headerLeading != null) ...[
                config.headerLeading!,
                gapW10,
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      config.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: titleStyle?.copyWith(
                        color: config.enabled
                            ? titleStyle.color
                            : materialTheme.disabledColor,
                        fontWeight: FontWeight.w600,
                        fontSize: context.titleLargeFontSize,
                      ),
                    ),
                    if (config.subtitle != null) ...[
                      gapH8,
                      Text(
                        config.subtitle!,
                        style: subtitleStyle?.copyWith(
                          color: config.enabled
                              ? subtitleStyle.color
                              : materialTheme.disabledColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (config.headerTrailing != null) ...[
                gapW16,
                config.headerTrailing!,
              ] else if (config.enabled) ...[
                gapW16,
                AnimatedRotation(
                  duration: theme.animationDuration,
                  turns: config.isExpanded ? 0.5 : 0,
                  curve: Curves.fastOutSlowIn,
                  child: Icon(Icons.expand_more),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
