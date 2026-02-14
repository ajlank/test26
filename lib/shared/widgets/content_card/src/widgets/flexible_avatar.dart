import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/avatar_type.dart';

/// A flexible avatar widget that can display different types of avatars:
/// numbered, letter, SVG icon, or Material icon.
///
/// This widget provides a unified interface for rendering various avatar styles
/// in the content card header, making it highly reusable across different features.
class FlexibleAvatar extends StatelessWidget {
  /// The type of avatar to display
  final AvatarType avatarType;

  /// The data for the avatar - interpretation depends on [avatarType]:
  /// - [AvatarType.numbered]: String value to display (e.g., "1", "2")
  /// - [AvatarType.letter]: String to extract first letter from
  /// - [AvatarType.svgIcon]: String path to SVG asset
  /// - [AvatarType.materialIcon]: IconData for Material icon
  final dynamic avatarData;

  /// The radius of the circular avatar
  final double radius;

  /// Background color of the avatar circle
  final Color? backgroundColor;

  /// Color for the text or icon inside the avatar
  final Color? foregroundColor;

  /// Text style for numbered/letter avatars
  final TextStyle? textStyle;

  /// Size of the icon (for icon-based avatars)
  /// If null, defaults to radius * 1.2
  final double? iconSize;

  const FlexibleAvatar({
    super.key,
    required this.avatarType,
    required this.avatarData,
    this.radius = twentyPx,
    this.backgroundColor,
    this.foregroundColor,
    this.textStyle,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    if (avatarType == AvatarType.none) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final defaultBackgroundColor = backgroundColor ?? theme.primaryColor;
    final defaultForegroundColor =
        foregroundColor ?? theme.colorScheme.onPrimary;

    return CircleAvatar(
      radius: radius,
      backgroundColor: defaultBackgroundColor,
      child: _buildAvatarContent(context, defaultForegroundColor),
    );
  }

  Widget _buildAvatarContent(BuildContext context, Color foregroundColor) {
    switch (avatarType) {
      case AvatarType.numbered:
        return _buildTextAvatar(
          context,
          avatarData.toString(),
          foregroundColor,
        );

      case AvatarType.letter:
        final String text = avatarData.toString();
        final String letter = text.isNotEmpty ? text[0].toUpperCase() : '';
        return _buildTextAvatar(context, letter, foregroundColor);

      case AvatarType.svgIcon:
        return _buildSvgIcon(avatarData as String, foregroundColor);

      case AvatarType.materialIcon:
        return _buildMaterialIcon(avatarData as IconData, foregroundColor);

      case AvatarType.none:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTextAvatar(BuildContext context, String text, Color textColor) {
    final theme = Theme.of(context);
    final defaultTextStyle = theme.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: fifteenPx,
      color: textColor,
    );

    return Text(text, style: textStyle ?? defaultTextStyle);
  }

  Widget _buildSvgIcon(String svgPath, Color iconColor) {
    final double size = iconSize ?? radius * 1.2;

    return SvgPicture.asset(
      svgPath,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
    );
  }

  Widget _buildMaterialIcon(IconData iconData, Color iconColor) {
    final double size = iconSize ?? radius * 1.2;

    return Icon(iconData, size: size, color: iconColor);
  }
}
