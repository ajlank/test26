import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_card_header.dart';
import 'package:one_ummah/shared/widgets/content_card/src/base/content_card_base.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/avatar_type.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_widget_config.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_arabic_text.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_content.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_footer.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_narrator.dart';
import 'package:one_ummah/shared/widgets/content_card/src/widgets/content_card_translation.dart';

/// Content card widget specifically designed for Hadith content
///
/// Layout: CustomHeader → Arabic → Narrator → Translation → Note → Footer
class HadithContentCard extends ContentCardBase {
  final String headerTitle;
  final String? headerSubtitle;
  final String avatarValue;
  final AvatarType avatarType;
  final dynamic avatarData;
  final Widget? customHeader;
  final String? hadithGrade;
  final Color? hasithGradeBackgroundColor;
  final VoidCallback? onHeaderTrailingTextPressed;
  final String? content;
  final String? arabicText;
  final String? translationText;
  final String? narrator;
  final String? hadithNote;
  final String? hadithFooter;
  final String? searchQuery;
  final bool showHeader;
  final bool showHeaderTrailing;
  final bool showContent;
  final bool showArabicText;
  final bool showNarrator;
  final bool showTranslation;
  final bool showNote;
  final bool showFooter;
  final bool showActions;
  final bool showCopyAction;
  final bool showBookmarkAction;
  final bool showPlayAction;
  final bool showShareAction;
  final bool useSvgIcons;
  final String? copyIconSvg;
  final String? bookmarkIconSvg;
  final String? playIconSvg;
  final String? shareIconSvg;
  final String? menuIconSvg;
  final bool useSvgMenuIcon;
  final VoidCallback? onHeaderTrailingPressed;
  final VoidCallback? onCopyPressed;
  final VoidCallback? onBookmarkPressed;
  final VoidCallback? onPlayPressed;
  final VoidCallback? onSharePressed;
  final bool showCheckContainer;
  final bool checkContainerTappable;
  final String? checkIcon;
  final VoidCallback? onCheckContainerPressed;
  final bool isBookmarked;
  final int bookmarkFolderCount;
  final Color? backgroundColor;

  const HadithContentCard({
    super.key,
    required this.headerTitle,
    this.headerSubtitle,
    this.avatarValue = '1',
    this.avatarType = AvatarType.numbered,
    this.avatarData,
    this.customHeader,
    this.hadithGrade,
    this.hasithGradeBackgroundColor,
    this.onHeaderTrailingTextPressed,
    this.content,
    this.arabicText,
    this.translationText,
    this.narrator,
    this.hadithNote,
    this.hadithFooter,
    this.searchQuery,
    this.showHeader = true,
    this.showHeaderTrailing = true,
    this.showContent = true,
    this.showArabicText = true,
    this.showNarrator = true,
    this.showTranslation = true,
    this.showNote = true,
    this.showFooter = true,
    this.showActions = false,
    this.showCopyAction = true,
    this.showBookmarkAction = true,
    this.showPlayAction = true,
    this.showShareAction = true,
    this.useSvgIcons = false,
    this.copyIconSvg,
    this.bookmarkIconSvg,
    this.playIconSvg,
    this.shareIconSvg,
    this.menuIconSvg,
    this.useSvgMenuIcon = false,
    this.onHeaderTrailingPressed,
    this.onCopyPressed,
    this.onBookmarkPressed,
    this.onPlayPressed,
    this.onSharePressed,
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
      headerSubtitle: headerSubtitle,
      // ignore: deprecated_member_use_from_same_package
      avatarValue: avatarValue,
      avatarType: avatarType,
      avatarData: avatarData ?? avatarValue,
      customHeader: customHeader,
      headerTrailingText: hadithGrade,
      headerTrailingTextBackgroundColor: hasithGradeBackgroundColor,
      onHeaderTrailingTextPressed: onHeaderTrailingTextPressed,
      content: content,
      arabicText: arabicText,
      narratorText: narrator,
      translationText: translationText,
      showTranslation:
          showTranslation &&
          translationText != null &&
          translationText!.isNotEmpty,
      note: hadithNote,
      footer: hadithFooter,
      searchQuery: searchQuery,
      showHeader: showHeader,
      showHeaderTrailing: showHeaderTrailing,
      showContent: showContent && content != null && content!.isNotEmpty,
      showArabicText:
          showArabicText && arabicText != null && arabicText!.isNotEmpty,
      showNarrator: showNarrator && narrator != null && narrator!.isNotEmpty,
      showNote: showNote && hadithNote != null && hadithNote!.isNotEmpty,
      showFooter:
          showFooter && hadithFooter != null && hadithFooter!.isNotEmpty,
      showActions: showActions,
      showCopyAction: showCopyAction,
      showBookmarkAction: showBookmarkAction,
      showPlayAction: showPlayAction,
      showShareAction: showShareAction,
      useSvgIcons: useSvgIcons,
      copyIconSvg: copyIconSvg,
      bookmarkIconSvg: bookmarkIconSvg,
      playIconSvg: playIconSvg,
      shareIconSvg: shareIconSvg,
      menuIconSvg: menuIconSvg,
      useSvgMenuIcon: useSvgMenuIcon,
      onHeaderTrailingPressed: onHeaderTrailingPressed,
      onCopyPressed: onCopyPressed,
      onBookmarkPressed: onBookmarkPressed,
      onPlayPressed: onPlayPressed,
      onSharePressed: onSharePressed,
      showCheckContainer: showCheckContainer,
      checkContainerTappable: checkContainerTappable,
      checkIcon: checkIcon,
      onCheckContainerPressed: onCheckContainerPressed,
      isBookmarked: isBookmarked,
      bookmarkFolderCount: bookmarkFolderCount,
    );

    return _buildHadithLayout(context, effectiveTheme, config);
  }

