import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/content_card/src/base/content_card_base.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_widget_config.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_arabic_text.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_translation.dart';

/// Content card widget specifically designed for Quran content
///
/// Layout: Top Row (Surah:Ayah Label + Spacer + Menu) → Arabic/WordByWord → Translation → Note
/// Supports onCardTap for navigation and word-by-word translation mode
class QuranContentCard extends ContentCardBase {
  final int ayahNumber;
  final String arabicText;
  final String? translationText;
  final List<QuranTranslationItem>? translations;
  final String? headerTitle;
  final String? surahAyahLabel;
  final String? note;
  final String? searchQuery;
  final bool isSajdah;
  final bool isPinned;
  final bool isBookmarked;
  final int bookmarkFolderCount;
  final bool showArabicText;
  final bool showTranslation;
  final bool showNote;
  final bool showActions;
  final bool showCopyAction;
  final bool showBookmarkAction;
  final bool showPlayAction;
  final bool showShareAction;
  final bool showOptionsAction;
  final bool useSvgIcons;
  final String? copyIconSvg;
  final String? bookmarkIconSvg;
  final String? playIconSvg;
  final String? shareIconSvg;
  final String? optionsIconSvg;
  final VoidCallback? onCopyPressed;
  final VoidCallback? onBookmarkPressed;
  final VoidCallback? onPlayPressed;
  final VoidCallback? onSharePressed;
  final VoidCallback? onOptionsActionPressed;
  final VoidCallback? onHeaderTrailingPressed;
  final VoidCallback? onCardTap;
  final bool showWordByWord;
  final Widget? wordByWordWidget;
  final List<dynamic>? wordByWordData;
  final bool showTajweed;
  final bool showAyahNumberBadge;
  final Color? backgroundColor;

  const QuranContentCard({
    super.key,
    required this.ayahNumber,
    required this.arabicText,
    this.translationText,
    this.translations,
    this.headerTitle,
    this.surahAyahLabel,
    this.note,
    this.searchQuery,
    this.isSajdah = false,
    this.isPinned = false,
    this.isBookmarked = false,
    this.bookmarkFolderCount = 0,
    this.showArabicText = true,
    this.showTranslation = true,
    this.showNote = true,
    this.showActions = true,
    this.showCopyAction = true,
    this.showBookmarkAction = true,
    this.showPlayAction = true,
    this.showShareAction = true,
    this.showOptionsAction = true,
    this.useSvgIcons = false,
    this.copyIconSvg,
    this.bookmarkIconSvg,
    this.playIconSvg,
    this.shareIconSvg,
    this.optionsIconSvg,
    this.onCopyPressed,
    this.onBookmarkPressed,
    this.onPlayPressed,
    this.onSharePressed,
    this.onOptionsActionPressed,
    this.onHeaderTrailingPressed,
    this.onCardTap,
    this.showWordByWord = false,
    this.wordByWordWidget,
    this.wordByWordData,
    this.showTajweed = false,
    this.showAyahNumberBadge = true,
    this.backgroundColor,
    super.theme,
  });

