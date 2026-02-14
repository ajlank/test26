import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_list_presenter.dart';
import 'package:one_ummah/features/hadith/shared/constants/hadith_constants.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_list_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/shared/components/sliding_panel/sliding_panel_export.dart';
import 'package:one_ummah/shared/external_libs/hadith_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/widgets/hadith_list_shimmer.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/widgets/hadith_section_header_card.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_content_action_service.dart';
import 'package:one_ummah/shared/presentation/components/slide_views/slide_view_with_indicator.dart';

/// Page for displaying hadiths from a chapter or section
///
/// Uses the new data model (Book → Chapter → Section → HadithDetailEntity).
/// For the old data model (Category → SubCategory → HadithEntity), see HadithDetailsPage.
/// UI matches HadithDetailsPage design pattern with animated AppBar
class HadithListPage extends StatefulWidget {
  const HadithListPage({
    super.key,
    required this.book,
    required this.chapter,
    this.section,
    this.scrollToSectionId,
    this.scrollToHadithId,
  });

  final HadithBookEntity book;
  final HadithChapterEntity chapter;

  /// Optional section - if provided, only shows hadiths from this section
  /// Prefer using [scrollToSectionId] instead to show all sections with scrolling
  final HadithSectionEntity? section;

  /// Optional section ID to scroll to - loads all sections but scrolls to this one
  final int? scrollToSectionId;

  /// Optional hadith ID to scroll to - more precise than section ID
  final int? scrollToHadithId;

  @override
  State<HadithListPage> createState() => _HadithListPageState();
}