  Widget _buildHadithLayout(
    BuildContext context,
    ContentCardTheme effectiveTheme,
    ContentCardWidgetConfig config,
  ) {
    final cardDecoration = getCardDecoration(context, effectiveTheme);

    return RepaintBoundary(
      key: ValueKey(
        'hadith_card_${config.headerTitle}_${config.arabicText?.hashCode}',
      ),
      child: Container(
        padding: effectiveTheme.cardPadding,
        decoration: cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Custom Header (Hadith-specific - with hexagonal avatar)
            if (config.customHeader != null) ...[
              config.customHeader!,
            ] else if (config.showHeader) ...[
              // Use HadithCardHeader for hadith-specific design
              RepaintBoundary(
                key: const ValueKey('header'),
                child: HadithCardHeader(
                  title: config.headerTitle ?? '',
                  subtitle: config.headerSubtitle,
                  avatarText: config.avatarData?.toString() ?? '1',
                  trailingText: config.headerTrailingText,
                  trailingTextBackgroundColor:
                      config.headerTrailingTextBackgroundColor,
                  onTrailingTextPressed: config.onHeaderTrailingTextPressed,
                  showTrailingButton: config.showHeaderTrailing,
                  onTrailingButtonPressed: config.onHeaderTrailingPressed,
                  padding: effectiveTheme.headerPadding,
                ),
              ),
              SizedBox(height: effectiveTheme.sectionSpacing),
            ],

            // Arabic Text Section
            if (config.showArabicText &&
                config.arabicText != null &&
                config.arabicText!.isNotEmpty) ...[
              SizedBox(height: eightPx),
              RepaintBoundary(
                key: ValueKey('arabic_${config.arabicText.hashCode}'),
                child: ContentCardArabicText(
                  arabicText: config.arabicText!,
                  theme: effectiveTheme,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'arabicAfter')),
            ],

            // Narrator Section (Hadith-specific)
            if (config.showNarrator &&
                config.narratorText != null &&
                config.narratorText!.isNotEmpty) ...[
              RepaintBoundary(
                key: ValueKey('narrator_${config.narratorText.hashCode}'),
                child: ContentCardNarrator(
                  narratorText: config.narratorText!,
                  theme: effectiveTheme,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'narrator')),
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

            // Footer Section (Hadith-specific)
            if (config.showFooter &&
                config.footer != null &&
                config.footer!.isNotEmpty) ...[
              RepaintBoundary(
                key: ValueKey('footer_${config.footer.hashCode}'),
                child: ContentCardFooter(
                  footerText: config.footer!,
                  theme: effectiveTheme,
                ),
              ),
              SizedBox(height: getSpacing(effectiveTheme, 'footer')),
            ],
          ],
        ),
      ),
    );
  }
}
