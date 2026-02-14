import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/helpers/tajweed_text_cache.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Bottom sheet that displays detailed information about a Quran word.
///
/// Shows the Arabic word with optional tajweed colors, transliteration,
/// and translation in a user-friendly layout.
class WordInfoBottomSheet extends StatelessWidget {
  /// The word entity containing all word information
  final WordByWordEntity word;

  /// Font family to use for Arabic text
  final String? arabicFontFamily;

  /// Whether to show tajweed colors
  final bool showTajweed;

  const WordInfoBottomSheet({
    super.key,
    required this.word,
    this.arabicFontFamily,
    this.showTajweed = false,
  });

  /// Shows the word info bottom sheet.
  static Future<void> show({
    required BuildContext context,
    required WordByWordEntity word,
    String? arabicFontFamily,
    bool showTajweed = false,
  }) async {
    await FlexiBottomSheet.show(
      context: context,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: WordInfoBottomSheet(
        word: word,
        arabicFontFamily: arabicFontFamily,
        showTajweed: showTajweed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final colors = context.colors;

    return SingleChildScrollView(
      child: Padding(
        padding: paddingH20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            gapH16,
            // Arabic word (large, centered)
            _buildArabicWord(context, textTheme, colors),
            gapH20,
            // Divider
            Divider(color: colors.borderColor, height: 1),
            gapH16,
            // Transliteration (if available)
            if (word.transliteration != null &&
                word.transliteration!.isNotEmpty) ...[
              _buildInfoRow(
                context,
                label: context.l10n.transliteration,
                value: word.transliteration!,
                textTheme: textTheme,
                colors: colors,
                isItalic: true,
              ),
              gapH12,
            ],
            // Translation
            if (word.translation.isNotEmpty) ...[
              _buildInfoRow(
                context,
                label: context.l10n.translation,
                value: word.translation,
                textTheme: textTheme,
                colors: colors,
              ),
            ],
            gapH24,
          ],
        ),
      ),
    );
  }

  Widget _buildArabicWord(
    BuildContext context,
    TextTheme textTheme,
    dynamic colors,
  ) {
    final arabicStyle = textTheme.headlineLarge?.copyWith(
      fontFamily: arabicFontFamily,
      fontSize: context.headlineLargeFontSize + 10,
      color: colors.textPrimaryColor,
      fontWeight: FontWeight.w500,
    );

    // If we have tajweed annotation, use it
    if (word.annotationJson != null && word.annotationJson!.isNotEmpty) {
      return RichText(
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        text: TextSpan(
          style: arabicStyle,
          children: [
            TajweedTextCache.getProcessedText(
              annotationJson: word.annotationJson!,
              showTajweed: showTajweed,
            ),
          ],
        ),
      );
    }

    return Text(
      word.arabicText,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
      style: arabicStyle,
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String label,
    required String value,
    required TextTheme textTheme,
    required dynamic colors,
    bool isItalic = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            fontSize: context.labelSmallFontSize,
            color: colors.textSecondaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        gapH4,
        // Value
        Text(
          value,
          style: textTheme.bodyLarge?.copyWith(
            fontSize: context.bodyLargeFontSize,
            color: colors.textPrimaryColor,
            fontWeight: FontWeight.w400,
            fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
          ),
        ),
      ],
    );
  }
}
