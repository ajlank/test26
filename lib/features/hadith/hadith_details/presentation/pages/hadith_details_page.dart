import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/shared/components/sliding_panel/sliding_panel_export.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/mixins/scroll_bar_visibility_mixin.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_ui_state.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_content_action_service.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hadith_details_body.dart';

/// Hadith Details page showing list of hadiths for a specific subcategory
///
/// NOTE: This page uses the old data model (Category → SubCategory → HadithEntity).
/// For the new data model (Book → Chapter → Section → HadithDetailEntity), use HadithListPage.
/// These pages serve similar purposes but work with different entity structures.
/// Future: Migrate to unified data model and consolidate with HadithListPage.
///
/// Features smooth scroll-based AppBar visibility animation.
/// Following MVP architecture with GetX state management.
/// Uses component library, builder service, and caching for optimal performance.
class HadithDetailsPage extends StatefulWidget {
  const HadithDetailsPage({
    super.key,
    required this.category,
    required this.subCategory,
    this.initialHadithId,
    this.dataSubCategoryId,
    this.contentType = HadithDetailsContentType.hadith,
    required String hadithTitle,
  });

  final CategoryEntity category;
  final SubCategoryModel subCategory;
  final int? initialHadithId;
  final int? dataSubCategoryId;
  final HadithDetailsContentType contentType;

  @override
  State<HadithDetailsPage> createState() => _HadithDetailsPageState();
}

class _HadithDetailsPageState extends State<HadithDetailsPage>
    with ScrollBarVisibilityMixin {
  late final HadithDetailsPresenter _presenter;
  late final HadithContentActionService _interactionService;

  // Override appBarHeight to match CustomAppBar height with subtitle (64px)
  // Default mixin uses kToolbarHeight + fivePx = 61px which doesn't match
  @override
  double get appBarHeight => 64.0;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HadithDetailsPresenter>();
    _presenter.init(
      category: widget.category,
      subCategory: widget.subCategory,
      initialHadithId: widget.initialHadithId,
      dataSubCategoryId: widget.dataSubCategoryId,
    );
    // Unified interaction service for handling card actions
    _interactionService = const HadithContentActionService();

    initScrollBarVisibility(_presenter.scrollController);
  }

  @override
  void dispose() {
    disposeScrollBarVisibility();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use viewPadding for consistent behavior across all devices
    // viewPadding always reflects actual device safe areas regardless of ancestor widgets
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final double totalAppBarHeight = appBarHeight + statusBarHeight;

    return PresentableWidgetBuilder<HadithDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final HadithDetailsUiState uiState = _presenter.currentUiState;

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
                  body: HadithDetailsBody(
                    presenter: _presenter,
                    uiState: uiState,
                    interactionService: _interactionService,
                    subCategory: _presenter.subCategory,
                  ),
                  panel: DynamicSettingsDrawer(
                    // Use 64.0 to match CustomAppBar height with subtitle for consistent spacing
                    topPadding: 64.0 + tenPx + statusBarHeight,
                    sections: [
                      SettingsSection(
                        title: context.l10n.viewSettings,
                        icon: SvgPath.icViews,
                        items: const [
                          HadithLanguageItem(),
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
                        items: const [ThemeModeItem(), ViewModeItem()],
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
                  title: widget.category.name,
                  subTitle: _presenter.subCategory.name,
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
