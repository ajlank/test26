import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/masayel/masayel_details/presentation/pages/masayel_details_page.dart';
import 'package:one_ummah/features/masayel/masayel_home/presentation/presenter/masayel_home_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/masayel/bookmarked_masayel_list_widget.dart';
import 'package:one_ummah/shared/widgets/masayel/masayel_category_list_widget.dart';
import 'package:one_ummah/shared/widgets/masayel/masayel_list_widget.dart';

/// Home page for Masayel feature
class MasayelHomePage extends StatefulWidget {
  const MasayelHomePage({super.key});

  @override
  State<MasayelHomePage> createState() => _MasayelHomePageState();
}

class _MasayelHomePageState extends State<MasayelHomePage> {
  late final TextEditingController _searchController;
  late final MasayelHomePresenter _presenter;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _presenter = locate<MasayelHomePresenter>();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Cache expensive context lookups once at build method entry
    final AppThemeColor contextColor = context.colors;
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = Theme.of(context);

    return PresentableWidgetBuilder<MasayelHomePresenter>(
      presenter: _presenter,
      builder: () {
        return Scaffold(
          appBar: CustomAppBar(title: l10n.masayel),
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                // Sticky tab bar - positioned first
                SliverPersistentHeader(
                  pinned: true,
                  delegate: StickyTabBarDelegate(
                    backgroundColor: theme.scaffoldBackgroundColor,
                    height: ninetyThreePx,
                    child: AnimatedBuilder(
                      animation: _presenter.tabController,
                      builder: (context, child) {
                        return CustomTabBar(
                          borderRadius: 10,
                          tabController: _presenter.tabController,
                          height: seventyFivePx,
                          backgroundColor: contextColor.cardBgColor,
                          border: Border.all(
                            color: contextColor.primaryColor10,
                          ),
                          indicatorPadding: const EdgeInsets.all(threePx),
                          indicatorBorderRadius: 10,
                          unselectedLabelColor: contextColor.textPrimaryColor,
                          selectedColor: contextColor.primaryColor10,
                          labelColor: contextColor.primaryColor,
                          selectedFontSize: fourteenPx,
                          unselectedFontSize: fourteenPx,
                          tabs: [
                            Tab(
                              icon: SvgImage(
                                SvgPath.icAllMasayel,
                                width: sixteenPx,
                                height: sixteenPx,
                                color: _presenter.tabController.index == 0
                                    ? contextColor.primaryColor
                                    : contextColor.textPrimaryColor,
                              ),
                              text: l10n.allMasayel,
                            ),
                            Tab(
                              icon: SvgImage(
                                SvgPath.icBook3,
                                width: sixteenPx,
                                height: sixteenPx,
                                color: _presenter.tabController.index == 1
                                    ? contextColor.primaryColor
                                    : contextColor.textPrimaryColor,
                              ),
                              text: l10n.subjectwise,
                            ),
                            Tab(
                              icon: Icon(
                                Icons.bookmark_outline,
                                size: twentyPx,
                              ),
                              text: l10n.bookmark,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                // Search bar - positioned below tab bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: fourteenPx,
                      right: fourteenPx,
                      bottom: twelvePx,
                    ),
                    child: UserInputField(
                      textEditingController: _searchController,
                      hintText: l10n.searchMasayel,
                      prefixIconPath: SvgPath.icSearch,
                      suffixIconPath: SvgPath.icMod,
                      borderColor: contextColor.primaryColor10,
                      keyboardType: TextInputType.text,
                      showSuffixIcon: true,
                      onTapSuffixIcon: () {
                        // TODO: Implement suffix icon functionality
                      },
                      // onChanged: (value) => _presenter.onSearchChanged(value), // Disabled search functionality
                      borderWidth: onePx,
                      fillColor: contextColor.cardBgColor,
                    ),
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: _presenter.tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                // Tab 1: All Masayel
                MasayelListWidget(
                  masayelList: _presenter.currentUiState.masayelList,
                  onMasayelTap: (masayel) {
                    context.navigatorPush(MasayelDetailsPage(masayel: masayel));
                  },
                ),
                // Tab 2: Subjectwise
                MasayelCategoryListWidget(
                  categories: _presenter.currentUiState.categories,
                  onCategoryTap: (category) {
                    // TODO: Navigate to category masayel list page
                    // This should show a list of masayel for the selected category
                  },
                ),
                // Tab 3: Bookmark
                BookmarkedMasayelListWidget(
                  bookmarkedMasayel:
                      _presenter.currentUiState.bookmarkedMasayel,
                  onBookmarkTap: (bookmark) {
                    // TODO: Navigate to bookmarked masayel page
                    // This should show a list of bookmarked masayel for the selected subject
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
