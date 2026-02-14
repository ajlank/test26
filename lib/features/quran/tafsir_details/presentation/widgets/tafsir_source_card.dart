import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_download_button.dart';

/// List tile widget for displaying a tafsir source
/// Follows Quran-Majeed's simple list design pattern
class TafsirSourceCard extends StatelessWidget {
  const TafsirSourceCard({
    super.key,
    required this.source,
    required this.onTap,
    required this.onDownload,
    this.onCancel,
    this.showCheckbox = false,
  });

  final TafsirSourceModel source;
  final VoidCallback onTap;
  final VoidCallback onDownload;
  final VoidCallback? onCancel;
  final bool showCheckbox;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final Locale currentLocale = Localizations.localeOf(context);

    // Select author and size based on locale
    final String author = currentLocale.languageCode == 'bn'
        ? source.authorBn
        : source.authorEn;
    final String size = currentLocale.languageCode == 'bn'
        ? source.sizeBn
        : source.sizeEn;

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
            // Controls whether tafsir appears in tab bar
            if (showCheckbox) ...[
              Checkbox(
                value: source.isVisibleInTabBar,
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
                  // Tafsir name with bundled badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          source.name,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: themeColor.titleColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (source.isBundled) ...[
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
                            'Default',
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
                  // Author and size
                  Text(
                    '$author • $size',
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
            TafsirDownloadButton(
              source: source,
              onTap: onDownload,
              onCancel: onCancel,
            ),
          ],
        ),
      ),
    );
  }
}

/// Language section card containing tafsir sources
class TafsirLanguageSectionCard extends StatelessWidget {
  const TafsirLanguageSectionCard({
    super.key,
    required this.languageName,
    required this.languageCode,
    required this.sources,
    required this.totalSize,
    required this.onSourceTap,
    required this.onDownload,
    this.onDownloadAll,
    this.onCancel,
    this.isDownloadingAll = false,
    this.downloadAllProgress = 0,
  });

  final String languageName;
  final String languageCode;
  final List<TafsirSourceModel> sources;
  final String totalSize;
  final void Function(String id) onSourceTap;
  final void Function(String id) onDownload;
  final VoidCallback? onDownloadAll;
  final void Function(String id)? onCancel;
  final bool isDownloadingAll;
  final int downloadAllProgress;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    if (sources.isEmpty) return const SizedBox.shrink();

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
          // Header with language name and download all button
          Padding(
            padding: const EdgeInsets.only(
              left: fourteenPx,
              top: twelvePx,
              right: fourteenPx,
              bottom: fourPx,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Language name and count
                Row(
                  children: [
                    Text(
                      languageName,
                      style: textTheme.titleMedium?.copyWith(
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
                        '(${sources.length})',
                        style: textTheme.labelSmall?.copyWith(
                          color: themeColor.textSecondaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                // Download all button
                if (onDownloadAll != null)
                  LanguageDownloadAllButton(
                    languageName: languageName,
                    totalSize: totalSize,
                    onTap: onDownloadAll!,
                    onCancel: onCancel != null
                        ? () => onCancel!(languageCode)
                        : null,
                    isDownloading: isDownloadingAll,
                    progress: downloadAllProgress,
                  ),
              ],
            ),
          ),

          // Divider
          Divider(
            height: onePx,
            color: themeColor.borderColor.withValues(alpha: 0.1),
          ),

          // Source list
          ...sources.map((source) {
            return TafsirSourceCard(
              source: source,
              onTap: () => onSourceTap(source.id),
              onDownload: () => onDownload(source.id),
              onCancel: onCancel != null ? () => onCancel!(source.id) : null,
            );
          }),
        ],
      ),
    );
  }
}

/// Downloaded sources section card
class DownloadedTafsirSectionCard extends StatelessWidget {
  const DownloadedTafsirSectionCard({
    super.key,
    required this.sources,
    required this.onSourceTap,
    required this.onDelete,
    required this.title,
  });

  final List<TafsirSourceModel> sources;
  final void Function(String id) onSourceTap;
  final void Function(String id) onDelete;
  final String title;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    if (sources.isEmpty) return const SizedBox.shrink();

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
                  style: textTheme.titleMedium?.copyWith(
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
                    '(${sources.length})',
                    style: textTheme.labelSmall?.copyWith(
                      color: themeColor.hadithSahihColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Divider(
            height: onePx,
            color: themeColor.borderColor.withValues(alpha: 0.1),
          ),

          // Source list with checkboxes
          ...sources.map((source) {
            return TafsirSourceCard(
              source: source,
              showCheckbox: true,
              onTap: () => onSourceTap(source.id),
              onDownload: () => onDelete(source.id),
            );
          }),
        ],
      ),
    );
  }
}
