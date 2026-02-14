import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import '../models/content_card_widget_config.dart';
import '../models/content_card_theme.dart';
import 'content_card_action_button.dart';
import 'content_card_action_icon.dart';

class BookmarkActionWidget extends StatelessWidget {
  const BookmarkActionWidget({
    super.key,
    required this.config,
    required this.theme,
    required this.actionColor,
  });

  final ContentCardWidgetConfig config;
  final ContentCardTheme theme;
  final Color actionColor;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (config.isBookmarked && config.bookmarkFolderCount > 1) {
      return ContentCardActionButton(
        onPressed: config.onBookmarkPressed,
        tooltip: l10n.bookmarkedInFolders(config.bookmarkFolderCount),
        icon: ContentCardActionIcon(
          materialIcon: Icons.bookmark,
          svgPath: config.useSvgIcons ? SvgPath.icBookmarkDouble : null,
          color: actionColor,
          size: theme.actionIconSize,
          useSvgIcon: config.useSvgIcons,
        ),
      );
    }

    return ContentCardActionButton(
      onPressed: config.onBookmarkPressed,
      tooltip: config.isBookmarked ? l10n.bookmarked : l10n.bookmark,
      icon: ContentCardActionIcon(
        materialIcon: config.isBookmarked
            ? Icons.bookmark
            : Icons.bookmark_outline,
        svgPath: config.useSvgIcons
            ? (config.isBookmarked
                  ? SvgPath.icBookmarkFill
                  : config.bookmarkIconSvg)
            : null,
        color: actionColor,
        size: theme.actionIconSize,
        useSvgIcon: config.useSvgIcons,
      ),
    );
  }
}
