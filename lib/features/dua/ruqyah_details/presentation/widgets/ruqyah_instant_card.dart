import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

/// Card widget for displaying a single ruqyah instant
class RuqyahInstantCard extends StatelessWidget {
  final RuqyahInstantEntity instant;
  final int index;

  const RuqyahInstantCard({
    super.key,
    required this.instant,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final theme = Theme.of(context);
    final settingsPresenter = locate<SettingsPresenter>();
    final settings = settingsPresenter.currentUiState;

    return Container(
      margin: paddingBottom16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with index
          Container(
            padding: padding12,
            decoration: BoxDecoration(
              color: themeColor.primaryColor.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(twelvePx),
                topRight: Radius.circular(twelvePx),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: thirtyTwoPx,
                  height: thirtyTwoPx,
                  decoration: BoxDecoration(
                    color: themeColor.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                gapW12,
                Expanded(
                  child: Text(
                    instant.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: padding16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Arabic text
                if (settings.showArabic &&
                    instant.arabicText != null &&
                    instant.arabicText!.isNotEmpty) ...[
                  Text(
                    instant.arabicText!,
                    style: TextStyle(
                      fontFamily: settings.selectedArabicFont.fontFamily,
                      fontSize: settings.arabicFontSize,
                      height: 2.0,
                      color: themeColor.textPrimaryColor,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                  gapH16,
                ],

                // Transliteration
                if (instant.transliteration != null &&
                    instant.transliteration!.isNotEmpty) ...[
                  Text(
                    instant.transliteration!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: themeColor.subTitleColor,
                      fontSize: settings.translationFontSize - 2,
                    ),
                  ),
                  gapH12,
                ],

                // Translation
                if (settings.showTranslation &&
                    instant.translation != null &&
                    instant.translation!.isNotEmpty) ...[
                  Text(
                    instant.translation!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: themeColor.textPrimaryColor,
                      fontSize: settings.translationFontSize,
                      height: 1.6,
                    ),
                  ),
                  gapH12,
                ],

                // Reference
                if (settings.showReference &&
                    instant.reference != null &&
                    instant.reference!.isNotEmpty) ...[
                  Container(
                    padding: padding8,
                    decoration: BoxDecoration(
                      color: themeColor.primaryColor.withValues(alpha: 0.08),
                      borderRadius: radius8,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.format_quote,
                          size: sixteenPx,
                          color: themeColor.primaryColor,
                        ),
                        gapW8,
                        Expanded(
                          child: Text(
                            instant.reference!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: themeColor.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Topic name if available
                if (instant.topicName != null &&
                    instant.topicName!.isNotEmpty) ...[
                  gapH8,
                  Text(
                    instant.topicName!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: themeColor.subTitleColor,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
