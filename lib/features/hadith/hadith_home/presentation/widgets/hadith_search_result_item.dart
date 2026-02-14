import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_search_result_entity.dart';
import 'package:one_ummah/features/hadith/shared/helpers/text_highlighter.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';

/// Card widget for displaying a single hadith search result.
///
/// Shows:
/// - Book name badge (colored hexagon with first letter)
/// - Hadith number
/// - Narrator (truncated if too long)
/// - Content preview with highlighted matched text
/// - Grade badge (if available)
///
/// Tapping the card triggers navigation to the hadith details page.
class HadithSearchResultItem extends StatelessWidget {
  const HadithSearchResultItem({
    super.key,
    required this.result,
    required this.searchQuery,
    this.onTap,
    this.languageCode = 'en',
  });

  /// The search result entity containing hadith and book info
  final HadithSearchResultEntity result;

  /// The search query used to highlight matched text
  final String searchQuery;

  /// Callback when the card is tapped
  final VoidCallback? onTap;

  /// Language code for displaying book title (default: 'en')
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: tenPx),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(color: themeColor.primaryColor10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with book badge, hadith number, and grade
            _buildHeader(context, theme, themeColor),

            // Divider
            Divider(height: onePx, color: themeColor.primaryColor10),

            // Content preview with highlighted text
            _buildContentPreview(context, theme, themeColor),
          ],
        ),
      ),
    );
  }

  /// Build the header section with book badge, hadith number, and grade
  Widget _buildHeader(
    BuildContext context,
    ThemeData theme,
    AppThemeColor themeColor,
  ) {
    final hadith = result.hadith;
    final book = result.book;

    // Get the book color from colorCode
    final Color bookColor = book.colorCode.toColorOrDefault(
      themeColor.primaryColor,
    );

    // Get the icon text for the hexagon (prefer abvr_code, fallback to first letter)
    final String rawIconText = book.abvrCode.trim().isNotEmpty
        ? book.abvrCode.trim()
        : book.titleEn.trim();
    final String iconText = rawIconText.isEmpty
        ? 'H'
        : (rawIconText.length <= 3
              ? rawIconText.toUpperCase()
              : rawIconText[0].toUpperCase());

    return Padding(
      padding: padding12,
      child: Row(
        children: [
          // Colored hexagon with first letter
          _HexagonBadge(letter: iconText, color: bookColor, size: fortyPx),

          gapW12,

          // Book name and hadith number
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Book name
                Text(
                  book.getTitle(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: themeColor.titleColor,
                  ),
                ),

                gapH4,

                // Hadith number
                Text(
                  'Hadith ${hadith.hadithId.toLocalizedString(context)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: themeColor.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),

          // Grade badge (if available)
          if (hadith.grade != null) _buildGradeBadge(context, themeColor),
        ],
      ),
    );
  }

  /// Build the grade badge
  Widget _buildGradeBadge(BuildContext context, AppThemeColor themeColor) {
    final grade = result.hadith.grade;
    if (grade == null) return const SizedBox.shrink();

    final String gradeName = grade.nameEn;
    final Color gradeColor = _getGradeColor(gradeName, themeColor);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: fourPx),
      decoration: BoxDecoration(color: gradeColor, borderRadius: radius4),
      child: Text(
        gradeName,
        style: TextStyle(
          color: Colors.white,
          fontSize: context.labelExtraSmallFontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// Get the color for a grade badge based on grade name
  Color _getGradeColor(String gradeName, AppThemeColor themeColor) {
    final String gradeLower = gradeName.toLowerCase();
    if (gradeLower.contains('sahih')) {
      return themeColor.primaryColor;
    } else if (gradeLower.contains('hasan')) {
      return themeColor.hadithHasanColorDark;
    } else if (gradeLower.contains('daif') || gradeLower.contains('weak')) {
      return themeColor.hadithDaifColorDark;
    }
    return themeColor.primaryColor;
  }

  /// Build the content preview section with narrator and highlighted text
  Widget _buildContentPreview(
    BuildContext context,
    ThemeData theme,
    AppThemeColor themeColor,
  ) {
    final hadith = result.hadith;

    return Padding(
      padding: padding12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Narrator (if available)
          if (hadith.narrator != null && hadith.narrator!.isNotEmpty) ...[
            Text(
              hadith.narrator!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: themeColor.textSecondaryColor,
                fontStyle: FontStyle.italic,
              ),
            ),
            gapH8,
          ],

          // Content preview with highlighted matched text
          TextHighlighter(
            text: _getContentPreview(),
            query: searchQuery,
            matchedRanges: result.matchedRanges,
            baseStyle: theme.textTheme.bodyMedium?.copyWith(
              color: themeColor.textPrimaryColor,
              height: 1.4,
            ),
            highlightColor: themeColor.primaryColor.withValues(alpha: 0.3),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Get the content preview text (translation or Arabic)
  String _getContentPreview() {
    final hadith = result.hadith;

    // Prefer translation content, fall back to Arabic if not available
    if (hadith.content != null && hadith.content!.isNotEmpty) {
      return hadith.content!;
    }

    if (hadith.arabicText != null && hadith.arabicText!.isNotEmpty) {
      return hadith.arabicText!;
    }

    return '';
  }
}

/// A hexagon-shaped badge with a letter inside.
/// Used to display the first letter of the hadith book name.
class _HexagonBadge extends StatelessWidget {
  const _HexagonBadge({
    required this.letter,
    required this.color,
    this.size = 40.0,
  });

  final String letter;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _HexagonPainter(color: color),
      child: SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                letter,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size * 0.4,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom painter to draw a hexagon shape
class _HexagonPainter extends CustomPainter {
  const _HexagonPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final double width = size.width;
    final double height = size.height;
    final double centerX = width / 2;
    final double centerY = height / 2;
    final double radius = width / 2;

    final Path path = Path();

    // Draw hexagon with flat top
    for (int i = 0; i < 6; i++) {
      final double angle = (i * 60 - 30) * math.pi / 180;
      final double x = centerX + radius * math.cos(angle);
      final double y = centerY + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _HexagonPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
