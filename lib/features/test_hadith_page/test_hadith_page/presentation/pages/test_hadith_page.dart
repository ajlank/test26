import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_font_weight.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';
import 'package:one_ummah/shared/widgets/hadith/hexagon_icon_widget.dart';

import 'package:one_ummah/features/test_hadith_page/hadith_chapter_page/presentation/pages/hadith_chapter_page.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_sub_category_page/presentation/pages/hadith_sub_category_page.dart';
import '../presenters/test_hadith_presenter.dart';
import '../../data/repositories/test_hadith_repository.dart';
import '../../domain/repositories/test_hadith_repository_interface.dart';

// ======================== Main Page ========================

class TestHadithPage extends StatefulWidget {
  const TestHadithPage({super.key});

  @override
  State<TestHadithPage> createState() => _TestHadithPageState();
}

class _TestHadithPageState extends State<TestHadithPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showLastRead = true;
  late final TestHadithPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = TestHadithPresenter(repository: TestHadithRepository());
    _tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor contextColor = context.colors;
    final l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.hadith),
      body: Stack(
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
                          title: l10n.learnHadithDaily,
                          subtitle: l10n.learnHadithDailySubtitle,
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
                              title: l10n.jumpHadith,
                              onTap: () {},
                            ),
                            QuickAccessCardData(
                              iconPath: SvgPath.iconDaily2,
                              title: l10n.dailyHadith,
                              onTap: () {},
                            ),
                            QuickAccessCardData(
                              iconPath: SvgPath.iconCollection,
                              title: l10n.collection,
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
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                      selectedFontWeight: context.semiBoldFontWeight,
                      unselectedFontSize: context.titleMediumFontSize,
                      unselectedFontWeight: context.mediumFontWeight,
                      tabs: [
                        Tab(text: l10n.books),
                        Tab(text: l10n.subjectwise),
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
                // Books Tab
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: HadithBookListWidget(books: _presenter.getBooks()),
                    ),
                  ],
                ),
                // Subjectwise Tab
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _HadithCategoryListWidget(
                        categories: _presenter.getSubjectwiseCategories(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Floating Last Read Widget at bottom
          if (_showLastRead)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: _FloatingLastReadWidget(
                  title: l10n.lastRead,
                  subtitle: 'Sahih Bukhari: ${l10n.hadith} 42',
                  onTap: () {},
                  onDismiss: () {
                    setState(() {
                      _showLastRead = false;
                    });
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ======================== Book List Widget ========================

class HadithBookListWidget extends StatelessWidget {
  final List<TestHadithBookData> books;

  const HadithBookListWidget({required this.books});

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: context.textTheme.bodyLarge,
        ),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('test_hadith_book_list'),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(0, fivePx, 0, oneHundredPx),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: tenPx),
          child: _buildBookItem(context, book, index),
        );
      },
    );
  }

  Widget _buildBookItem(
    BuildContext context,
    TestHadithBookData book,
    int index,
  ) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return ContentListTile(
      padding: padding8,
      leading: HexagonIconWidget.fromIndex(
        text: book.iconText,
        index: index,
        colorOverride: book.colorOverride,
      ),
      leadingGap: tenPx,
      title: book.name,
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: context.semiBoldFontWeight,
        color: themeColor.textPrimaryColor,
      ),
      subtitle: book.subtitle,
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodySmallFontSize,
        color: themeColor.subTitleColor,
      ),
      trailingWidget: Padding(
        padding: paddingRight10,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              book.hadithCount.toLocalizedString(context),
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: context.mediumFontWeight,
                fontSize: context.titleMediumFontSize,
              ),
            ),
            gapH2,
            Text(
              context.l10n.hadithCount,
              style: textTheme.bodySmall?.copyWith(
                fontSize: context.bodySmallFontSize,
                color: themeColor.subTitleColor,
              ),
            ),
          ],
        ),
      ),
      borderColor: themeColor.primaryColor10,
      margin: paddingH12,
      onTap: () =>
          context.navigatorPush(HadithChapterPage(bookName: book.name)),
    );
  }
}

// ======================== Category List Widget ========================

class _HadithCategoryListWidget extends StatelessWidget {
  final List<TestSubjectwiseCategoryData> categories;

  const _HadithCategoryListWidget({required this.categories});

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: context.textTheme.bodyLarge,
        ),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('test_hadith_category_list'),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(0, fivePx, 0, oneHundredPx),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: tenPx),
          child: _buildCategoryItem(context, category, index),
        );
      },
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    TestSubjectwiseCategoryData category,
    int index,
  ) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return ContentListTile(
      padding: padding8,
      leading: HexagonIconWidget.fromIndex(
        text: category.iconText,
        index: index,
        localizeText: true,
      ),
      leadingGap: tenPx,
      title: category.name,
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: context.semiBoldFontWeight,
      ),
      subtitle:
          '${category.chapterCount.toString().toLocalizedNumber(context)} ${context.l10n.chapters}',
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodySmallFontSize,
        color: themeColor.subTitleColor,
      ),
      trailing: category.hadithCount.toLocalizedString(context),
      trailingLabel: context.l10n.hadithCount,
      trailingStyle: textTheme.bodyLarge?.copyWith(
        fontWeight: context.mediumFontWeight,
        fontSize: context.titleMediumFontSize,
      ),
      trailingLabelStyle: textTheme.bodySmall?.copyWith(
        fontSize: context.bodySmallFontSize,
        color: themeColor.subTitleColor,
      ),
      trailingPadding: paddingRight10,
      borderColor: themeColor.primaryColor10,
      margin: paddingH12,
      onTap: () => context.navigatorPush(
        HadithSubCategoryPage(categoryName: category.name),
      ),
    );
  }
}

// ======================== Floating Last Read Widget ========================

class _FloatingLastReadWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  const _FloatingLastReadWidget({
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main content
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            decoration: BoxDecoration(
              color: themeColor.cardColor,
              border: Border(
                top: BorderSide(color: themeColor.primaryColor10, width: onePx),
              ),
              boxShadow: [
                BoxShadow(
                  color: themeColor.cardShadowColor,
                  blurRadius: twelvePx,
                  spreadRadius: twoPx,
                  offset: const Offset(0, -fourPx),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage(ImagePath.lastReadBgImg),
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: twelvePx,
                right: twelvePx,
                top: eighteenPx,
                bottom: eighteenPx,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: fiftyPx,
                    height: fiftyPx,
                    child: Center(
                      child: SvgImage(SvgPath.iconBook, height: fortyPx),
                    ),
                  ),
                  gapW10,
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: themeColor.primaryColor,
                                fontSize: context.bodyMediumFontSize,
                                fontWeight: context.semiBoldFontWeight,
                              ),
                        ),
                        gapH4,
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: themeColor.textPrimaryColor,
                                fontSize: context.bodyMediumFontSize,
                                fontWeight: context.semiBoldFontWeight,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Floating close button
        Positioned(
          top: -twentyTwoPx,
          right: sixPx,
          child: InkWell(
            onTap: onDismiss,
            child: Container(
              width: fortyFivePx,
              height: fortyFivePx,
              alignment: Alignment.center,
              child: Container(
                width: twentyTwoPx,
                height: twentyTwoPx,
                decoration: BoxDecoration(
                  color: themeColor.grey600,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.close,
                  color: themeColor.buttonTextColor,
                  size: fourteenPx,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
