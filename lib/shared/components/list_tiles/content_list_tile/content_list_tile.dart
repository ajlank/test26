import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_screen.dart' show DeviceExt;
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

/// A generic, reusable list tile widget that prevents text overlap.
///
/// Layout structure:
/// ```
/// ┌─ Row ──────────────────────────────────────────────────────────┐
/// │ [Leading] [gap] [Fixed % width title] [gap] [Flexible trailing] │
/// │  Icon           Title + Subtitle            Right-aligned      │
/// └────────────────────────────────────────────────────────────────┘
/// ```
///
/// This widget prevents text overlap by:
/// - Using fixed percentage width for title section (default 35%)
/// - Using Flexible widget for trailing section
/// - Applying proper TextOverflow handling
///
/// Use cases:
/// - Dua/Hadith category lists (trailing: count + label)
/// - Quran Surah lists (trailing: Arabic name)
/// - Quran Page/Hizb lists (trailing: Arabic text)
class ContentListTile extends StatelessWidget {
  // ==================== Leading Section ====================

  /// Custom widget for the leading section (e.g., icon, number badge).
  final Widget? leading;

  /// Size of the leading container. Default is 50px.
  final double leadingSize;

  /// Gap between leading and title. Default is 18px.
  final double leadingGap;

  // ==================== Title Section ====================

  /// Main title text.
  final String title;

  /// Style for the title text.
  final TextStyle? titleStyle;

  /// Subtitle text (mutually exclusive with [subtitleWidget]).
  final String? subtitle;

  /// Style for the subtitle text.
  final TextStyle? subtitleStyle;

  /// Custom widget for subtitle (e.g., Row with text + icons).
  /// Takes precedence over [subtitle] if both are provided.
  final Widget? subtitleWidget;

  /// Width of the title section as percentage of screen width.
  /// Default is 35. Set to null for auto-sizing (not recommended).
  final double? titleSectionWidthPercent;

  /// Maximum lines for the title. Default is 1.
  final int titleMaxLines;

  /// Whether to automatically scale the title font size to fit constraints.
  /// If true, title will be forced to 1 line and scaled down.
  final bool autoScaleTitle;

  // ==================== Trailing Section ====================

  /// Primary trailing text (e.g., count, Arabic name).
  final String? trailing;

  /// Style for the trailing text.
  final TextStyle? trailingStyle;

  /// Secondary label below trailing text (e.g., "Duas", "Ayahs").
  final String? trailingLabel;

  /// Style for the trailing label text.
  final TextStyle? trailingLabelStyle;

  /// Custom widget for trailing section.
  /// Takes precedence over [trailing] if provided.
  final Widget? trailingWidget;

  /// Whether trailing text is RTL (e.g., Arabic). Default is false.
  final bool isTrailingRtl;

  /// Whether to use Flexible for the trailing section. Default is true.
  /// Set to false if trailing is a fixed-width widget (e.g. icon).
  final bool isTrailingFlexible;

  /// Padding around the trailing section.
  final EdgeInsetsGeometry trailingPadding;

  /// Gap before the trailing section. Default is 15px.
  final double trailingGap;

  // ==================== Card Styling ====================

  /// Background color of the tile.
  final Color? backgroundColor;

  /// Height of the tile. Default is 85px. If null, height adjusts to content.
  final double? height;

  /// Padding inside the tile.
  final EdgeInsetsGeometry padding;

  /// Margin around the tile.
  final EdgeInsetsGeometry margin;

  /// Border radius of the tile.
  final double borderRadius;

  /// Border color of the tile.
  final Color? borderColor;

  // ==================== Interaction ====================

  /// Callback when the tile is tapped.
  final VoidCallback? onTap;

  /// Callback when the tile is long pressed.
  final VoidCallback? onLongPress;

  /// Whether to show ripple effect on tap. Default is false.
  final bool enableRipple;

