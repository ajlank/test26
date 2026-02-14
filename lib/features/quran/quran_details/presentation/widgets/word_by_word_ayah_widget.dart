import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/helpers/tajweed_text_cache.dart';

/// Widget that displays word-by-word translation of an Ayah.
///
/// Shows each Arabic word with its English translation directly underneath,
/// laid out horizontally with automatic wrapping in RTL direction.
/// Optionally shows transliteration and supports word highlighting for audio sync.
class WordByWordAyahWidget extends StatelessWidget {
  /// List of words with their translations
  final List<WordByWordEntity> words;

  /// Font size for Arabic text (default: 24px)
  final double? arabicFontSize;

  /// Font family for Arabic text
  final String? arabicFontFamily;

  /// Optional color override for Arabic text
  final Color? arabicTextColor;

  /// Optional color override for translation text
  final Color? translationTextColor;

  /// Whether to show tajweed colors
  final bool showTajweed;

  /// Whether to show transliteration
  final bool showTransliteration;

  /// Index of the currently highlighted word (for audio playback sync)
  /// Set to -1 or null to disable highlighting
  final int? highlightedWordIndex;

  /// Color for highlighted word background
  final Color? highlightColor;

  /// Callback when a word is tapped
  final void Function(WordByWordEntity word)? onWordTap;

  const WordByWordAyahWidget({
    super.key,
    required this.words,
    this.arabicFontSize,
    this.arabicFontFamily,
    this.arabicTextColor,
    this.translationTextColor,
    this.showTajweed = false,
    this.showTransliteration = false,
    this.highlightedWordIndex,
    this.highlightColor,
    this.onWordTap,
  });

  @override
  Widget build(BuildContext context) {
    // Cache expensive context lookups once
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    // Calculate font sizes (smaller than Arabic)
    final double effectiveArabicSize = arabicFontSize ?? twentyFourPx;
    final double translationSize = effectiveArabicSize / 1.8;
    final double transliterationSize = effectiveArabicSize / 2.0;

    // Resolve colors with theme fallback
    final Color resolvedArabicColor =
        arabicTextColor ?? themeColor.textPrimaryColor;
    final Color resolvedTranslationColor =
        translationTextColor ?? themeColor.textSecondaryColor;
    final Color resolvedHighlightColor =
        highlightColor ?? themeColor.primaryColor.withValues(alpha: 0.2);

    // Check if any word has translation to adjust spacing
    final bool hasAnyTranslation = words.any(
      (word) => word.translation.isNotEmpty,
    );

    return Align(
      alignment: Alignment.centerRight,
      child: Wrap(
        textDirection: TextDirection.rtl,
        runSpacing: hasAnyTranslation ? tenPx : sixPx,
        spacing: hasAnyTranslation ? twentyPx : twelvePx,
        alignment: WrapAlignment.start,
        children: words.asMap().entries.map((entry) {
          final int index = entry.key;
          final WordByWordEntity word = entry.value;
          final bool isHighlighted = highlightedWordIndex == index;

          return _buildWordColumn(
            context: context,
            word: word,
            textTheme: textTheme,
            arabicSize: effectiveArabicSize,
            translationSize: translationSize,
            transliterationSize: transliterationSize,
            arabicColor: resolvedArabicColor,
            translationColor: resolvedTranslationColor,
            showTajweed: showTajweed,
            showTransliteration: showTransliteration,
            isHighlighted: isHighlighted,
            highlightColor: resolvedHighlightColor,
          );
        }).toList(),
      ),
    );
  }

  /// Builds a single word column with Arabic text on top and translation below
  Widget _buildWordColumn({
    required BuildContext context,
    required WordByWordEntity word,
    required TextTheme textTheme,
    required double arabicSize,
    required double translationSize,
    required double transliterationSize,
    required Color arabicColor,
    required Color translationColor,
    required bool showTajweed,
    required bool showTransliteration,
    required bool isHighlighted,
    required Color highlightColor,
  }) {
    final baseArabicStyle = textTheme.bodyLarge?.copyWith(
      fontFamily: arabicFontFamily,
      fontSize: arabicSize,
      color: arabicColor,
      fontWeight: FontWeight.w400,
    );

    final columnContent = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Arabic word (top) with optional tajweed colors
        if (word.annotationJson != null && word.annotationJson!.isNotEmpty)
          RichText(
            textDirection: TextDirection.rtl,
            text: TextSpan(
              style: baseArabicStyle,
              children: [
                TajweedTextCache.getProcessedText(
                  annotationJson: word.annotationJson!,
                  showTajweed: showTajweed,
                ),
              ],
            ),
          )
        else
          Text(
            word.arabicText,
            textDirection: TextDirection.rtl,
            style: baseArabicStyle,
          ),
        // Show transliteration if enabled and available
        if (showTransliteration &&
            word.transliteration != null &&
            word.transliteration!.isNotEmpty) ...[
          gapH4,
          Text(
            word.transliteration!,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              fontSize: transliterationSize,
              color: translationColor.withValues(alpha: 0.7),
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
        // Show translation only if available
        if (word.translation.isNotEmpty) ...[
          gapH4,
          // English translation (bottom)
          Text(
            word.translation,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: translationSize,
              color: translationColor,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ],
    );

    // Wrap with highlight container if this word is highlighted
    Widget result;
    if (isHighlighted) {
      result = Container(
        padding: EdgeInsets.symmetric(horizontal: fourPx, vertical: twoPx),
        decoration: BoxDecoration(
          color: highlightColor,
          borderRadius: BorderRadius.circular(fourPx),
        ),
        child: columnContent,
      );
    } else {
      result = columnContent;
    }

    // Wrap with GestureDetector if onWordTap is provided
    if (onWordTap != null) {
      return GestureDetector(
        onTap: () => onWordTap!(word),
        behavior: HitTestBehavior.opaque,
        child: result,
      );
    }

    return result;
  }
}
