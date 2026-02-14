import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/features/test_dua_page/test_ruqyah_page/presentation/pages/test_ruqyah_page.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_page/presentation/presenter/test_dua_presenter.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_page/presentation/widgets/dua_list_widget.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';

class TestDuaPage extends StatefulWidget {
  const TestDuaPage({super.key});

  @override
  State<TestDuaPage> createState() => _TestDuaPageState();
}

class _TestDuaPageState extends State<TestDuaPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TestDuaPresenter _presenter = TestDuaPresenter();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dua & Ruqyah',
        actions: [
          SvgImage(SvgPath.icLanguage, color: context.colors.textPrimaryColor),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  gapH10,
                  const Padding(
                    padding: paddingH12,
                    child: PromoBannerCard(
                      title: 'Learn Dua & Ruqyah Daily',
                      titleFontSize: 20,
                      subtitle:
                          'Build a daily habit by reading, listening regularly',
                      leadingIconPath: SvgPath.iconBook,
                      trailingIconPath: SvgPath.iconDoubleBook,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: twelvePx,
                      right: twelvePx,
                      top: tenPx,
                      bottom: fivePx,
                    ),
                    child: QuickActionGrid(
                      cards: [
                        QuickAccessCardData(
                          iconPath: SvgPath.iconJump2,
                          title: 'Dua Info',
                          onTap: () {},
                        ),
                        QuickAccessCardData(
                          iconPath: SvgPath.iconDaily2,
                          title: 'Schedule',
                          onTap: () {},
                        ),
                        QuickAccessCardData(
                          iconPath: SvgPath.iconCollection,
                          title: 'Bookmark',
                          onTap: () {},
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
                backgroundColor: theme.scaffoldBackgroundColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: twelvePx,
                  vertical: fivePx,
                ),
                child: CustomTabBar(
                  tabController: _tabController,
                  backgroundColor: contextColor.cardBgColor,
                  border: Border.all(color: contextColor.primaryColor10),
                  unselectedLabelColor: contextColor.textPrimaryColor,
                  selectedColor: contextColor.primaryColor10,
                  labelColor: contextColor.primaryColor,
                  selectedFontSize: context.titleMediumFontSize,
                  selectedFontWeight: FontWeight.w600,
                  unselectedFontSize: context.titleMediumFontSize,
                  unselectedFontWeight: FontWeight.w500,
                  tabs: const [
                    Tab(text: 'Dua'),
                    Tab(text: 'Ruqyah'),
                  ],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            DuaListWidget(presenter: _presenter),
            const TestRuqyahPage(),
          ],
        ),
      ),
    );
  }
}
