import 'package:flutter/material.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/pages/dua_details_page.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/presenter/dua_home_presenter.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/presenter/dua_home_ui_state.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/features/dua/dua_sub_category/presentation/pages/dua_sub_category_page.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/pages/ruqyah_sub_category_page.dart';
import 'package:one_ummah/features/dua/schedule/presentation/pages/schedule_page.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/pages/dua_bookmark_page.dart';
import 'package:one_ummah/features/dua/dua_info/presentation/pages/dua_info_list_page.dart';
import 'package:one_ummah/shared/widgets/dua/category_list_widget.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/app_bars/dua_language_switcher.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/floating_last_read_widget.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/widgets/dua_home_shimmer.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';

class DuaHomePage extends StatefulWidget {
  const DuaHomePage({super.key});

  @override
  State<DuaHomePage> createState() => _DuaHomePageState();
}

class _DuaHomePageState extends State<DuaHomePage> {
  @override
  void dispose() {
    dislocate<DuaHomePresenter>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DuaHomePresenter presenter = locate<DuaHomePresenter>();
    final AppThemeColor contextColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<DuaHomePresenter>(
      presenter: presenter,
      builder: () {
        final DuaHomeUiState uiState = presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: l10n.duaAndRuqyah,
            actions: const [DuaLanguageSwitcher()],
          ),
          body: uiState.isLoading
              ? const DuaHomeShimmer()
              : Stack(
                  children: [
                    NestedScrollView(
                      headerSliverBuilder: (context, innerBoxIsScrolled) {
                        return [
                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                gapH10,
                                Padding(
                                  padding: paddingH12,
                                  child: PromoBannerCard(
                                    title: l10n.learnDuaRuqyahDaily,
                                    subtitle: l10n.learnDuaRuqyahDailySubtitle,
                                    leadingIconPath: SvgPath.iconBook,
                                    trailingIconPath: SvgPath.iconDoubleBook,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: twelvePx,
                                    right: twelvePx,
                                    top: tenPx,
                                    bottom: fivePx,
                                  ),
                                  child: QuickActionGrid(
                                    cards: [
                                      QuickAccessCardData(
                                        iconPath: SvgPath.iconJump2,
                                        title: l10n.duaInfo,
                                        onTap: () {
                                          context.navigatorPush(
                                            const DuaInfoListPage(),
                                          );
                                        },
                                      ),
                                      QuickAccessCardData(
                                        iconPath: SvgPath.iconDaily2,
                                        title: l10n.duaSchedule,
                                        onTap: () {
                                          context.navigatorPush(
                                            const SchedulePage(),
                                          );
                                        },
                                      ),
                                      QuickAccessCardData(
                                        iconPath: SvgPath.iconCollection,
                                        title: l10n.bookmark,
                                        onTap: () {
                                          context.navigatorPush(
                                            const DuaBookmarkPage(),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: StickyTabBarDelegate(
                              backgroundColor: Theme.of(
                                context,
                              ).scaffoldBackgroundColor,
                              padding: const EdgeInsets.symmetric(
                                horizontal: twelvePx,
                                vertical: fivePx,
                              ),
                              child: CustomTabBar(
                                tabController: presenter.tabController,
                                backgroundColor: contextColor.cardBgColor,
                                border: Border.all(
                                  color: contextColor.primaryColor10,
                                ),
                                unselectedLabelColor:
                                    contextColor.textPrimaryColor,
                                selectedColor: contextColor.primaryColor10,
                                labelColor: contextColor.primaryColor,
                                selectedFontSize: context.titleMediumFontSize,
                                selectedFontWeight: FontWeight.w600,
                                unselectedFontSize: context.titleMediumFontSize,
                                unselectedFontWeight: FontWeight.w500,
                                tabs: [
                                  Tab(text: l10n.dua),
                                  Tab(text: l10n.ruqyah),
                                ],
                              ),
                            ),
                          ),
                        ];
                      },
                      body: TabBarView(
                        controller: presenter.tabController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: CategoryListWidget(
                                  duaCategories: uiState.duaCategories,
                                  onCategoryTap: (category) {
                                    context
                                        .navigatorPush(
                                          DuaSubCategoryPage(
                                            category: category,
                                          ),
                                        )
                                        .then(
                                          (_) => presenter.refreshLastRead(),
                                        );
                                  },
                                ),
                              ),
                            ],
                          ),
                          CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: CategoryListWidget(
                                  ruqyahCategories: uiState.ruqyahCategories,
                                  onCategoryTap: (category) {
                                    context
                                        .navigatorPush(
                                          RuqyahSubCategoryPage(
                                            category: category,
                                          ),
                                        )
                                        .then(
                                          (_) => presenter.refreshLastRead(),
                                        );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Floating last read widget
                    if (presenter.showLastRead)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: SafeArea(
                          top: false,
                          child: FloatingLastReadWidget(
                            title: l10n.lastRead,
                            subtitle: uiState.lastRead!.duaTitle,
                            onTap: () =>
                                _navigateToLastRead(context, presenter),
                            onDismiss: presenter.dismissLastRead,
                          ),
                        ),
                      ),
                  ],
                ),
        );
      },
    );
  }

  void _navigateToLastRead(BuildContext context, DuaHomePresenter presenter) {
    final lastRead = presenter.currentUiState.lastRead;
    if (lastRead == null) return;

    // Use existing category if available, or create a minimal one from lastRead data
    final category =
        presenter.getCategoryById(lastRead.categoryId) ??
        CategoryEntity(id: lastRead.categoryId, name: lastRead.categoryName);

    // Use existing subcategory if available, or create a minimal one from lastRead data
    // Note: presenter.getSubcategoryById might return null if subcategories are not loaded
    final subcategory =
        presenter.getSubcategoryById(
          lastRead.categoryId,
          lastRead.subcategoryId,
        ) ??
        SubcategoryEntity(
          id: lastRead.subcategoryId,
          name: lastRead.subcategoryName,
          categoryId: lastRead.categoryId,
        );

    context
        .navigatorPush(
          DuaDetailsPage(
            category: category,
            subCategory: subcategory,
            initialDuaId: lastRead.duaId,
          ),
        )
        .then((_) => presenter.refreshLastRead());
  }
}
