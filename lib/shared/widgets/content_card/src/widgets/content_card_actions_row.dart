import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import '../models/content_card_widget_config.dart';
import '../models/content_card_theme.dart';
import 'bookmark_action_widget.dart';
import 'content_card_action_button.dart';
import 'content_card_action_icon.dart';

class ContentCardActionsRow extends StatelessWidget {
  final ContentCardWidgetConfig config;

  final ContentCardTheme theme;

  const ContentCardActionsRow({
    super.key,
    required this.config,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final materialTheme = Theme.of(context);
    final actionColor = theme.actionIconColor ?? materialTheme.primaryColor;
    final actions = <Widget>[];

    if (config.showCopyAction) {
      actions.add(
        ContentCardActionButton(
          onPressed: config.onCopyPressed,
          tooltip: l10n.copy,
          icon: ContentCardActionIcon(
            materialIcon: Icons.copy,
            svgPath: config.copyIconSvg,
            color: actionColor,
            size: theme.actionIconSize,
            useSvgIcon: config.useSvgIcons,
          ),
        ),
      );
    }

    if (config.showBookmarkAction) {
      actions.add(
        BookmarkActionWidget(
          config: config,
          theme: theme,
          actionColor: actionColor,
        ),
      );
    }

    if (config.showPlayAction && config.onPlayPressed != null) {
      actions.add(
        ContentCardActionButton(
          onPressed: config.onPlayPressed,
          tooltip: l10n.play,
          icon: ContentCardActionIcon(
            materialIcon: Icons.play_arrow_outlined,
            svgPath: config.playIconSvg,
            color: actionColor,
            size: theme.actionIconSize,
            useSvgIcon: config.useSvgIcons,
          ),
        ),
      );
    }

    if (config.showShareAction) {
      actions.add(
        ContentCardActionButton(
          onPressed: config.onSharePressed,
          tooltip: l10n.share,
          icon: ContentCardActionIcon(
            materialIcon: Icons.share_outlined,
            svgPath: config.shareIconSvg,
            color: actionColor,
            size: theme.actionIconSize,
            useSvgIcon: config.useSvgIcons,
          ),
        ),
      );
    }

    if (config.showOptionsAction) {
      actions.add(
        ContentCardActionButton(
          onPressed:
              config.onOptionsActionPressed ?? config.onHeaderTrailingPressed,
          tooltip: l10n.moreOptions,
          icon: ContentCardActionIcon(
            materialIcon: Icons.more_vert,
            svgPath: config.optionsIconSvg,
            color: actionColor,
            size: theme.actionIconSize,
            useSvgIcon: config.useSvgIcons,
          ),
        ),
      );
    }

    if (actions.isEmpty) {
      return const SizedBox.shrink();
    }

    final bool useEvenSpacing = theme.actionsButtonSpacing <= 0;
    final List<Widget> children;

    if (useEvenSpacing) {
      children = actions;
    } else {
      children = <Widget>[];
      for (int i = 0; i < actions.length; i++) {
        children.add(actions[i]);
        if (i < actions.length - 1) {
          children.add(SizedBox(width: theme.actionsButtonSpacing));
        }
      }
    }

    final mainAxisAlignment = useEvenSpacing
        ? MainAxisAlignment.spaceBetween
        : MainAxisAlignment.spaceEvenly;

    return RepaintBoundary(
      child: Padding(
        padding: theme.actionsPadding,
        child: Row(mainAxisAlignment: mainAxisAlignment, children: children),
      ),
    );
  }
}
