import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_more_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/copy_scope_picker_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/schedule_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_interaction_service.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/dua_details_body.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/widgets/audio_player_widget.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/settings_items/theme/view_mode_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_reference_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/mixins/scroll_bar_visibility_mixin.dart';

/// Dua Details page showing list of duas for a specific subcategory
class DuaDetailsPage extends StatefulWidget {
  const DuaDetailsPage({
    super.key,
    required this.category,
    required this.subCategory,
    this.initialDuaId,
    this.dataSubCategoryId,
    this.contentType = DuaDetailsContentType.dua,
  });

  final CategoryEntity category;
  final SubcategoryEntity subCategory;
  final int? initialDuaId;
  final int? dataSubCategoryId;
  final DuaDetailsContentType contentType;

  @override
  State<DuaDetailsPage> createState() => _DuaDetailsPageState();
}

class _DuaDetailsPageState extends State<DuaDetailsPage>
    with ScrollBarVisibilityMixin {
  late final DuaDetailsPresenter _presenter;
  late final DuaInteractionService _interactionService;
  late final AudioPresenter _audioPresenter;
  bool _hasLoadedDuas = false;

  @override
  void initState() {
    super.initState();
    _presenter = locate<DuaDetailsPresenter>();
    _presenter.resetSettingsDrawer();
    _audioPresenter = locate<AudioPresenter>();
    _interactionService = DuaInteractionService(
      callbacks: DuaInteractionCallbacks(
        onShowCopyScopePicker: (context) =>
            CopyScopePickerBottomSheet.show(context),
        onShowBookmark: (context, duaId) => BookmarkBottomSheet.show(
          context: context,
          duaId: duaId,
          onDone: () {
            if (mounted) setState(() {});
          },
        ),
        onShowSchedule: (context, duaId) async {
          final schedulePresenter = locate<SchedulePresenter>();
          await ScheduleBottomSheet.show(
            context: context,
            presenter: schedulePresenter,
            duaId: duaId,
            onDone: () {
              if (mounted) setState(() {});
            },
          );
        },
        onShowMoreOptions: (context, dua, callbacks) {
          FlexiBottomSheet.show(
            context: context,
            title: context.l10n.options,
            backgroundColor: AppColor.white,
            useDynamicHeight: true,
            child: DuaMoreBottomsheet(
              onBookmark: callbacks.onBookmark,
              onSchedule: callbacks.onSchedule,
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
        onPlay: (context, dua) {
          // Show audio player UI
          _audioPresenter.showAudioPlayer();
        },
        onBookmarkChanged: () {
          // Refresh bookmark status when changed
          _presenter.refreshBookmarkStatus();
        },
      ),
    );

    // Initialize scroll bar visibility animation
    initScrollBarVisibility(_presenter.scrollController);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Load duas here instead of initState because we need context.l10n
    if (!_hasLoadedDuas) {
      _hasLoadedDuas = true;
      _loadDuas();
    }
  }

  Future<void> _loadDuas() async {
    // Get current language code from SettingsPresenter
    final settingsPresenter = locate<SettingsPresenter>();
    final language = settingsPresenter.currentUiState.selectedDuaLanguage;
    final languageCode = LanguageCodeService.toCode(language);

    // Load all duas for this category (not just subcategory)
    await _presenter.loadDuasByCategoryId(
      categoryId: widget.category.id,
      languageCode: languageCode,
      initialDuaId: widget.initialDuaId,
    );

    // Save last read position
    _saveLastRead();
  }

  void _saveLastRead() {
    final duas = _presenter.getFlatDuasList();
    if (duas.isEmpty) return;

    // Get the initial dua or the first dua
    final duaId = widget.initialDuaId;
    final dua = duaId != null
        ? duas.firstWhere((d) => d.id == duaId, orElse: () => duas.first)
        : duas.first;

    _presenter.saveLastRead(
      dua: dua,
      categoryName: widget.category.name,
      subcategoryName: widget.subCategory.name,
    );
  }

  @override
  void dispose() {
    disposeScrollBarVisibility();
    // Note: _presenter lifecycle is managed by GetX widget in PresentableWidgetBuilder
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use viewPadding for consistent behavior across all devices
    // viewPadding always reflects actual device safe areas regardless of ancestor widgets
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final double totalAppBarHeight = appBarHeight + statusBarHeight;

    return PresentableWidgetBuilder<DuaDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final DuaDetailsUiState uiState = _presenter.currentUiState;
        final ThemeData theme = Theme.of(context);

        return PresentableWidgetBuilder<AudioPresenter>(
          presenter: _audioPresenter,
          builder: () {
            final audioState = _audioPresenter.currentUiState;
            final bool showAudioPlayer = audioState.showAudioPlayer;

            return Scaffold(
              extendBody: true,
              extendBodyBehindAppBar: true,
              backgroundColor: theme.scaffoldBackgroundColor,
              body: Stack(
                children: [
                  // Main content
                  Positioned.fill(
                    child: BodyWithSlidingPanel(
                      isOpen: uiState.isSettingsOpen,
                      onClose: _presenter.toggleSettings,
                      body: DuaDetailsBody(
                        presenter: _presenter,
                        uiState: uiState,
                        interactionService: _interactionService,
                        subCategory: widget.subCategory,
                        useListData: true,
                        isAudioPlayerVisible: showAudioPlayer,
                      ),
                      panel: DynamicSettingsDrawer(
                        topPadding:
                            kToolbarHeight + tenPx + statusBarHeight,
                        sections: [
                          SettingsSection(
                            title: context.l10n.generalSettings,
                            icon: SvgPath.icSetting2,
                            items: const [
                              ShowArabicItem(),
                              ShowTranslationItem(),
                              ShowReferenceItem(),
                              // KeepScreenOnItem(),
                              // AppLanguageItem(),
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
                            items: const [ViewModeItem()],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Animated AppBar
                  ValueListenableBuilder<double>(
                    valueListenable: barVisibilityNotifier,
                    builder:
                        (
                          BuildContext context,
                          double visibility,
                          Widget? child,
                        ) {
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
                      title: widget.category.name,
                      centerTitle: true,
                      actions: [
                        Padding(
                          padding: const EdgeInsets.only(right: eightPx),
                          child: IconButton(
                            icon: SvgImage(
                              SvgPath.icSettingsDeactive,
                              color: AppColor.black,
                            ),
                            tooltip: 'Settings',
                            onPressed: _presenter.toggleSettings,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Audio Player at bottom
                  if (showAudioPlayer)
                    Positioned(
                      left: zeroPx,
                      right: zeroPx,
                      bottom: zeroPx,
                      child: AudioPlayerWidget(audioPresenter: _audioPresenter),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