  @override
  Widget build(BuildContext context) {
    final ContentCardTheme effectiveTheme = backgroundColor != null
        ? (theme ?? const ContentCardTheme()).copyWith(
            backgroundColor: backgroundColor,
          )
        : (theme ?? const ContentCardTheme());

    final config = ContentCardWidgetConfig(
      headerTitle: headerTitle,
      surahAyahLabel: surahAyahLabel,
      ayahNumber: ayahNumber,
      isSajdah: isSajdah,
      isPinned: isPinned,
      onCardTap: onCardTap,
      showWordByWord: showWordByWord,
      wordByWordWidget: wordByWordWidget,
      wordByWordData: wordByWordData,
      showTajweed: showTajweed,
      showAyahNumberBadge: showAyahNumberBadge,
      translations: translations,
      arabicText: arabicText,
      translationText: translationText,
      note: note,
      searchQuery: searchQuery,
      showHeader: false,
      showArabicText: showArabicText && arabicText.isNotEmpty,
      showTranslation:
          showTranslation &&
          ((translations != null && translations!.isNotEmpty) ||
              (translationText != null && translationText!.isNotEmpty)),
      showNote: showNote && note != null && note!.isNotEmpty,
      showActions: showActions,
      showCopyAction: showCopyAction,
      showBookmarkAction: showBookmarkAction,
      showPlayAction: showPlayAction,
      showShareAction: showShareAction,
      showOptionsAction: showOptionsAction,
      useSvgIcons: useSvgIcons,
      copyIconSvg: copyIconSvg,
      bookmarkIconSvg: bookmarkIconSvg,
      playIconSvg: playIconSvg,
      shareIconSvg: shareIconSvg,
      optionsIconSvg: optionsIconSvg,
      onCopyPressed: onCopyPressed,
      onBookmarkPressed: onBookmarkPressed,
      onPlayPressed: onPlayPressed,
      onSharePressed: onSharePressed,
      onOptionsActionPressed: onOptionsActionPressed,
      onHeaderTrailingPressed: onHeaderTrailingPressed,
      isBookmarked: isBookmarked,
      bookmarkFolderCount: bookmarkFolderCount,
    );

    return _buildQuranLayout(context, effectiveTheme, config);
  }

