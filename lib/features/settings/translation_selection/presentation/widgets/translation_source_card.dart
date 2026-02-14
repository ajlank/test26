import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/widgets/translation_download_button.dart';

/// Card widget for displaying a translation source item
class TranslationSourceCard extends StatelessWidget {
  const TranslationSourceCard({
    super.key,
    required this.translation,
    required this.onTap,
    required this.onDownload,
    required this.onCancel,
    required this.isDownloaded,
    required this.isDownloading,
    required this.isSelected,
    required this.downloadProgress,
    this.showCheckbox = false,
  });

  final TranslationFileEntity translation;
  final VoidCallback onTap;
  final VoidCallback onDownload;
  final VoidCallback onCancel;
  final bool isDownloaded;
  final bool isDownloading;
  final bool isSelected;
  final double downloadProgress;
  final bool showCheckbox;

  bool get _isDefault =>
      translation.fileName == 'en_sahih' || translation.fileName == 'bn_bayaan';

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: fourteenPx,
          vertical: tenPx,
        ),
        child: Row(
          children: [
            // Checkbox (only shown in downloaded section)
            if (showCheckbox) ...[
              Checkbox(
                value: isSelected,
                onChanged: (_) => onTap(),
                activeColor: themeColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(fourPx),
                ),
              ),
              gapW8,
            ],

            // Title and subtitle section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Translation name with default badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          translation.name,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: themeColor.titleColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (_isDefault) ...[
                        gapW8,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: sixPx,
                            vertical: twoPx,
                          ),
                          decoration: BoxDecoration(
                            color: themeColor.primaryColor.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: radius4,
                          ),
                          child: Text(
                            context.l10n.defaultLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: themeColor.primaryColor,
                              fontSize: tenPx,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  gapH4,
                  // Size info
                  Text(
                    context.l10n.fileSizeMb(
                      translation.size.toString().toLocalizedNumber(context),
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            gapW12,

            // Download button with states
            TranslationDownloadButton(
              isDownloaded: isDownloaded,
              isDownloading: isDownloading,
              isDefault: _isDefault,
              downloadProgress: downloadProgress,
              onDownload: onDownload,
              onCancel: onCancel,
            ),
          ],
        ),
      ),
    );
  }
}

/// Language section card containing translation sources
class TranslationLanguageSectionCard extends StatelessWidget {
  const TranslationLanguageSectionCard({
    super.key,
    required this.languageName,
    required this.languageCode,
    required this.translations,
    required this.onTranslationTap,
    required this.onDownload,
    required this.onCancel,
    required this.isDownloaded,
    required this.activeDownload,
    required this.downloadProgress,
  });

  final String languageName;
  final String languageCode;
  final List<TranslationFileEntity> translations;
  final void Function(TranslationFileEntity) onTranslationTap;
  final void Function(TranslationFileEntity) onDownload;
  final VoidCallback onCancel;
  final bool Function(String fileName) isDownloaded;
  final String? activeDownload;
  final double downloadProgress;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    if (translations.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: eightPx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(
          color: themeColor.borderColor.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with language name and count
          Padding(
            padding: const EdgeInsets.only(
              left: fourteenPx,
              top: twelvePx,
              right: fourteenPx,
              bottom: fourPx,
            ),
            child: Row(
              children: [
                Text(
                  '$languageName ($languageCode)',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: themeColor.titleColor,
                  ),
                ),
                gapW8,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: twelvePx,
                    vertical: fourPx,
                  ),
                  child: Text(
                    '(${translations.length.toLocalizedString(context)})',
                    style: textTheme.labelSmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Translation list
          ...translations.map(
            (translation) => TranslationSourceCard(
              translation: translation,
              onTap: () => onTranslationTap(translation),
              onDownload: () => onDownload(translation),
              onCancel: onCancel,
              isDownloaded: isDownloaded(translation.fileName),
              isDownloading: activeDownload == translation.fileName,
              isSelected: false,
              downloadProgress: activeDownload == translation.fileName
                  ? downloadProgress
                  : 0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Downloaded translations section card
class DownloadedTranslationSectionCard extends StatelessWidget {
  const DownloadedTranslationSectionCard({
    super.key,
    required this.title,
    required this.translations,
    required this.onTranslationTap,
    required this.isSelected,
  });

  final String title;
  final List<TranslationFileEntity> translations;
  final void Function(TranslationFileEntity) onTranslationTap;
  final bool Function(String fileName) isSelected;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    if (translations.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: eightPx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(
          color: themeColor.borderColor.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.only(
              left: fourteenPx,
              top: twelvePx,
              right: fourteenPx,
              bottom: fourPx,
            ),
            child: Row(
              children: [
                Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: themeColor.titleColor,
                  ),
                ),
                gapW8,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: twelvePx,
                    vertical: fourPx,
                  ),
                  child: Text(
                    '(${translations.length.toLocalizedString(context)})',
                    style: textTheme.labelSmall?.copyWith(
                      color: themeColor.hadithSahihColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Translation list with checkboxes
          ...translations.map(
            (translation) => TranslationSourceCard(
              translation: translation,
              showCheckbox: true,
              onTap: () => onTranslationTap(translation),
              onDownload: () {},
              onCancel: () {},
              isDownloaded: true,
              isDownloading: false,
              isSelected: isSelected(translation.fileName),
              downloadProgress: 0,
            ),
          ),
        ],
      ),
    );
  }
}
