import 'package:flutter/material.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/avatar_type.dart';
import 'package:one_ummah/shared/widgets/content_card/src/enums/content_type.dart';

/// Represents a single translation item for Quran display
class QuranTranslationItem {
  /// The name of the translation (e.g., "Sahih International", "Abul Ala Maududi")
  final String name;

  /// The translation text
  final String text;

  /// Whether this is the primary/default translation
  final bool isPrimary;

  const QuranTranslationItem({
    required this.name,
    required this.text,
    this.isPrimary = false,
  });
}

@immutable
class ContentCardWidgetConfig {
  /// The type of content being displayed (dua, hadith, or generic)
  /// This determines which layout variant to render
  final ContentType contentType;

  final String? headerTitle;

  final String? headerSubtitle;

  /// Deprecated: Use [avatarData] with [avatarType] instead
  @Deprecated('Use avatarData with avatarType instead')
  final String? avatarValue;

  /// The type of avatar to display in the header
  final AvatarType avatarType;

  /// The data for the avatar - interpretation depends on [avatarType]:
  /// - [AvatarType.numbered]: String value to display
  /// - [AvatarType.letter]: String to extract first letter from
  /// - [AvatarType.svgIcon]: String path to SVG asset
  /// - [AvatarType.materialIcon]: IconData for Material icon
  final dynamic avatarData;

  final String? searchQuery;

  final VoidCallback? onHeaderTrailingPressed;

  /// Text to display as a badge/button on the right side of the header
  final String? headerTrailingText;

  /// Background color for the trailing text badge
  final Color? headerTrailingTextBackgroundColor;

  /// Callback when the trailing text badge is pressed
  final VoidCallback? onHeaderTrailingTextPressed;

  final Widget? customHeader;

  final String? content;

  final String? topNote;

  final String? arabicText;

  final String? transliterationText;

  final String? translationText;

  final String? note;

  final String? footer;

  final String? referenceText;

  /// Narrator text (for Hadith) - displayed after Arabic text without label
  final String? narratorText;

  /// Ayah number (for Quran) - displayed in circular badge
  final int? ayahNumber;

  /// Formatted Surah and Ayah label (e.g., "Al-Fatihah: 1") for Quran content
  final String? surahAyahLabel;

  /// Whether this ayah requires Sajdah (prostration)
  final bool isSajdah;

  /// Whether this ayah is pinned
  final bool isPinned;

  /// Callback when the entire card is tapped (for Quran navigation to Tafsir)
  final VoidCallback? onCardTap;

  /// Whether to show word-by-word translation mode (for Quran)
  final bool showWordByWord;

  /// Custom widget for word-by-word display (for Quran)
  final Widget? wordByWordWidget;

  /// Word-by-word data for tajweed rendering (for Quran)
  final List<dynamic>? wordByWordData;

  /// Whether to show tajweed colors in Arabic text
  final bool showTajweed;

  /// Whether to show the ayah number badge (for Quran)
  final bool showAyahNumberBadge;

  /// List of translations to display (for Quran multi-translation support)
  /// When provided, translations are displayed as separate styled blocks
  /// similar to Quran-Majeed app's ayah details page
  final List<QuranTranslationItem>? translations;

  /// HTML content string for masayel and other HTML-based content types
  final String? htmlContent;

  /// Font size for HTML content rendering (default: 16.0)
  final double htmlFontSize;

  final Widget? customContent;

  final VoidCallback? onCopyPressed;

  final VoidCallback? onBookmarkPressed;

  final VoidCallback? onPlayPressed;

  final VoidCallback? onSharePressed;

  /// Callback when Facebook share is pressed
  final VoidCallback? onFacebookSharePressed;

  /// Callback when LinkedIn share is pressed
  final VoidCallback? onLinkedInSharePressed;

  /// Callback when Twitter share is pressed
  final VoidCallback? onTwitterSharePressed;

  final VoidCallback? onOptionsActionPressed;

  final String? referenceLabelText;

  final bool showHeader;

  final bool showHeaderTrailing;

  final bool showContent;

  final bool showTopNote;

  final bool showArabicText;

  final bool showTransliteration;

  final bool showTranslation;

  final bool showNote;

  final bool showFooter;

  final bool showReference;

  final bool showNarrator;

  final bool showActions;

  final bool showCustomContent;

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

  /// SVG path for custom menu icon in header trailing
  final String? menuIconSvg;

  /// Use SVG icon for menu instead of Material Icons.more_vert
  final bool useSvgMenuIcon;

  final bool showCheckContainer;

  final bool checkContainerTappable;

  final String? checkIcon;

  final VoidCallback? onCheckContainerPressed;

  final bool isBookmarked;

  final int bookmarkFolderCount;

