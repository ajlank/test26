import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/content_card/src/base/content_card_base.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/avatar_type.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_widget_config.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_actions_row.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_arabic_text.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_check_container.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_content.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_header.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_reference.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_translation.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_transliteration.dart';

/// Content card widget specifically designed for Dua content
///
/// Layout: Header → Content → Arabic → Transliteration → Translation → Note → Reference → Actions
class DuaContentCard extends ContentCardBase {
  final String headerTitle;
  final String avatarValue;
  final AvatarType avatarType;
  final dynamic avatarData;
  final Widget? customHeader;
  final String? content;
  final String? topNote;
  final String? arabicText;
  final String? transliterationText;
  final String? translationText;
  final String? note;
  final String? referenceText;
  final String? referenceLabelText;
  final String? searchQuery;
  final bool showHeader;
  final bool showHeaderTrailing;
  final bool showContent;
  final bool showTopNote;
  final bool showArabicText;
  final bool showTransliteration;
  final bool showTranslation;
  final bool showNote;
  final bool showReference;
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
  final String? menuIconSvg;
  final bool useSvgMenuIcon;
  final VoidCallback? onCopyPressed;
  final VoidCallback? onBookmarkPressed;
  final VoidCallback? onPlayPressed;
  final VoidCallback? onSharePressed;
  final VoidCallback? onOptionsActionPressed;
  final VoidCallback? onHeaderTrailingPressed;
  final bool showCheckContainer;
  final bool checkContainerTappable;
  final String? checkIcon;
  final VoidCallback? onCheckContainerPressed;
  final bool isBookmarked;
  final int bookmarkFolderCount;
  final Color? backgroundColor;