  const ContentListTile({
    super.key,
    // Leading
    this.leading,
    this.leadingSize = fiftyPx,
    this.leadingGap = eighteenPx,
    // Title
    required this.title,
    this.titleStyle,
    this.subtitle,
    this.subtitleStyle,
    this.subtitleWidget,
    this.titleSectionWidthPercent = 50,
    this.titleMaxLines = 1,
    this.autoScaleTitle = false,
    // Trailing
    this.trailing,
    this.trailingStyle,
    this.trailingLabel,
    this.trailingLabelStyle,
    this.trailingWidget,
    this.isTrailingRtl = false,
    this.isTrailingFlexible = true,
    this.trailingPadding = padding0,
    this.trailingGap = fifteenPx,
    // Styling
    this.backgroundColor,
    this.height = eightyFivePx,
    this.padding = padding16,
    this.margin = EdgeInsets.zero,
    this.borderRadius = tenPx,
    this.borderColor,
    // Interaction
    this.onTap,
    this.onLongPress,
    this.enableRipple = false,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    final Widget content = Container(
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            SizedBox(width: leadingSize, height: leadingSize, child: leading),
            SizedBox(width: leadingGap),
          ],
          _buildTitleSection(context, themeColor),
          if (_hasTrailing) ...[
            SizedBox(width: trailingGap),
            _buildTrailingSection(context, themeColor),
          ],
        ],
      ),
    );

    return OnTapWidget(
      onTap: onTap,
      onLongPress: onLongPress,
      borderRadius: borderRadius,
      enableRipple: enableRipple,
      child: content,
    );
  }

  bool get _hasTrailing => trailing != null || trailingWidget != null;

  /// Builds the title section with fixed percentage width.
  Widget _buildTitleSection(BuildContext context, AppThemeColor themeColor) {
    final TextTheme textTheme = context.textTheme;

    final TextStyle effectiveTitleStyle =
        titleStyle ??
        textTheme.bodyMedium?.copyWith(
          fontSize: context.bodyLargeFontSize,
          fontWeight: FontWeight.w600,
          color: themeColor.titleColor,
        ) ??
        const TextStyle();

    final TextStyle effectiveSubtitleStyle =
        subtitleStyle ??
        textTheme.bodyMedium?.copyWith(
          fontSize: context.bodyMediumFontSize,
          fontWeight: FontWeight.w400,
          color: themeColor.textSecondaryColor,
        ) ??
        const TextStyle();

    final Widget titleColumn = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (autoScaleTitle)
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(title, maxLines: 1, style: effectiveTitleStyle),
          )
        else
          Text(
            title,
            overflow: TextOverflow.ellipsis,
            maxLines: titleMaxLines,
            style: effectiveTitleStyle,
          ),
        if (subtitleWidget != null || subtitle != null) ...[
          gapH7,
          if (subtitleWidget != null)
            subtitleWidget!
          else
            Text(
              subtitle!,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: effectiveSubtitleStyle,
            ),
        ],
      ],
    );

    // If no trailing, use Expanded for title section
    if (!_hasTrailing) {
      return Expanded(child: titleColumn);
    }

    // With trailing, use fixed width or Expanded based on config
    if (titleSectionWidthPercent != null) {
      return SizedBox(
        width: titleSectionWidthPercent!.percentWidth,
        child: titleColumn,
      );
    }

    return Expanded(child: titleColumn);
  }

  /// Builds the trailing section.
  Widget _buildTrailingSection(BuildContext context, AppThemeColor themeColor) {
    Widget trailingContent;

    // Custom trailing widget takes precedence
    if (trailingWidget != null) {
      trailingContent = Align(
        alignment: Alignment.centerRight,
        child: trailingWidget,
      );
    } else {
      final TextTheme textTheme = context.textTheme;

      // Default trailing with text + optional label
      final TextStyle effectiveTrailingStyle =
          trailingStyle ??
          textTheme.bodyLarge?.copyWith(
            fontSize: context.headlineMediumFontSize,
            fontWeight: FontWeight.w600,
            color: themeColor.titleColor,
          ) ??
          const TextStyle();

      final TextStyle effectiveLabelStyle =
          trailingLabelStyle ??
          textTheme.bodySmall?.copyWith(
            fontSize: context.bodySmallFontSize,
            color: themeColor.textSecondaryColor,
          ) ??
          const TextStyle();

      // Format trailing text with RTL marker if needed
      final String displayText = isTrailingRtl && trailing != null
          ? '\u200F$trailing'
          : trailing ?? '';

      trailingContent = Align(
        alignment: Alignment.centerRight,
        child: trailingPadding != padding0
            ? Padding(
                padding: trailingPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      displayText,
                      overflow: TextOverflow.clip,
                      maxLines: 1,
                      textDirection: isTrailingRtl ? TextDirection.rtl : null,
                      style: effectiveTrailingStyle,
                    ),
                    gapH2,
                    if (trailingLabel != null)
                      Text(trailingLabel!, style: effectiveLabelStyle),
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    displayText,
                    overflow: TextOverflow.clip,
                    maxLines: 1,
                    textDirection: isTrailingRtl ? TextDirection.rtl : null,
                    style: effectiveTrailingStyle,
                  ),
                  if (trailingLabel != null)
                    Text(trailingLabel!, style: effectiveLabelStyle),
                ],
              ),
      );
    }

    if (isTrailingFlexible) {
      return Flexible(child: trailingContent);
    }

    return trailingContent;
  }
}
