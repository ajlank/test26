import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'hexagonal_avatar.dart';

/// Custom header for Hadith content cards
/// Uses hexagonal avatar instead of circular avatar
class HadithCardHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String avatarText;

  /// Color for the hexagonal avatar (book color from database)
  final Color? hexagonColor;
  final bool isBookmarked;
  final int bookmarkFolderCount;
  final bool isPinned;
  final String? trailingText;
  final Color? trailingTextBackgroundColor;
  final VoidCallback? onTrailingTextPressed;
  final bool showTrailingButton;
  final VoidCallback? onTrailingButtonPressed;
  final EdgeInsetsGeometry padding;

  const HadithCardHeader({
    super.key,
    required this.title,
    this.subtitle,
    required this.avatarText,
    this.hexagonColor,
    this.isBookmarked = false,
    this.bookmarkFolderCount = 0,
    this.isPinned = false,
    this.trailingText,
    this.trailingTextBackgroundColor,
    this.onTrailingTextPressed,
    this.showTrailingButton = true,
    this.onTrailingButtonPressed,
    this.padding = const EdgeInsets.fromLTRB(
      twelvePx,
      twelvePx,
      twelvePx,
      twelvePx,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final materialTheme = Theme.of(context);

    return SelectionContainer.disabled(
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            // Hexagonal Avatar
            Padding(
              padding: const EdgeInsets.only(right: fifteenPx),
              child: HexagonalAvatar(
                text: avatarText,
                size: fortyFivePx,
                textColor: materialTheme.colorScheme.onPrimary,
                hexagonColor: hexagonColor,
              ),
            ),
            gapW12,

            // Title and subtitle section
            Expanded(
              child: Transform.translate(
                offset: const Offset(-16.0, 0.0),
                child: _buildTitleSection(context, materialTheme),
              ),
            ),

            // Trailing section with status icons, grade badge and menu
            if (trailingText != null ||
                showTrailingButton ||
                isBookmarked ||
                isPinned)
              gapW12,

            // Bookmark icon (shown next to grade badge)
            if (isBookmarked)
              SvgPicture.asset(
                bookmarkFolderCount > 1
                    ? SvgPath.icBookmarkDouble
                    : SvgPath.icBookmarkFill,
                width: twentyTwoPx,
                height: twentyTwoPx,
                colorFilter: ColorFilter.mode(
                  materialTheme.colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),

            if (isBookmarked && (isPinned || trailingText != null)) gapW12,

            // Pin icon (shown next to grade badge)
            if (isPinned)
              SvgPicture.asset(
                SvgPath.icPin,
                width: twentyTwoPx,
                height: twentyTwoPx,
                colorFilter: ColorFilter.mode(
                  materialTheme.colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),

            if (isPinned && trailingText != null) gapW6,

            if (trailingText != null)
              _buildTrailingTextBadge(context, materialTheme),

            if (trailingText != null && showTrailingButton) gapW8,

            if (showTrailingButton)
              _buildTrailingIconButton(context, materialTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleSection(BuildContext context, ThemeData materialTheme) {
    // If no subtitle, just show title
    if (subtitle == null) {
      return Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: materialTheme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: context.titleMediumFontSize,
          color: materialTheme.colorScheme.onSurface,
        ),
      );
    }

    // Show title + subtitle in a column
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: materialTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: context.titleMediumFontSize,
            color: materialTheme.colorScheme.onSurface,
          ),
        ),
        gapH2,
        Text(
          subtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: materialTheme.textTheme.bodySmall?.copyWith(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w400,
            color: materialTheme.colorScheme.onSurfaceVariant.withValues(
              alpha: 0.7,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrailingTextBadge(
    BuildContext context,
    ThemeData materialTheme,
  ) {
    return Transform.translate(
      offset: Offset(-2.0, 0.0),
      child: InkWell(
        onTap: onTrailingTextPressed,
        borderRadius: radius16,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: twelvePx,
            vertical: fourPx,
          ),
          decoration: BoxDecoration(
            color: trailingTextBackgroundColor ?? AppColor.primaryColorLight,
            borderRadius: radius16,
          ),
          child: Text(
            trailingText!,
            style: materialTheme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: context.labelExtraSmallFontSize,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrailingIconButton(
    BuildContext context,
    ThemeData materialTheme,
  ) {
    return Transform.translate(
      offset: const Offset(-4.0, 0.0),
      child: InkWell(
        onTap: onTrailingButtonPressed ?? () {},
        borderRadius: radius16,
        child: Padding(
          padding: padding8,
          child: SvgPicture.asset(
            SvgPath.icMenuThreedot,
            width: fifteenPx,
            height: fifteenPx,
            colorFilter: ColorFilter.mode(
              materialTheme.iconTheme.color ??
                  materialTheme.colorScheme.onSurfaceVariant,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