  const DuaContentCard({
    super.key,
    required this.headerTitle,
    this.avatarValue = '1',
    this.avatarType = AvatarType.numbered,
    this.avatarData,
    this.customHeader,
    this.content,
    this.topNote,
    this.arabicText,
    this.transliterationText,
    this.translationText,
    this.note,
    this.referenceText,
    this.referenceLabelText,
    this.searchQuery,
    this.showHeader = true,
    this.showHeaderTrailing = true,
    this.showContent = true,
    this.showTopNote = true,
    this.showArabicText = true,
    this.showTransliteration = true,
    this.showTranslation = true,
    this.showNote = true,
    this.showReference = true,
    this.showActions = true,
    this.showCopyAction = true,
    this.showBookmarkAction = true,
    this.showPlayAction = true,
    this.showShareAction = true,
    this.showOptionsAction = false,
    this.useSvgIcons = false,
    this.copyIconSvg,
    this.bookmarkIconSvg,
    this.playIconSvg,
    this.shareIconSvg,
    this.optionsIconSvg,
    this.menuIconSvg,
    this.useSvgMenuIcon = false,
    this.onCopyPressed,
    this.onBookmarkPressed,
    this.onPlayPressed,
    this.onSharePressed,
    this.onOptionsActionPressed,
    this.onHeaderTrailingPressed,
    this.showCheckContainer = false,
    this.checkContainerTappable = false,
    this.checkIcon,
    this.onCheckContainerPressed,
    this.isBookmarked = false,
    this.bookmarkFolderCount = 0,
    this.backgroundColor,
    super.theme,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTheme = backgroundColor != null
        ? (theme ?? const ContentCardTheme()).copyWith(
            backgroundColor: backgroundColor,
          )
        : (theme ?? const ContentCardTheme());

    final config = ContentCardWidgetConfig(
      headerTitle: headerTitle,
      // ignore: deprecated_member_use_from_same_package
      avatarValue: avatarValue,
      avatarType: avatarType,
      avatarData: avatarData ?? avatarValue,
      customHeader: customHeader,
      content: content,
      topNote: topNote,
      arabicText: arabicText,
      transliterationText: transliterationText,
      translationText: translationText,
      note: note,
      referenceText: referenceText,
      referenceLabelText: referenceLabelText,
      searchQuery: searchQuery,
      showHeader: showHeader,
      showHeaderTrailing: showHeaderTrailing,
      showContent: showContent && content != null && content!.isNotEmpty,
      showTopNote: showTopNote && topNote != null && topNote!.isNotEmpty,
      showArabicText:
          showArabicText && arabicText != null && arabicText!.isNotEmpty,
      showTransliteration:
          showTransliteration &&
          transliterationText != null &&
          transliterationText!.isNotEmpty,
      showTranslation:
          showTranslation &&
          translationText != null &&
          translationText!.isNotEmpty,
      showNote: showNote && note != null && note!.isNotEmpty,
      showReference:
          showReference && referenceText != null && referenceText!.isNotEmpty,
      showActions: showActions,
      showCopyAction: showCopyAction,
      showBookmarkAction: showBookmarkAction,
      showPlayAction:
          showPlayAction && arabicText != null && arabicText!.isNotEmpty,
      showShareAction: showShareAction,
      showOptionsAction: showOptionsAction,
      useSvgIcons: useSvgIcons,
      copyIconSvg: copyIconSvg,
      bookmarkIconSvg: bookmarkIconSvg,
      playIconSvg: playIconSvg,
      shareIconSvg: shareIconSvg,
      optionsIconSvg: optionsIconSvg,
      menuIconSvg: menuIconSvg,
      useSvgMenuIcon: useSvgMenuIcon,
      onCopyPressed: onCopyPressed,
      onBookmarkPressed: onBookmarkPressed,
      onPlayPressed: onPlayPressed,
      onSharePressed: onSharePressed,
      onOptionsActionPressed: onOptionsActionPressed,
      onHeaderTrailingPressed: onHeaderTrailingPressed,
      showCheckContainer: showCheckContainer,
      checkContainerTappable: checkContainerTappable,
      checkIcon: checkIcon,
      onCheckContainerPressed: onCheckContainerPressed,
      isBookmarked: isBookmarked,
      bookmarkFolderCount: bookmarkFolderCount,
    );

    return _buildDuaLayout(context, effectiveTheme, config);
  }

  Widget _buildDuaLayout(
    BuildContext context,
    ContentCardTheme effectiveTheme,
    ContentCardWidgetConfig config,
  ) {
    final hasReference =
        config.showReference &&
        config.referenceText != null &&
        config.referenceText!.isNotEmpty;

    final shouldRenderActions =
        config.showActions &&
        (config.showCopyAction ||
            config.showBookmarkAction ||
            config.showPlayAction ||
            config.showShareAction);

    final cardDecoration = getCardDecoration(context, effectiveTheme);

    return RepaintBoundary(
      key: ValueKey(
        'dua_card_${config.headerTitle}_${config.arabicText?.hashCode}',
      ),
      child: Container(
        padding: effectiveTheme.cardPadding,
        decoration: cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Section
            if (config.showHeader) ...[
              RepaintBoundary(
                key: const ValueKey('header'),
                child: ContentCardHeader(config: config, theme: effectiveTheme),
              ),
              SizedBox(height: effectiveTheme.sectionSpacing),
            ],

            // Content Section
            if (config.showContent &&
                config.content != null &&
                config.content!.isNotEmpty) ...[
              ContentCardContent(
                content: config.content!,
                theme: effectiveTheme,
                searchQuery: config.searchQuery,
              ),
              gapH8,
            ],

            // Top Note Section (between header and arabic)
            if (config.showTopNote &&
                config.topNote != null &&
                config.topNote!.isNotEmpty) ...[
              Padding(
                padding: effectiveTheme.contentPadding,
                child: Text(
                  config.topNote!,
                  style: effectiveTheme.transliterationStyle.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontStyle: FontStyle.normal,
                  ),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.left,
                ),
              ),
              SizedBox(height: effectiveTheme.contentSectionSpacing),
            ],

            // Arabic Text Section
            if (config.showArabicText &&
                config.arabicText != null &&
                config.arabicText!.isNotEmpty) ...[
              SizedBox(height: getSpacing(effectiveTheme, 'arabicBefore')),
              RepaintBoundary(
                key: ValueKey('arabic_${config.arabicText.hashCode}'),
                child: ContentCardArabicText(
                  arabicText: config.arabicText!,
                  theme: effectiveTheme,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'arabicAfter')),
            ],

            // Transliteration Section (Dua-specific)
            if (config.showTransliteration &&
                config.transliterationText != null &&
                config.transliterationText!.isNotEmpty) ...[
              RepaintBoundary(
                key: ValueKey(
                  'transliteration_${config.transliterationText.hashCode}',
                ),
                child: ContentCardTransliteration(
                  transliterationText: config.transliterationText!,
                  theme: effectiveTheme,
                  searchQuery: config.searchQuery,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'transliteration')),
            ],

            // Translation Section
            if (config.showTranslation &&
                config.translationText != null &&
                config.translationText!.isNotEmpty) ...[
              RepaintBoundary(
                key: ValueKey('translation_${config.translationText.hashCode}'),
                child: ContentCardTranslation(
                  translationText: config.translationText!,
                  theme: effectiveTheme,
                  searchQuery: config.searchQuery,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'translation')),
            ],

            // Note Section
            if (config.showNote &&
                config.note != null &&
                config.note!.isNotEmpty) ...[
              ContentCardContent(
                content: config.note!,
                theme: effectiveTheme,
                searchQuery: config.searchQuery,
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'note')),
            ],

            // Reference Section (Dua-specific)
            if (hasReference || config.showCheckContainer) ...[
              SizedBox(height: getSpacing(effectiveTheme, 'reference')),
              Padding(
                padding: effectiveTheme.contentPadding,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasReference)
                      Expanded(
                        child: ContentCardReference(
                          referenceText: config.referenceText!,
                          theme: effectiveTheme,
                          labelText: config.referenceLabelText ?? 'Reference:',
                          useContentPadding: false,
                        ),
                      ),
                    if (config.showCheckContainer) ...[
                      if (hasReference) gapW12,
                      ContentCardCheckContainer(
                        config: config,
                        theme: effectiveTheme,
                      ),
                    ],
                  ],
                ),
              ),
            ],

            // Actions Section (Dua-specific)
            if (shouldRenderActions) ...[
              SizedBox(height: getSpacing(effectiveTheme, 'actions')),
              RepaintBoundary(
                key: ValueKey(
                  'actions_${config.isBookmarked}_${config.bookmarkFolderCount}',
                ),
                child: ContentCardActionsRow(
                  config: config,
                  theme: effectiveTheme,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
