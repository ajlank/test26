import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_enums.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_result_entity.dart';
import 'package:one_ummah/features/quran/search/presentation/widgets/highlighted_text_widget.dart';

/// A widget that displays a single search result item.
///
/// Shows the surah name (Arabic + English) with ayah number,
/// Arabic ayah text, highlighted matched text, and a badge
/// indicating where the match was found.
class SearchResultItem extends StatelessWidget {
  /// The search result entity to display
  final SearchResultEntity result;

  /// Pre-computed highlighted text span for the matched text
  final TextSpan highlightedText;

  /// Callback when the item is tapped
  final VoidCallback onTap;

  const SearchResultItem({
    super.key,
    required this.result,
    required this.highlightedText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return Card(
      margin: EdgeInsets.zero,
      color: themeColor.cardBgColor,
      shape: RoundedRectangleBorder(
        borderRadius: radius12,
        side: BorderSide(
          color: themeColor.borderColor.withValues(alpha: 0.5),
          width: onePx,
        ),
      ),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius12,
        child: Padding(
          padding: padding14,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Surah name + Ayah number
              _buildHeader(context, textTheme, themeColor),
              gapH10,

              // Arabic text (right-aligned)
              _buildArabicText(textTheme, themeColor),
              gapH12,

              // Divider
              Divider(
                height: onePx,
                color: themeColor.borderColor.withValues(alpha: 0.3),
              ),
              gapH12,

              // Highlighted matched text
              _buildMatchedText(),
              gapH8,

              // Match source badge
              _buildMatchSourceBadge(context, themeColor, textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    TextTheme textTheme,
    dynamic themeColor,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Surah Arabic name
        Text(
          result.surahNameArabic,
          style: textTheme.titleMedium?.copyWith(
            fontFamily: FontFamily.surahName,
            fontSize: twentyFourPx,
            color: themeColor.textPrimaryColor,
          ),
        ),
        gapW8,
        // Surah English name + Ayah number
        Expanded(
          child: Text(
            '${result.surahName} : ${result.ayahId.toLocalizedString(context)}',
            style: textTheme.titleSmall?.copyWith(
              fontSize: fourteenPx,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
        ),
        // Arrow icon
        Icon(
          Icons.chevron_right,
          size: twentyFourPx,
          color: themeColor.textSecondaryColor,
        ),
      ],
    );
  }

  Widget _buildArabicText(TextTheme textTheme, dynamic themeColor) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        result.arabicText,
        textAlign: TextAlign.right,
        textDirection: TextDirection.rtl,
        style: textTheme.headlineSmall?.copyWith(
          fontFamily: FontFamily.uthmani,
          fontSize: twentyTwoPx,
          height: 1.8,
          color: themeColor.textPrimaryColor,
        ),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildMatchedText() {
    return HighlightedTextWidget(
      textSpan: highlightedText,
      textAlign: TextAlign.start,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildMatchSourceBadge(
    BuildContext context,
    dynamic themeColor,
    TextTheme textTheme,
  ) {
    final badgeData = _getBadgeData(context);

    return Container(
      padding: paddingH8V4,
      decoration: BoxDecoration(
        color: badgeData.backgroundColor,
        borderRadius: radius6,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(badgeData.icon, size: fourteenPx, color: badgeData.iconColor),
          gapW4,
          Text(
            badgeData.label,
            style: textTheme.labelSmall?.copyWith(
              fontSize: elevenPx,
              fontWeight: FontWeight.w500,
              color: badgeData.textColor,
            ),
          ),
        ],
      ),
    );
  }

  _BadgeData _getBadgeData(BuildContext context) {
    final themeColor = context.colors;
    final l10n = context.l10n;

    switch (result.matchSource) {
      case SearchCategory.translation:
        return _BadgeData(
          label: l10n.translation,
          icon: Icons.translate,
          backgroundColor: themeColor.primaryColor10,
          iconColor: themeColor.primaryColor,
          textColor: themeColor.primaryColor,
        );
      case SearchCategory.arabic:
        return _BadgeData(
          label: 'Arabic',
          icon: Icons.menu_book,
          backgroundColor: themeColor.hadithSahihColor.withValues(alpha: 0.15),
          iconColor: themeColor.hadithSahihColorDark,
          textColor: themeColor.hadithSahihColorDark,
        );
      case SearchCategory.tafsir:
        return _BadgeData(
          label: l10n.tafsir,
          icon: Icons.auto_stories,
          backgroundColor: themeColor.hadithHasanColor.withValues(alpha: 0.15),
          iconColor: themeColor.hadithHasanColorDark,
          textColor: themeColor.hadithHasanColorDark,
        );
    }
  }
}

class _BadgeData {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final Color textColor;

  const _BadgeData({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.textColor,
  });
}