  Widget _buildQuranLayout(
    BuildContext context,
    ContentCardTheme effectiveTheme,
    ContentCardWidgetConfig config,
  ) {
    final ThemeData themeData = Theme.of(context);
    final TextTheme textTheme = themeData.textTheme;
    final BoxDecoration cardDecoration = getCardDecoration(
      context,
      effectiveTheme,
    );

    // Build the card content
    Widget cardContent = Container(
      padding: EdgeInsets.symmetric(horizontal: twoPx, vertical: twelvePx),
      decoration: cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Row: Badge with Icons + Ayah Number + Three-dot Menu
          Row(
            children: [
              // Badge container with bookmark/pin icons and ayah number
              if (config.showAyahNumberBadge)
                Padding(
                  padding: EdgeInsets.only(left: tenPx),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: twelvePx,
                      vertical: fourPx,
                    ),
                    decoration: BoxDecoration(
                      color: themeData.colorScheme.primary.withValues(
                        alpha: 0.1,
                      ),
                      borderRadius: BorderRadius.circular(sixteenPx),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Bookmark icon (if bookmarked)
                        if (config.isBookmarked) ...[
                          SvgImage(
                            config.bookmarkFolderCount > 1
                                ? SvgPath.icBookmarkDouble
                                : SvgPath.icBookmarkFill,
                            width: fourteenPx,
                            height: fourteenPx,
                            color: themeData.colorScheme.primary,
                          ),
                          SizedBox(width: eightPx),
                        ],
                        // Pin icon (if pinned)
                        if (config.isPinned) ...[
                          SvgImage(
                            SvgPath.icPin,
                            width: fourteenPx,
                            height: fourteenPx,
                            color: themeData.colorScheme.primary,
                          ),
                          SizedBox(width: eightPx),
                        ],
                        // Ayah number
                        if (config.ayahNumber != null)
                          Text(
                            '${config.ayahNumber?.toLocalizedString(context)}',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: themeData.colorScheme.primary,
                              fontSize: context.labelALittleSmallFontSize,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              // Surah Name Label (if provided)
              if (config.surahAyahLabel != null &&
                  config.surahAyahLabel!.isNotEmpty) ...[
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: eightPx),
                    child: Text(
                      config.surahAyahLabel!,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: context.subheadlineFontSize,
                        color: themeData.colorScheme.primary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ] else ...[
                const Spacer(),
              ],
              // Three-dot Menu Button
              if (config.showOptionsAction) ...[
                InkWell(
                  onTap: config.onHeaderTrailingPressed,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  child: Container(
                    padding: EdgeInsets.all(twelvePx),
                    height: 42.0,
                    width: 42.0,
                    child: Icon(
                      Icons.more_vert,
                      size: sixteenPx,
                      color: themeData.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ],
          ),
          gapH10,

          // Word-by-Word Section OR Arabic Text Section
          if (config.showWordByWord && config.wordByWordWidget != null) ...[
            // Show word-by-word widget
            Padding(
              padding: paddingH10,
              child: Align(
                alignment: Alignment.centerRight,
                child: config.wordByWordWidget!,
              ),
            ),
          ] else if (config.showArabicText &&
              config.arabicText != null &&
              config.arabicText!.isNotEmpty) ...[
            // Show standard Arabic text
            RepaintBoundary(
              key: ValueKey('arabic_${config.arabicText.hashCode}'),
              child: ContentCardArabicText(
                arabicText: config.arabicText!,
                theme: effectiveTheme,
                wordByWordData: config.wordByWordData?.cast<WordByWordEntity>(),
                showTajweed: config.showTajweed,
              ),
            ),
          ],

          // Gap between Arabic/WordByWord and Translation
          if ((config.showWordByWord && config.wordByWordWidget != null) ||
              (config.showArabicText &&
                  config.arabicText != null &&
                  config.arabicText!.isNotEmpty)) ...[
            if (config.showTranslation &&
                ((config.translations != null &&
                        config.translations!.isNotEmpty) ||
                    (config.translationText != null &&
                        config.translationText!.isNotEmpty))) ...[
              gapH20,
            ],
          ],

          // Translation Section - Multiple translations display
          if (config.showTranslation &&
              config.translations != null &&
              config.translations!.isNotEmpty) ...[
            _buildMultipleTranslations(
              translations: config.translations!,
              theme: effectiveTheme,
              textTheme: textTheme,
              themeData: themeData,
              searchQuery: config.searchQuery,
            ),
          ] else if (config.showTranslation &&
              config.translationText != null &&
              config.translationText!.isNotEmpty) ...[
            // Fallback to single translation text
            RepaintBoundary(
              key: ValueKey('translation_${config.translationText.hashCode}'),
              child: ContentCardTranslation(
                translationText: config.translationText!,
                theme: effectiveTheme,
                searchQuery: config.searchQuery,
              ),
            ),
          ],

          // Note Section (optional - for Sajdah verses)
          if (config.showNote &&
              config.note != null &&
              config.note!.isNotEmpty) ...[
            SizedBox(height: effectiveTheme.contentSectionSpacing),
            Padding(
              padding: effectiveTheme.contentPadding,
              child: Text(
                config.note!,
                style: effectiveTheme.noteStyle.copyWith(
                  color: themeData.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ],
      ),
    );

    // Wrap with InkWell if onCardTap is provided
    if (config.onCardTap != null) {
      cardContent = InkWell(
        onTap: config.onCardTap,
        borderRadius: effectiveTheme.borderRadius,
        splashColor: themeData.colorScheme.primary.withValues(alpha: 0.1),
        highlightColor: themeData.colorScheme.primary.withValues(alpha: 0.05),
        child: cardContent,
      );
    }

    return RepaintBoundary(
      key: ValueKey(
        'quran_card_${config.ayahNumber}_${config.arabicText?.hashCode}',
      ),
      child: cardContent,
    );
  }

  /// Build multiple translations widget for Quran display
  Widget _buildMultipleTranslations({
    required List<QuranTranslationItem> translations,
    required ContentCardTheme theme,
    required TextTheme textTheme,
    required ThemeData themeData,
    String? searchQuery,
  }) {
    final bool showHeaders = translations.length > 1;

    return Padding(
      padding: theme.contentPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < translations.length; i++) ...[
            // Translation header (shown only when multiple translations)
            if (showHeaders) ...[
              Text(
                translations[i].name,
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: themeData.colorScheme.primary.withValues(alpha: 0.7),
                ),
              ),
              gapH3,
            ],
            // Translation text
            Text(
              translations[i].text,
              style: theme.translationStyle.copyWith(
                color: themeData.colorScheme.onSurface,
              ),
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.left,
            ),
            // Gap between translations (except for last one)
            if (i < translations.length - 1) ...[gapH22],
          ],
        ],
      ),
    );
  }
}