  const ContentCardWidgetConfig({
    this.contentType = ContentType.generic,
    this.searchQuery,
    this.headerTitle,
    this.headerSubtitle,
    @Deprecated('Use avatarData with avatarType instead') this.avatarValue,
    this.avatarType = AvatarType.numbered,
    this.avatarData,
    this.onHeaderTrailingPressed,
    this.headerTrailingText,
    this.headerTrailingTextBackgroundColor,
    this.onHeaderTrailingTextPressed,
    this.customHeader,
    this.content,
    this.topNote,
    this.arabicText,
    this.transliterationText,
    this.translationText,
    this.note,
    this.footer,
    this.referenceText,
    this.narratorText,
    this.ayahNumber,
    this.surahAyahLabel,
    this.isSajdah = false,
    this.isPinned = false,
    this.onCardTap,
    this.showWordByWord = false,
    this.wordByWordWidget,
    this.wordByWordData,
    this.showTajweed = false,
    this.showAyahNumberBadge = true,
    this.translations,
    this.htmlContent,
    this.htmlFontSize = 16.0,
    this.customContent,
    this.onCopyPressed,
    this.onBookmarkPressed,
    this.onPlayPressed,
    this.onSharePressed,
    this.onFacebookSharePressed,
    this.onLinkedInSharePressed,
    this.onTwitterSharePressed,
    this.onOptionsActionPressed,
    this.showHeader = true,
    this.showHeaderTrailing = true,
    this.showContent = true,
    this.showTopNote = true,
    this.showArabicText = true,
    this.showTransliteration = true,
    this.showTranslation = true,
    this.showNote = true,
    this.showFooter = true,
    this.showReference = true,
    this.showNarrator = true,
    this.showActions = true,
    this.showCustomContent = false,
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
    this.showCheckContainer = false,
    this.checkContainerTappable = false,
    this.checkIcon,
    this.onCheckContainerPressed,
    this.isBookmarked = false,
    this.bookmarkFolderCount = 0,
    this.referenceLabelText,
  });

