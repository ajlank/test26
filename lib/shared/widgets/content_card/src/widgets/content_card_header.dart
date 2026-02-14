import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/avatar_type.dart';
import '../models/content_card_widget_config.dart';
import '../models/content_card_theme.dart';
import 'flexible_avatar.dart';

class ContentCardHeader extends StatelessWidget {
  final ContentCardWidgetConfig config;

  final ContentCardTheme theme;

  const ContentCardHeader({
    super.key,
    required this.config,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final materialTheme = Theme.of(context);

    if (config.customHeader != null) {
      return config.customHeader!;
    }

    return SelectionContainer.disabled(
      child: Padding(
        padding: theme.headerPadding,
        child: Row(
          children: [
            // Avatar section - supports backward compatibility
            _buildAvatar(context, materialTheme),

            // Title and subtitle section
            if (config.headerTitle != null)
              Expanded(child: _buildTitleSection(context, materialTheme)),

            // Trailing section - supports text badge and/or icon button
            if (config.headerTrailingText != null || config.showHeaderTrailing)
              gapW12,

            if (config.headerTrailingText != null)
              _buildTrailingTextBadge(context, materialTheme),

            if (config.headerTrailingText != null && config.showHeaderTrailing)
              gapW4,

            if (config.showHeaderTrailing)
              _buildTrailingIconButton(context, materialTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, ThemeData materialTheme) {
    // Use new FlexibleAvatar if avatarData is provided
    if (config.avatarData != null) {
      return Padding(
        padding: const EdgeInsets.only(right: fifteenPx),
        child: FlexibleAvatar(
          avatarType: config.avatarType,
          avatarData: config.avatarData,
          radius: theme.avatarRadius,
          backgroundColor:
              theme.avatarBackgroundColor ?? materialTheme.primaryColor,
          foregroundColor:
              theme.avatarTextColor ?? materialTheme.colorScheme.onPrimary,
          textStyle: theme.avatarTextStyle,
        ),
      );
    }

    // Backward compatibility: use deprecated avatarValue
    // ignore: deprecated_member_use_from_same_package
    if (config.avatarValue != null) {
      return Padding(
        padding: const EdgeInsets.only(right: fifteenPx),
        child: FlexibleAvatar(
          avatarType: AvatarType.numbered,
          // ignore: deprecated_member_use_from_same_package
          avatarData: config.avatarValue,
          radius: theme.avatarRadius,
          backgroundColor:
              theme.avatarBackgroundColor ?? materialTheme.primaryColor,
          foregroundColor:
              theme.avatarTextColor ?? materialTheme.colorScheme.onPrimary,
          textStyle: theme.avatarTextStyle,
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildTitleSection(BuildContext context, ThemeData materialTheme) {
    // If no subtitle, just show title
    if (config.headerSubtitle == null) {
      return Text(
        config.headerTitle!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.headerTitleStyle.copyWith(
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
          config.headerTitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.headerTitleStyle.copyWith(
            color: materialTheme.colorScheme.onSurface,
          ),
        ),
        gapH2,
        Text(
          config.headerSubtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style:
              theme.headerSubtitleStyle ??
              materialTheme.textTheme.bodySmall?.copyWith(
                fontSize: twelvePx,
                color: materialTheme.colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }

  Widget _buildTrailingTextBadge(
    BuildContext context,
    ThemeData materialTheme,
  ) {
    return InkWell(
      onTap: config.onHeaderTrailingTextPressed,
      borderRadius: radius20,
      child: Container(
        padding: theme.headerTrailingTextPadding,
        decoration: BoxDecoration(
          color:
              config.headerTrailingTextBackgroundColor ??
              theme.headerTrailingTextBackgroundColor ??
              AppColor.primaryColorLight100,
          borderRadius: radius20,
        ),
        child: Text(
          config.headerTrailingText!,
          style:
              theme.headerTrailingTextStyle ??
              materialTheme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: twelvePx,
                color:
                    theme.headerTrailingTextColor ??
                    materialTheme.colorScheme.onPrimary,
              ),
        ),
      ),
    );
  }

  Widget _buildTrailingIconButton(
    BuildContext context,
    ThemeData materialTheme,
  ) {
    final iconColor =
        theme.headerTrailingIconColor ??
        materialTheme.iconTheme.color ??
        materialTheme.colorScheme.onSurfaceVariant;

    if (config.useSvgMenuIcon && config.menuIconSvg != null) {
      // Use SVG icon with InkWell
      return InkWell(
        onTap: config.onHeaderTrailingPressed,
        borderRadius: BorderRadius.circular(eightPx),
        child: Padding(
          padding: const EdgeInsets.all(eightPx),
          child: SvgPicture.asset(
            config.menuIconSvg!,
            width: theme.headerTrailingIconSize,
            height: theme.headerTrailingIconSize,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      );
    }

    // Use Material icon with IconButton
    return Transform.translate(
      offset: const Offset(eightPx, 0),
      child: IconButton(
        icon: Icon(
          Icons.more_vert,
          size: theme.headerTrailingIconSize,
          color: iconColor,
        ),
        onPressed: config.onHeaderTrailingPressed ?? () {},
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 24.0, minHeight: 24.0),
        splashRadius: 18.0,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
