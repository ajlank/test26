import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_more_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/copy_scope_picker_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_ui_state.dart';
import 'package:one_ummah/features/dua/ruqyah_details/domain/services/ruqyah_interaction_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_ui_state.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_reference_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Page for displaying instant ruqyah topics
/// Used for category 2 (instant ruqyah) in dua-flutter-v4
class InstantRuqyahTopicsPage extends StatefulWidget {
  const InstantRuqyahTopicsPage({
    super.key,
    required this.subcategory,
    this.initialTopicId,
  });

  final RuqyahSubcategoryEntity subcategory;
  final int? initialTopicId;

  @override
  State<InstantRuqyahTopicsPage> createState() =>
      _InstantRuqyahTopicsPageState();
}

class _InstantRuqyahTopicsPageState extends State<InstantRuqyahTopicsPage> {
  late final RuqyahDetailsPresenter _presenter;
  late final RuqyahInteractionService _interactionService;
  late final ItemScrollController _itemScrollController;
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  bool _hasLoadedData = false;

  @override
  void initState() {
    super.initState();
    _presenter = locate<RuqyahDetailsPresenter>();
    _itemScrollController = ItemScrollController();

    // Initialize interaction service for action buttons
    _interactionService = RuqyahInteractionService(
      callbacks: RuqyahInteractionCallbacks(
        onShowCopyScopePicker: (context) =>
            CopyScopePickerBottomSheet.show(context),
        onShowBookmark: (context, itemId) => BookmarkBottomSheet.show(
          context: context,
          duaId: itemId,
          onDone: () {
            if (mounted) setState(() {});
          },
        ),
        onShowMoreOptions: (context, dua, itemId, callbacks) {
          FlexiBottomSheet.show(
            context: context,
            title: context.l10n.options,
            backgroundColor: AppColor.white,
            useDynamicHeight: true,
            child: DuaMoreBottomsheet(
              onBookmark: callbacks.onBookmark,
              showSchedule: false,
              onCopyFull: callbacks.onCopyFull,
              onCopyTranslation: callbacks.onCopyTranslation,
              onCopyArabic: callbacks.onCopyArabic,
              onShareScreenshot: callbacks.onShareScreenshot,
              onShare: callbacks.onShare,
              onReport: callbacks.onReport,
              showCopyArabic: callbacks.showCopyArabic,
            ),
          );
        },
        onBookmarkChanged: () {
          if (mounted) setState(() {});
        },
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedData) {
      _hasLoadedData = true;
      _loadData();
    }
  }

  Future<void> _loadData() async {
    final settingsPresenter = locate<SettingsPresenter>();
    final language = settingsPresenter.currentUiState.selectedDuaLanguage;
    final languageCode = LanguageCodeService.toCode(language);

    await _presenter.loadInstantsForSubcategory(
      subcategoryId: widget.subcategory.id,
      languageCode: languageCode,
    );
  }

  @override
  void dispose() {
    dislocate<RuqyahDetailsPresenter>();
    super.dispose();
  }

  List<RuqyahInstantEntity> _getFilteredInstants(
    List<RuqyahInstantEntity> instants,
  ) {
    if (widget.initialTopicId == null) return instants;
    return instants.where((i) => i.topicId == widget.initialTopicId).toList();
  }

  String _getTopicTitle() {
    final subcategoryName = _getLocalizedSubcategoryName();
    if (widget.initialTopicId == null) return subcategoryName;
    final topicName = _presenter.currentUiState.instants
        .firstWhere(
          (i) => i.topicId == widget.initialTopicId,
          orElse: () => const RuqyahInstantEntity(id: 0, name: ''),
        )
        .topicName;
    return topicName ?? subcategoryName;
  }

  /// Get localized name for instant ruqyah subcategories (IDs 12, 13, 14)
  /// Uses Dua language setting (not app locale)
  String _getLocalizedSubcategoryName() {
    final isBengali =
        locate<SettingsPresenter>().currentUiState.selectedDuaLanguage ==
        'Bengali';
    switch (widget.subcategory.id) {
      case 12:
        return isBengali ? 'সংক্ষিপ্ত রুকিয়াহ' : 'Brief Ruqyah';
      case 13:
        return isBengali ? 'মধ্যম পর্যায়ের রুকিয়াহ' : 'Medium Ruqyah';
      case 14:
        return isBengali ? 'দীর্ঘ রুকিয়াহ' : 'Long Ruqyah';
      default:
        return widget.subcategory.name;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;

    return PresentableWidgetBuilder<RuqyahDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final RuqyahDetailsUiState uiState = _presenter.currentUiState;
        final ThemeData theme = Theme.of(context);

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Stack(
            children: [
              // Main content
              Positioned.fill(
                child: BodyWithSlidingPanel(
                  isOpen: uiState.isSettingsOpen,
                  onClose: _presenter.toggleSettings,
                  body: _buildBody(context, uiState),
                  panel: DynamicSettingsDrawer(
                    topPadding: kToolbarHeight + sixteenPx + statusBarHeight,
                    sections: [
                      SettingsSection(
                        title: 'General Settings',
                        icon: SvgPath.icSetting2,
                        items: const [
                          ShowArabicItem(),
                          ShowTranslationItem(),
                          ShowReferenceItem(),
                          // KeepScreenOnItem(),
                        ],
                      ),
                      SettingsSection(
                        title: 'Font Settings',
                        icon: SvgPath.icFont,
                        items: const [
                          ArabicFontSizeItem(),
                          TranslationFontSizeItem(),
                          ArabicFontItem(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // AppBar
              Positioned(
                top: zeroPx,
                left: zeroPx,
                right: zeroPx,
                child: CustomAppBar(
                  title: _getTopicTitle(),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: eightPx),
                      child: IconButton(
                        icon: SvgImage(
                          SvgPath.icSetting,
                          color: themeColor.textPrimaryColor,
                        ),
                        tooltip: 'Settings',
                        onPressed: _presenter.toggleSettings,
                      ),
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

  Widget _buildBody(BuildContext context, RuqyahDetailsUiState uiState) {
    final mediaQuery = MediaQuery.of(context);
    final topPadding = kToolbarHeight + sixteenPx + mediaQuery.padding.top;
    final bottomPadding = thirtyTwoPx + mediaQuery.padding.bottom;
    final locale = AppLocalizations.of(context)!;

    // Loading state
    if (uiState.isLoading) {
      return _buildLoadingState(topPadding, bottomPadding);
    }

    // Filter instants by topic if initialTopicId is provided
    final filteredInstants = _getFilteredInstants(uiState.instants);

    // Empty state
    if (filteredInstants.isEmpty) {
      return Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: CustomizableFeedbackWidget(
          svgPath: SvgPath.icSearch,
          messageTitle: locale.noResultsFoundTitle,
          messageDescription: locale.noResultsFound,
        ),
      );
    }

    // Get SettingsPresenter to read font settings
    final SettingsPresenter settingsPresenter = locate<SettingsPresenter>();

    // Wrap in PresentableWidgetBuilder to react to settings changes
    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: settingsPresenter,
      builder: () {
        final SettingsUiState settingsState = settingsPresenter.currentUiState;

        // Content list with scrollbar
        final listView = ScrollablePositionedList.builder(
          padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
          itemScrollController: _itemScrollController,
          itemPositionsListener: _itemPositionsListener,
          physics: const ClampingScrollPhysics(),
          itemCount: filteredInstants.length,
          itemBuilder: (context, index) {
            final instant = filteredInstants[index];
            return _buildRuqyahCard(
              context,
              instant,
              index,
              filteredInstants.length,
              settingsState,
            );
          },
        );

        return DuaPositionedScrollBar(
          listView: listView,
          controller: _itemScrollController,
          showScrollBar: true,
        );
      },
    );
  }

  /// Build a ruqyah card using ContentCardBuilder (same as dua v4)
  Widget _buildRuqyahCard(
    BuildContext context,
    RuqyahInstantEntity instant,
    int index,
    int totalCount,
    SettingsUiState settingsState,
  ) {
    // Convert RuqyahInstantEntity to DuaEntity for ContentCardBuilder
    final dua = DuaEntity(
      id: instant.id,
      name: instant.name.isNotEmpty ? instant.name : (instant.topicName ?? ''),
      topNote: instant.content,
      arabicText: instant.arabicText,
      transliteration: instant.transliteration,
      translation: instant.translation,
      reference: instant.reference,
      note: null,
      categoryId: instant.categoryId ?? 0,
      subcategoryId: instant.subcategoryId ?? 0,
    );

    // TODO: Add bookmark tracking to RuqyahDetailsPresenter
    // For now, use default values - bookmark button will still be functional
    const bool isBookmarked = false;
    const int bookmarkCount = 0;

    // Read settings from SettingsPresenter
    final config = ContentCardConfig(
      itemId: dua.id,
      showArabic: settingsState.showArabic,
      showTranslation: settingsState.showTranslation,
      showTransliteration: true,
      showReference: settingsState.showReference,
      isBookmarked: isBookmarked,
      bookmarkCount: bookmarkCount,
      isCurrent: false,
      arabicFontSize: settingsState.arabicFontSize,
      translationFontSize: settingsState.translationFontSize,
    );

    // Build actions using interaction service
    final actions = _interactionService.buildActions(
      context: context,
      instant: instant,
    );

    final card = ContentCardBuilder.buildDuaCard(
      context: context,
      dua: dua,
      config: config,
      actions: actions,
      showActions: true, // Enable action buttons
    );

    final bool isLast = index == totalCount - 1;
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : sixteenPx),
      child: card,
    );
  }

  Widget _buildLoadingState(double topPadding, double bottomPadding) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
      child: Skeletonizer(
        child: ListView.builder(
          padding: paddingH12,
          itemCount: 5,
          itemBuilder: (context, index) {
            return Container(
              margin: paddingBottom16,
              padding: padding16,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: radius12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: sixtyPx,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius8,
                    ),
                  ),
                  gapH12,
                  Container(
                    height: twentyPx,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius4,
                    ),
                  ),
                  gapH8,
                  Container(
                    height: sixteenPx,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: radius4,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
