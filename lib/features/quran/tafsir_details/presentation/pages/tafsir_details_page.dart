import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/tafsir_details_presenter.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/tafsir_details_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/add_tafsir_sources_page.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/ayah_page_widget.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/create_note_bottom_sheet.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_body_widget.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_content_section_widget.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_speed_dial.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_tab_bar_content_widget.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/shared/components/sliding_panel/sliding_panel_export.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/mixins/scroll_bar_visibility_mixin.dart';

/// Tafsir Details page displaying the explanation of an Ayah
///
/// Features:
/// - PageView for navigating between ayahs
/// - TabBar for multiple tafsir sources
/// - Speed Dial with Copy, Share, Note actions
/// - Settings panel for font customization
/// - Smooth scroll-based AppBar visibility animation
class TafsirDetailsPage extends StatefulWidget {
  const TafsirDetailsPage({
    super.key,
    required this.ayah,
    required this.allAyahsInSurah,
  });

  final AyahEntity ayah;
  final List<AyahEntity> allAyahsInSurah;

  @override
  State<TafsirDetailsPage> createState() => _TafsirDetailsPageState();
}

class _TafsirDetailsPageState extends State<TafsirDetailsPage>
    with TickerProviderStateMixin, ScrollBarVisibilityMixin {
  late PageController _pageController;
  TabController? _tabController;
  late TafsirDetailsPresenter _presenter;
  bool _isInitialized = false;

  /// GlobalKeys for each tab to enable scroll-to-center functionality
  final Map<int, GlobalKey> _tabKeys = {};

  @override
  void initState() {
    super.initState();
    // Initialize presenter
    _presenter = TafsirDetailsPresenter();

    // Initialize page controller with initial ayah index
    final int initialIndex = widget.allAyahsInSurah.indexWhere(
      (ayah) => ayah.id == widget.ayah.id,
    );
    _pageController = PageController(
      initialPage: initialIndex >= 0 ? initialIndex : 0,
    );
  }

  @override
  void dispose() {
    disposeScrollBarVisibility();
    _pageController.dispose();
    _tabController?.dispose();
    super.dispose();
  }

  /// Initialize or reinitialize tab controller
  void _initializeTabController() {
    // Always add +1 for the "Add More" tab (always visible)
    final int tabCount = _presenter.tafsirSources.length + 1;

    final oldController = _tabController;
    _tabController = TabController(
      length: tabCount,
      vsync: this,
      initialIndex: _presenter.tafsirSources.isEmpty
          ? 0
          : _presenter.currentUiState.selectedTabIndex.clamp(
              0,
              _presenter.tafsirSources.length - 1,
            ),
    );
    _isInitialized = true;

    // Dispose old controller after creating new one
    // Use post-frame callback to avoid disposing while still in use
    if (oldController != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        oldController.dispose();
      });
    }
  }

  /// Scroll the tab bar to center the selected tab using GlobalKey
  void _scrollTabToCenter(int index) {
    // Use post frame callback to ensure layout is complete
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final GlobalKey? tabKey = _tabKeys[index];
      if (tabKey?.currentContext == null) return;

      // Use Scrollable.ensureVisible to scroll the tab into view
      // alignment: 0.5 centers the widget in the viewport
      Scrollable.ensureVisible(
        tabKey!.currentContext!,
        alignment: 0.5, // Center alignment
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  /// Handle navigation to Add Tafsir Sources page
  Future<void> _navigateToAddTafsirSources() async {
    if (!mounted) return;

    // Navigate to Add Tafsir Sources page and wait for result
    final dynamic result = await Navigator.push(
      context,
      MaterialPageRoute<dynamic>(
        builder: (context) => const AddTafsirSourcesPage(),
      ),
    );

    // Handle returned selection data
    if (result != null && result is List<TafsirSourceModel> && mounted) {
      _presenter.updateTafsirSources(result);
      // Reinitialize tab controller with new sources
      _initializeTabController();
    }

    // Reset tab to previous selection after navigation intent
    if (mounted &&
        _tabController != null &&
        _presenter.tafsirSources.isNotEmpty) {
      final int validIndex = _presenter.currentUiState.selectedTabIndex.clamp(
        0,
        _presenter.tafsirSources.length - 1,
      );
      _tabController!.animateTo(validIndex);
    }
  }

  /// Handle copy tafsir action
  void _handleCopy() {
    _presenter.copyTafsirText(context);
  }

  /// Handle share tafsir action
  void _handleShare() {
    _presenter.shareTafsirText(context);
  }

  /// Handle create note action
  void _handleCreateNote() {
    _presenter.closeSpeedDial();

    final currentAyah = _presenter.currentAyah;
    final existingNote = _presenter.currentUiState.currentAyahNote;

    CreateNoteBottomSheet.show(
      context: context,
      initialTitle: existingNote?.title,
      initialContent: existingNote?.content,
      initialColor: existingNote?.color,
      isEditing: existingNote != null,
      onSave: (String title, String content, Color color) {
        _presenter.saveNote(
          surahNumber: currentAyah.surahNumber,
          ayahNumber: currentAyah.ayahNumber,
          title: title,
          content: content,
          color: color,
        );
      },
      onDelete: existingNote != null
          ? () => _presenter.deleteNote(
              currentAyah.surahNumber,
              currentAyah.ayahNumber,
            )
          : null,
    );
  }

  /// Handle tab tap event
  void _handleTabTap(int index) {
    _presenter.onTabChanged(index, context: context);
    // Auto-scroll to center the selected tab
    _scrollTabToCenter(index);
  }

  /// Handle close tab event
  void _handleCloseTab(int index) {
    _presenter.closeTab(index);
    _initializeTabController();
  }

  /// Handle page change event
  void _handlePageChanged(int index) {
    // Update presenter state
    _presenter.onPageChanged(index);

    // Switch scroll controller for scroll bar visibility animation
    final ScrollController newController =
        _presenter.getScrollControllerForPage(index);
    switchScrollController(newController);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    // Use viewPadding for consistent behavior across all devices
    // viewPadding always reflects actual device safe areas regardless of ancestor widgets
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final double totalAppBarHeight = appBarHeight + statusBarHeight;

    return PresentableWidgetBuilder<TafsirDetailsPresenter>(
      presenter: _presenter,
      onInit: () {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await _presenter.initialize(
            selectedAyah: widget.ayah,
            allAyahsInSurah: widget.allAyahsInSurah,
          );
          // Initialize tab controller after presenter initialization
          if (mounted && !_isInitialized) {
            _initializeTabController();
          }
          // Initialize scroll bar visibility with the current scroll controller
          if (mounted && _presenter.currentScrollController != null) {
            initScrollBarVisibility(_presenter.currentScrollController!);
          }
        });
      },
      builder: () {
        final TafsirDetailsUiState uiState = _presenter.currentUiState;
        final AppThemeColor themeColor = context.colors;

        return GestureDetector(
          // Close speed dial when tapping outside
          onTap: () {
            if (uiState.isSpeedDialOpen) {
              _presenter.closeSpeedDial();
            }
          },
          child: Scaffold(
            extendBody: true,
            extendBodyBehindAppBar: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            // Speed Dial FAB with Copy, Share, Note actions
            floatingActionButton: Padding(
              padding: const EdgeInsets.only(bottom: twentyPx),
              child: TafsirSpeedDial(
                isOpen: uiState.isSpeedDialOpen,
                onToggle: _presenter.toggleSpeedDial,
                onCopyTap: _handleCopy,
                onShareTap: _handleShare,
                onNoteTap: _handleCreateNote,
                noteCount: uiState.currentAyahNotesCount,
                maxNotes: TafsirDetailsUiState.maxNotesPerAyah,
              ),
            ),
            body: Stack(
              children: [
                // Main content
                Positioned.fill(
                  child: BodyWithSlidingPanel(
                    isOpen: uiState.isSettingsOpen,
                    onClose: _presenter.toggleSettings,
                    body: TafsirBodyWidget(
                      ayahs: _presenter.ayahs,
                      pageController: _pageController,
                      isSettingsOpen: uiState.isSettingsOpen,
                      onPageChanged: _handlePageChanged,
                      l10n: l10n,
                      itemBuilder: (context, index) {
                        final AyahEntity ayah = _presenter.ayahs[index];
                        return AyahPageWidget(
                          ayah: ayah,
                          scrollController:
                              _presenter.getScrollControllerForPage(index),
                          isSettingsOpen: uiState.isSettingsOpen,
                          isAyahExpanded: uiState.isAyahExpanded,
                          currentAyahNote: uiState.currentAyahNote,
                          onToggleAyahExpansion: _presenter.toggleAyahExpansion,
                          onEditNote: () => _presenter.onEditNote(context),
                          onDeleteNote: () => _presenter.onDeleteNote(context),
                          tabBarContent: TafsirTabBarContentWidget(
                            tabController: _tabController,
                            tafsirSources: _presenter.tafsirSources,
                            selectedTabIndex: uiState.selectedTabIndex,
                            canRemoveTafsir: uiState.canRemoveTafsir,
                            tabKeys: _tabKeys,
                            l10n: l10n,
                            onNavigateToAddTafsirSources:
                                _navigateToAddTafsirSources,
                            onTabTap: _handleTabTap,
                            onCloseTab: _handleCloseTab,
                          ),
                          tafsirContent: TafsirContentSectionWidget(
                            ayah: ayah,
                            selectedTabIndex: uiState.selectedTabIndex,
                            tafsirSources: _presenter.tafsirSources,
                            getTafsirText: _presenter.getTafsirText,
                            isLoading: uiState.isTafsirLoading,
                            errorMessage: uiState.tafsirError,
                            onNavigateToAddTafsirSources:
                                _navigateToAddTafsirSources,
                          ),
                        );
                      },
                    ),
                    panel: DynamicSettingsDrawer(
                      topPadding: kToolbarHeight + sixteenPx + statusBarHeight,
                      sections: [
                        SettingsSection(
                          title: l10n.fontSettings,
                          icon: SvgPath.icFont,
                          initiallyExpanded: true,
                          items: const [
                            ArabicFontSizeItem(),
                            TranslationFontSizeItem(),
                            TafsirFontSizeItem(),
                            ArabicFontItem(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Animated AppBar
                ValueListenableBuilder<double>(
                  valueListenable: barVisibilityNotifier,
                  builder:
                      (BuildContext context, double visibility, Widget? child) {
                    return Positioned(
                      top: zeroPx,
                      left: zeroPx,
                      right: zeroPx,
                      child: Transform.translate(
                        offset: Offset(
                          zeroPx,
                          -totalAppBarHeight * (1 - visibility),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: CustomAppBar(
                    title: l10n.tafsir,
                    centerTitle: false,
                    isRoot: false,
                    actions: [
                      IconButton(
                        icon: SvgImage(
                          SvgPath.icSettingsDeactive,
                          color: themeColor.textPrimaryColor,
                        ),
                        onPressed: _presenter.toggleSettings,
                      ),
                      gapW8,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