class _HadithListPageState extends State<HadithListPage> {
  late final HadithListPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HadithListPresenter>();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    return PresentableWidgetBuilder<HadithListPresenter>(
      presenter: _presenter,
      onInit: () => _presenter.initWithParams(
        book: widget.book,
        chapter: widget.chapter,
        section: widget.section,
        scrollToSectionId: widget.scrollToSectionId,
        scrollToHadithId: widget.scrollToHadithId,
      ),
      builder: () {
        final uiState = _presenter.currentUiState;
        final settingsPresenter = locate<SettingsPresenter>();

        return Scaffold(
          extendBody: true,
          extendBodyBehindAppBar: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: Stack(
            children: [
              // Main content
              Positioned.fill(
                child: BodyWithSlidingPanel(
                  isOpen: uiState.isSettingsOpen,
                  onClose: _presenter.toggleSettings,
                  body: _HadithListBody(
                    presenter: _presenter,
                    uiState: uiState,
                    chapter: widget.chapter,
                    section: widget.section,
                  ),
                  panel: DynamicSettingsDrawer(
                    // Use 64.0 to match CustomAppBar height with subtitle for consistent spacing
                    topPadding: 64.0 + tenPx + statusBarHeight,
                    sections: [
                      SettingsSection(
                        title: context.l10n.viewSettings,
                        icon: SvgPath.icViews,
                        items: const [
                          // HadithLanguageItem(),
                          ShowArabicItem(),
                          TashkeelItem(),
                        ],
                      ),
                      SettingsSection(
                        title: context.l10n.fontSettings,
                        icon: SvgPath.icFont,
                        items: const [
                          ArabicFontSizeItem(),
                          TranslationFontSizeItem(),
                          ArabicFontItem(),
                        ],
                      ),
                      SettingsSection(
                        title: context.l10n.themeSettings,
                        icon: SvgPath.icAppearance,
                        items: const [
                          // ThemeModeItem(),
                          ViewModeItem(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // AppBar - always visible with PageView snapping
              Positioned(
                top: zeroPx,
                left: zeroPx,
                right: zeroPx,
                child: CustomAppBar(
                  title: 'ads',
                  subTitle: _presenter.title,
                  actions: [
                    IconButton(
                      icon: SvgImage(
                        SvgPath.icSettingsDeactive,
                        color: Colors.black,
                      ),
                      tooltip: 'Settings',
                      onPressed: _presenter.toggleSettings,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Body widget for HadithListPage - matches HadithDetailsBody design
class _HadithListBody extends StatelessWidget {
  const _HadithListBody({
    required this.presenter,
    required this.uiState,
    required this.chapter,
    this.section,
  });

  final HadithListPresenter presenter;
  final HadithListUiState uiState;
  final HadithChapterEntity chapter;
  final HadithSectionEntity? section;

  @override
  Widget build(BuildContext context) {
    // Cache context lookups once at the top
    final ThemeData theme = Theme.of(context);
    final MediaQueryData mediaQuery = MediaQuery.of(context);

    // Loading state
    if (uiState.isLoading) {
      return const HadithListShimmer();
    }

    // Empty state
    if (uiState.hadiths.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: context.colors.subTitleColor,
          ),
        ),
      );
    }

    // Content - calculate padding
    final double bottomPadding = thirtyTwoPx + mediaQuery.padding.bottom;
    // Use 64.0 instead of kToolbarHeight (56) to match CustomAppBar height with subtitle
    // This ensures consistent spacing with Chapter/Sub-category pages
    final double topPadding = 64.0 + tenPx + mediaQuery.padding.top;

    // Get SettingsPresenter to react to settings changes
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: settingsPresenter,
      builder: () {
        // Access settings state directly within builder to satisfy GetX requirements
        final settingsState = settingsPresenter.currentUiState;

        return _HadithListView(
          presenter: presenter,
          uiState: uiState,
          chapter: chapter,
          section: section,
          settingsState: settingsState,
          bottomPadding: bottomPadding,
          topPadding: topPadding,
        );
      },
    );
  }
}

/// View widget that switches between vertical (ListView) and slide (PageView) modes
/// Shows ALL sections' hadiths for the chapter
class _HadithListView extends StatelessWidget {
  const _HadithListView({
    required this.presenter,
    required this.uiState,
    required this.chapter,
    this.section,
    required this.settingsState,
    required this.bottomPadding,
    required this.topPadding,
  });

  final HadithListPresenter presenter;
  final HadithListUiState uiState;
  final HadithChapterEntity chapter;
  final HadithSectionEntity? section;
  final dynamic settingsState;
  final double bottomPadding;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    // Check view mode from settings
    final bool isVerticalMode = settingsState.isVerticalViewMode;

    if (isVerticalMode) {
      return _buildVerticalListView(context);
    } else {
      return _buildSlidePageView(context);
    }
  }

  /// Build vertical ListView with draggable scrollbar (continuous scroll)
  Widget _buildVerticalListView(BuildContext context) {
    final bool useSectionPairs = uiState.hadithSectionPairs.isNotEmpty;
    final int itemCount = useSectionPairs
        ? uiState.hadithSectionPairs.length
        : uiState.hadiths.length;

    return HadithPositionedScrollBar(
      controller: presenter.hadithScrollController,
      showScrollBar: true,
      scrollAlignment: HadithScrollConstants.listScrollAlignment,
      listView: ScrollablePositionedList.builder(
        itemScrollController: presenter.hadithScrollController,
        itemPositionsListener: presenter.hadithItemPositionsListener,
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          if (useSectionPairs) {
            return _buildSectionPairItem(context, index);
          } else {
            return _buildHadithItem(context, index);
          }
        },
      ),
    );
  }

  /// Build slide PageView (one hadith per page with swipe)
  /// Uses SlideViewWithIndicator for consistent UI with Dua feature
  Widget _buildSlidePageView(BuildContext context) {
    final primaryColor = context.colors.primaryColor;
    final bool useSectionPairs = uiState.hadithSectionPairs.isNotEmpty;

    // Get current section name for header
    String getCurrentSectionName() {
      if (!useSectionPairs || uiState.hadithSectionPairs.isEmpty) {
        return chapter.title;
      }
      final currentIndex = uiState.currentSlideIndex.clamp(
        0,
        uiState.hadithSectionPairs.length - 1,
      );
      return uiState.hadithSectionPairs[currentIndex].$1.title;
    }

    return SlideViewWithIndicator<HadithDetailEntity>(
      config: SlideViewConfig(
        items: uiState.hadiths,
        pageController: presenter.pageController,
        bottomPadding: bottomPadding,
        topPadding: topPadding,
        headerLabel: context.l10n.chapter,
        headerLabelColor: primaryColor,
        subCategoryName: getCurrentSectionName(),
        currentSlideIndex: uiState.currentSlideIndex,
        showSliderOverlay: uiState.showSliderOverlay,
        currentlyViewedItem: uiState.currentlyViewedSliderHadith,
        primaryColor: primaryColor,
        getItemId: (hadith) => hadith.hadithId,
        getItemName: (hadith) => 'Hadith ${hadith.hadithId}',
        onSliderOverlayVisibilityChanged: presenter.setSliderOverlayVisibility,
        onCurrentlyViewedItemUpdate:
            presenter.updateCurrentlyViewedSliderHadith,
        // Critical: Update state when page changes to keep header in sync
        onPageChanged: presenter.onPageChanged,
        // Use custom header to match List View design
        customHeaderBuilder: useSectionPairs
            ? (currentIndex) {
                final clampedIndex = currentIndex.clamp(
                  0,
                  uiState.hadithSectionPairs.length - 1,
                );
                final section = uiState.hadithSectionPairs[clampedIndex].$1;
                return HadithSectionHeaderCard(
                  section: section,
                  translationFontSize: settingsState.translationFontSize,
                );
              }
            : null,
        itemBuilder: (context, hadith, index) {
          if (useSectionPairs) {
            // Don't show section header in slide view since SlideViewWithIndicator
            // already renders the header at the top
            return _buildSectionPairItem(
              context,
              index,
              showSectionHeader: false,
            );
          } else {
            return _buildHadithItem(context, index);
          }
        },
      ),
    );
  }

  Widget _buildSectionPairItem(
    BuildContext context,
    int index, {
    bool showSectionHeader = true,
  }) {
    final (sectionEntity, hadith) = uiState.hadithSectionPairs[index];

    // Check if this is the first hadith in its section
    final int? previousSectionId = index > 0
        ? uiState.hadithSectionPairs[index - 1].$1.sectionId
        : null;
    final bool isFirstInSection = previousSectionId != sectionEntity.sectionId;

    return _HadithSectionPairItem(
      section: sectionEntity,
      hadith: hadith,
      index: index,
      totalCount: uiState.hadithSectionPairs.length,
      settingsState: settingsState,
      isFirstInSection: isFirstInSection,
      showSectionHeader: showSectionHeader,
    );
  }

  Widget _buildHadithItem(BuildContext context, int index) {
    final HadithDetailEntity hadith = uiState.hadiths[index];
    return _HadithContentCardWrapper(
      hadith: hadith,
      index: index,
      totalCount: uiState.hadiths.length,
      settingsState: settingsState,
    );
  }
}

/// Wrapper widget for building a single hadith card using ContentCardBuilder
/// Wraps content in RepaintBoundary for screenshot capture functionality
class _HadithContentCardWrapper extends StatefulWidget {
  const _HadithContentCardWrapper({
    required this.hadith,
    required this.index,
    required this.totalCount,
    required this.settingsState,
  });

  final HadithDetailEntity hadith;
  final int index;
  final int totalCount;
  final dynamic settingsState;

  @override
  State<_HadithContentCardWrapper> createState() =>
      _HadithContentCardWrapperState();
}

class _HadithContentCardWrapperState extends State<_HadithContentCardWrapper> {
  // GlobalKey for capturing screenshot of this specific card
  final GlobalKey _screenshotKey = GlobalKey();

  late final HadithBookmarkRepository _bookmarkRepository =
      locate<HadithBookmarkRepository>();
  late final HadithPinRepository _pinRepository = locate<HadithPinRepository>();

  bool _isBookmarked = false;
  int _bookmarkFolderCount = 0;
  bool _isPinned = false;

  @override
  void initState() {
    super.initState();
    _refreshCollectionStatus();
  }

  Future<void> _refreshCollectionStatus() async {
    final String bookNameForStorage =
        widget.hadith.internalBookName ?? widget.hadith.bookName ?? '';
    final int chapterId = widget.hadith.chapterId;

    if (bookNameForStorage.isEmpty || chapterId == 0) {
      if (!mounted) return;
      setState(() {
        _isBookmarked = false;
        _bookmarkFolderCount = 0;
        _isPinned = false;
      });
      return;
    }

    final bookmarks = await _bookmarkRepository.getBookmarksForHadith(
      hadithId: widget.hadith.hadithId,
      bookName: bookNameForStorage,
      chapterId: chapterId,
    );

    final folders = await _pinRepository.getAllPinFolders();
    bool isPinned = false;
    for (final folder in folders) {
      if (await _pinRepository.isHadithPinned(
        hadithId: widget.hadith.hadithId,
        bookName: bookNameForStorage,
        chapterId: chapterId,
        folderId: folder.id,
      )) {
        isPinned = true;
        break;
      }
    }

    if (!mounted) return;
    setState(() {
      _isBookmarked = bookmarks.isNotEmpty;
      _bookmarkFolderCount = bookmarks.length;
      _isPinned = isPinned;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Create configuration object using settings
    final ContentCardConfig config = ContentCardConfig(
      itemId: widget.hadith.hadithId,
      showArabic: widget.settingsState.showArabic,
      showTranslation: true,
      showTransliteration: false,
      showNarrator: true,
      showReference: false,
      showTashkeel: widget.settingsState.showTashkeel,
      isBookmarked: _isBookmarked,
      isPinned: _isPinned,
      bookmarkCount: _bookmarkFolderCount,
      arabicFontSize: widget.settingsState.arabicFontSize,
      translationFontSize: widget.settingsState.translationFontSize,
    );

    // Build actions using unified interaction service with screenshot key
    final ContentCardActions actions =
        HadithContentActionService(
          config: HadithContentActionConfig(
            onBookmarkChanged: _refreshCollectionStatus,
            onPinChanged: _refreshCollectionStatus,
          ),
        ).buildActionsForHadithDetailEntity(
          context: context,
          hadith: widget.hadith,
          screenshotKey: _screenshotKey,
        );

    // Build card using builder service
    final Widget card = ContentCardBuilder.buildHadithDetailCard(
      context: context,
      hadith: widget.hadith,
      config: config,
      actions: actions,
    );

    // Add spacing between cards
    final bool isLast = widget.index == widget.totalCount - 1;

    // Wrap with RepaintBoundary for screenshot capture
    return RepaintBoundary(
      key: _screenshotKey,
      child: Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : tenPx),
        child: card,
      ),
    );
  }
}

/// Widget for displaying a hadith with its section header
/// Shows section card only for the first hadith in each section
class _HadithSectionPairItem extends StatelessWidget {
  const _HadithSectionPairItem({
    required this.section,
    required this.hadith,
    required this.index,
    required this.totalCount,
    required this.settingsState,
    required this.isFirstInSection,
    this.showSectionHeader = true,
  });

  final HadithSectionEntity section;
  final HadithDetailEntity hadith;
  final int index;
  final int totalCount;
  final dynamic settingsState;
  final bool isFirstInSection;

  /// Whether to show the section header card.
  /// Set to false in slide view mode since SlideViewWithIndicator already shows the header.
  final bool showSectionHeader;

  @override
  Widget build(BuildContext context) {
    final bool showSection =
        showSectionHeader && isFirstInSection && section.title.isNotEmpty;
    final bool isLast = index == totalCount - 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Card (only for first hadith in section)
        if (showSection)
          HadithSectionHeaderCard(
            section: section,
            translationFontSize: settingsState.translationFontSize,
          ),

        // Hadith Card
        if (!_isHadithPlaceholder(hadith))
          _HadithContentCardWrapper(
            hadith: hadith,
            index: index,
            totalCount: totalCount,
            settingsState: settingsState,
          )
        else
          SizedBox(height: isLast ? zeroPx : twelvePx),
      ],
    );
  }

  /// Check if hadith is just a placeholder (no content)
  bool _isHadithPlaceholder(HadithDetailEntity hadith) {
    return (hadith.content == null || hadith.content!.isEmpty) &&
        (hadith.arabicText == null || hadith.arabicText!.isEmpty);
  }
}