  ContentCardWidgetConfig copyWith({
    ContentType? contentType,
    String? headerTitle,
    String? headerSubtitle,
    @Deprecated('Use avatarData with avatarType instead') String? avatarValue,
    AvatarType? avatarType,
    dynamic avatarData,
    VoidCallback? onHeaderTrailingPressed,
    String? headerTrailingText,
    Color? headerTrailingTextBackgroundColor,
    VoidCallback? onHeaderTrailingTextPressed,
    Widget? customHeader,
    String? content,
    String? topNote,
    String? arabicText,
    String? transliterationText,
    String? translationText,
    String? note,
    String? footer,
    String? referenceText,
    String? narratorText,
    int? ayahNumber,
    String? surahAyahLabel,
    bool? isSajdah,
    bool? isPinned,
    VoidCallback? onCardTap,
    bool? showWordByWord,
    Widget? wordByWordWidget,
    List<dynamic>? wordByWordData,
    bool? showTajweed,
    bool? showAyahNumberBadge,
    List<QuranTranslationItem>? translations,
    String? htmlContent,
    double? htmlFontSize,
    Widget? customContent,
    VoidCallback? onCopyPressed,
    VoidCallback? onBookmarkPressed,
    VoidCallback? onPlayPressed,
    VoidCallback? onSharePressed,
    VoidCallback? onFacebookSharePressed,
    VoidCallback? onLinkedInSharePressed,
    VoidCallback? onTwitterSharePressed,
    VoidCallback? onOptionsActionPressed,
    bool? showHeader,
    bool? showHeaderTrailing,
    bool? showContent,
    bool? showTopNote,
    bool? showArabicText,
    bool? showTransliteration,
    bool? showTranslation,
    bool? showNote,
    bool? showFooter,
    bool? showReference,
    bool? showNarrator,
    bool? showActions,
    bool? showCustomContent,
    bool? showCopyAction,
    bool? showBookmarkAction,
    bool? showPlayAction,
    bool? showShareAction,
    bool? showOptionsAction,
    bool? useSvgIcons,
    String? copyIconSvg,
    String? bookmarkIconSvg,
    String? playIconSvg,
    String? shareIconSvg,
    String? optionsIconSvg,
    String? menuIconSvg,
    bool? useSvgMenuIcon,
    bool? showCheckContainer,
    bool? checkContainerTappable,
    String? checkIcon,
    String? referenceLabelText,
    VoidCallback? onCheckContainerPressed,
    bool? isBookmarked,
    int? bookmarkFolderCount,
  }) {
    return ContentCardWidgetConfig(
      contentType: contentType ?? this.contentType,
      searchQuery: searchQuery ?? searchQuery,
      headerTitle: headerTitle ?? this.headerTitle,
      headerSubtitle: headerSubtitle ?? this.headerSubtitle,
      // ignore: deprecated_member_use_from_same_package
      avatarValue: avatarValue ?? this.avatarValue,
      avatarType: avatarType ?? this.avatarType,
      avatarData: avatarData ?? this.avatarData,
      onHeaderTrailingPressed:
          onHeaderTrailingPressed ?? this.onHeaderTrailingPressed,
      headerTrailingText: headerTrailingText ?? this.headerTrailingText,
      headerTrailingTextBackgroundColor:
          headerTrailingTextBackgroundColor ??
          this.headerTrailingTextBackgroundColor,
      onHeaderTrailingTextPressed:
          onHeaderTrailingTextPressed ?? this.onHeaderTrailingTextPressed,
      customHeader: customHeader ?? this.customHeader,
      content: content ?? this.content,
      topNote: topNote ?? this.topNote,
      arabicText: arabicText ?? this.arabicText,
      transliterationText: transliterationText ?? this.transliterationText,
      translationText: translationText ?? this.translationText,
      note: note ?? this.note,
      footer: footer ?? this.footer,
      referenceText: referenceText ?? this.referenceText,
      narratorText: narratorText ?? this.narratorText,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      surahAyahLabel: surahAyahLabel ?? this.surahAyahLabel,
      isSajdah: isSajdah ?? this.isSajdah,
      isPinned: isPinned ?? this.isPinned,
      onCardTap: onCardTap ?? this.onCardTap,
      showWordByWord: showWordByWord ?? this.showWordByWord,
      wordByWordWidget: wordByWordWidget ?? this.wordByWordWidget,
      wordByWordData: wordByWordData ?? this.wordByWordData,
      showTajweed: showTajweed ?? this.showTajweed,
      showAyahNumberBadge: showAyahNumberBadge ?? this.showAyahNumberBadge,
      translations: translations ?? this.translations,
      htmlContent: htmlContent ?? this.htmlContent,
      htmlFontSize: htmlFontSize ?? this.htmlFontSize,
      customContent: customContent ?? this.customContent,
      referenceLabelText: referenceText ?? this.referenceText,
      onCopyPressed: onCopyPressed ?? this.onCopyPressed,
      onBookmarkPressed: onBookmarkPressed ?? this.onBookmarkPressed,
      onPlayPressed: onPlayPressed ?? this.onPlayPressed,
      onSharePressed: onSharePressed ?? this.onSharePressed,
      onFacebookSharePressed:
          onFacebookSharePressed ?? this.onFacebookSharePressed,
      onLinkedInSharePressed:
          onLinkedInSharePressed ?? this.onLinkedInSharePressed,
      onTwitterSharePressed:
          onTwitterSharePressed ?? this.onTwitterSharePressed,
      onOptionsActionPressed:
          onOptionsActionPressed ?? this.onOptionsActionPressed,
      showHeader: showHeader ?? this.showHeader,
      showHeaderTrailing: showHeaderTrailing ?? this.showHeaderTrailing,
      showContent: showContent ?? this.showContent,
      showTopNote: showTopNote ?? this.showTopNote,
      showArabicText: showArabicText ?? this.showArabicText,
      showTransliteration: showTransliteration ?? this.showTransliteration,
      showTranslation: showTranslation ?? this.showTranslation,
      showNote: showNote ?? this.showNote,
      showFooter: showFooter ?? this.showFooter,
      showReference: showReference ?? this.showReference,
      showNarrator: showNarrator ?? this.showNarrator,
      showActions: showActions ?? this.showActions,
      showCustomContent: showCustomContent ?? this.showCustomContent,
      showCopyAction: showCopyAction ?? this.showCopyAction,
      showBookmarkAction: showBookmarkAction ?? this.showBookmarkAction,
      showPlayAction: showPlayAction ?? this.showPlayAction,
      showShareAction: showShareAction ?? this.showShareAction,
      showOptionsAction: showOptionsAction ?? this.showOptionsAction,
      useSvgIcons: useSvgIcons ?? this.useSvgIcons,
      copyIconSvg: copyIconSvg ?? this.copyIconSvg,
      bookmarkIconSvg: bookmarkIconSvg ?? this.bookmarkIconSvg,
      playIconSvg: playIconSvg ?? this.playIconSvg,
      shareIconSvg: shareIconSvg ?? this.shareIconSvg,
      optionsIconSvg: optionsIconSvg ?? this.optionsIconSvg,
      menuIconSvg: menuIconSvg ?? this.menuIconSvg,
      useSvgMenuIcon: useSvgMenuIcon ?? this.useSvgMenuIcon,
      showCheckContainer: showCheckContainer ?? this.showCheckContainer,
      checkContainerTappable:
          checkContainerTappable ?? this.checkContainerTappable,
      checkIcon: checkIcon ?? this.checkIcon,
      onCheckContainerPressed:
          onCheckContainerPressed ?? this.onCheckContainerPressed,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      bookmarkFolderCount: bookmarkFolderCount ?? this.bookmarkFolderCount,
    );
  }
}
