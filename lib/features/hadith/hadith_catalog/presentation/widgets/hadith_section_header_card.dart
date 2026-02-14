import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

/// Section header card widget matching al-hadith-flutter design
/// Used in both List View and Slide View for consistent UI
class HadithSectionHeaderCard extends StatelessWidget {
  const HadithSectionHeaderCard({
    super.key,
    required this.section,
    required this.translationFontSize,
  });

  final HadithSectionEntity section;
  final double translationFontSize;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool hasPrefaceText =
        section.preface != null && section.preface!.isNotEmpty;
    final String numberText = section.number?.trim() ?? '';
    final String titleText = section.title.trim();
    final settingsPresenter = locate<SettingsPresenter>();
    final bool isBengali =
        settingsPresenter.currentUiState.selectedHadithLanguage == 'Bengali';
    final String chapterLabel = 'Chapter';
    final bool numberHasChapterLabel = numberText.toLowerCase().contains(
      chapterLabel.toLowerCase(),
    );
    final String displayNumber = numberText.isNotEmpty
        ? (!isBengali && !numberHasChapterLabel
              ? '$numberText $chapterLabel'
              : numberText)
        : '';
    final String normalizedTitle = titleText.replaceAll(RegExp(r'\s+'), ' ');
    final String normalizedNumber = numberText.replaceAll(RegExp(r'\s+'), ' ');
    final bool isDuplicateTitle =
        normalizedTitle.isNotEmpty && normalizedTitle == normalizedNumber;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        left: twelvePx,
        right: twelvePx,
        bottom: twelvePx,
      ),
      padding: EdgeInsets.all(twelvePx),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(tenPx),
        color: context.colors.cardBgColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section number and title
          RichText(
            text: TextSpan(
              children: [
                // Section number
                if (displayNumber.isNotEmpty)
                  TextSpan(
                    text: '$displayNumber  ',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: context.titleMediumFontSize,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryColor,
                    ),
                  ),
                // Section title
                if (!isDuplicateTitle && titleText.isNotEmpty)
                  TextSpan(
                    text: titleText,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: translationFontSize,
                    ),
                  ),
              ],
            ),
          ),

          // Preface/details if available
          if (hasPrefaceText) ...[
            SizedBox(height: fivePx),
            const Divider(),
            SizedBox(height: fivePx),
            Text(
              section.preface!,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.textTheme.titleMedium?.color?.withValues(
                  alpha: 0.6,
                ),
                fontSize: translationFontSize * 0.9,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
