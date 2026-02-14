import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Generic reusable section header component
/// Used to display section information with label and value
/// Can be used across features: Dua, Ruqyah, Quran, etc.
///
/// Example usage:
/// ```dart
/// ContentSectionHeader(
///   label: 'Section',
///   value: 'Morning Duas',
/// )
/// ```
class ContentSectionHeader extends StatelessWidget {
  const ContentSectionHeader({
    super.key,
    required this.label,
    required this.value,
    this.subLabel,
    this.labelColor,
    this.height,
    this.horizontalPadding = twelvePx,
    this.borderRadius = twelvePx,
    this.margin,
    this.fontSizeOverride,
    this.internalPadding = padding16,
    this.enforceMinHeight = true,
    this.footNote,
  });

  /// Label text (e.g., "Section", "Chapter", "Category")
  final String label;

  /// Value text (e.g., "Morning Duas", "Al-Fatiha")
  final String value;

  /// Optional sub-label to replace default label
  final String? subLabel;

  /// Optional color for the label text (defaults to primary color if not provided)
  final Color? labelColor;

  /// Optional custom height (default: auto based on content)
  final double? height;

  /// Horizontal padding around the card
  final double horizontalPadding;

  /// Border radius of the card
  final double borderRadius;

  /// Optional margin around the header
  final EdgeInsets? margin;

  /// Optional font size override
  final double? fontSizeOverride;

  /// Internal padding of the card (default: 16px all sides)
  final EdgeInsets internalPadding;

  /// Whether to enforce minimum height constraint for 2 lines (default: true)
  final bool enforceMinHeight;

  /// Optional footnote text to display below the header
  final String? footNote;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = context.colors;

    // Use sublabel if provided, otherwise use label
    final displayLabel = (subLabel ?? label).replaceAll(':', '').trim();

    // Determine font size
    final baseFontSize = fontSizeOverride ?? fourteenPx;

    // Base text style
    final baseStyle =
        (textTheme.bodySmall ?? textTheme.bodyMedium ?? const TextStyle())
            .copyWith(fontWeight: FontWeight.bold, fontSize: baseFontSize);

    // Resolve label color (use provided color or default to primary color)
    final resolvedLabelColor = labelColor ?? colors.primaryColor;

    // Create text span with label and value
    final textSpan = TextSpan(
      children: [
        TextSpan(
          text: '$displayLabel : ',
          style: baseStyle.copyWith(color: resolvedLabelColor),
        ),
        TextSpan(
          text: value,
          style: baseStyle.copyWith(color: colors.titleColor),
        ),
      ],
    );

    // Calculate min height for 2 lines (only if enforced)
    final double? minHeight;
    if (height != null) {
      minHeight = height;
    } else if (enforceMinHeight) {
      final lineHeight = (baseStyle.height ?? 1.2) * baseFontSize;
      final twoLineHeight = lineHeight * 2;
      minHeight = twoLineHeight;
    } else {
      minHeight = null;
    }

    // Build text widget with optional height constraint
    final Widget textWidget = RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: textSpan,
    );

    // Check if footnote should be displayed
    final bool hasFootNote = footNote != null && footNote!.isNotEmpty;

    // Build header content with optional footnote
    final Widget headerContent = minHeight != null
        ? ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: Align(alignment: Alignment.centerLeft, child: textWidget),
          )
        : Align(alignment: Alignment.centerLeft, child: textWidget);

    // If footnote exists, wrap in Column with divider and footnote text
    final Widget contentWidget = hasFootNote
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              headerContent,
              SizedBox(height: twelvePx),
              const Divider(height: 1),
              SizedBox(height: twelvePx),
              Text(
                footNote!,
                style: baseStyle.copyWith(
                  fontWeight: FontWeight.normal,
                  fontSize: baseFontSize * 1.05,
                  color: colors.titleColor.withValues(alpha: 0.7),
                  height: 1.5,
                ),
              ),
            ],
          )
        : headerContent;

    // Build the card
    final sectionCard = Container(
      key: const Key('content_section_header_container'),
      margin: margin ?? const EdgeInsets.only(bottom: fifteenPx),
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      padding: internalPadding,
      child: contentWidget,
    );

    return _wrapWithResponsiveWidth(
      context: context,
      child: sectionCard,
      horizontalPadding: horizontalPadding,
    );
  }

  /// Wraps the header with horizontal padding
  /// Matches content card padding for consistent width
  Widget _wrapWithResponsiveWidth({
    required BuildContext context,
    required Widget child,
    required double horizontalPadding,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: child,
    );
  }
}
