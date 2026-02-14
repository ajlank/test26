import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/features/test_quran_page/test_quran_details_page/presentation/pages/test_quran_details_page.dart';
import 'package:one_ummah/features/test_quran_page/test_quran_home_page/presentation/presenter/test_quran_home_presenter.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';

class TestQuranPage extends StatefulWidget {
  const TestQuranPage({super.key});

  @override
  State<TestQuranPage> createState() => _TestQuranPageState();
}

class _TestQuranPageState extends State<TestQuranPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final TestQuranHomePresenter _presenter;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _presenter = TestQuranHomePresenter();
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
      appBar: const CustomAppBar(title: 'Al Quran'),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            // 1. Header Content (Banner & Grid)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  gapH10,
                  const Padding(
                    padding: paddingH12,
                    child: PromoBannerCard(
                      title: 'Learn Quran Daily',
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
                          title: 'Jump',
                          onTap: () {},
                        ),
                        QuickAccessCardData(
                          iconPath: SvgPath.iconDaily2,
                          title: 'Daily',
                          onTap: () {},
                        ),
                        QuickAccessCardData(
                          iconPath: SvgPath.iconCollection,
                          title: 'Collection',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. Sticky Tab Bar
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
                    Tab(text: 'Surah'),
                    Tab(text: 'Juz'),
                    Tab(text: 'Page'),
                    Tab(text: 'Hizb'),
                  ],
                ),
              ),
            ),
          ];
        },
        // 3. Tab Content
        body: TabBarView(
          controller: _tabController,
          children: [
            // Surah Tab Content
            ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: fivePx,
              ),
              itemCount: 114,
              separatorBuilder: (context, index) => gapH10,
              itemBuilder: (context, index) {
                final surahNumber = index + 1;
                return ContentListTile(
                  // Leading Section: Number on SVG Background
                  leading: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                        SvgPath.imgQuranNumbBg,
                        height: 50,
                        width: 50,
                        colorFilter: buildColorFilter(
                          color: contextColor.primaryColor,
                        ),
                      ),
                      Text(
                        '$surahNumber',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: contextColor.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: thirteenPx,
                        ),
                      ),
                    ],
                  ),
                  leadingSize: 45,
                  leadingGap: twelvePx,

                  // Title Section: Surah Name + Ayah Count
                  title: 'Al Fatiha', // Placeholder
                  subtitle: '7 Ayahs', // Placeholder
                  titleStyle: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.titleMediumFontSize,
                  ),
                  subtitleStyle: theme.textTheme.bodySmall?.copyWith(
                    color: contextColor.textSecondaryColor,
                  ),

                  // Trailing Section: Arabic Name
                  trailing: 'الفاتحة', // Placeholder
                  trailingStyle: theme.textTheme.headlineMedium?.copyWith(
                    fontFamily: FontFamily.surahName,
                    fontSize: twentyPx,
                    color: contextColor.textPrimaryColor,
                  ),
                  isTrailingRtl: true,

                  // Card Styling
                  padding: padding12,

                  borderRadius: 12,
                  enableRipple: true,
                  onTap: () {
                    context.navigatorPush(
                      TestQuranDetailsPage(
                        surahNumber: surahNumber,
                        surahName: 'Al Fatiha',
                        arabicName: 'الفاتحة',
                        totalAyahs: 7,
                      ),
                    );
                  },
                );
              },
            ),
            _JuzList(presenter: _presenter),
            _PageList(presenter: _presenter),
            _PageList(presenter: _presenter),
          ],
        ),
      ),
    );
  }
}

class _JuzList extends StatelessWidget {
  final TestQuranHomePresenter presenter;
  const _JuzList({required this.presenter});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: fivePx,
      ),
      itemCount: 30, // 30 Juz
      separatorBuilder: (context, index) => gapH10,
      itemBuilder: (context, index) {
        return _ExpandableJuzCard(
          juzNumber: index + 1,
          startSurah: 'Al-Faatiha', // Placeholder data
          endSurah: 'Al-Baqara', // Placeholder data
        );
      },
    );
  }
}

class _ExpandableJuzCard extends StatefulWidget {
  final int juzNumber;
  final String startSurah;
  final String endSurah;

  const _ExpandableJuzCard({
    required this.juzNumber,
    required this.startSurah,
    required this.endSurah,
  });

  @override
  State<_ExpandableJuzCard> createState() => _ExpandableJuzCardState();
}

class _ExpandableJuzCardState extends State<_ExpandableJuzCard>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _iconTurns;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _iconTurns = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contextColor = context.colors;

    return Column(
      children: [
        // Header Card
        InkWell(
          onTap: _handleTap,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          child: Container(
            padding: padding15,
            decoration: BoxDecoration(
              color: contextColor.cardBgColor,
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              boxShadow: [
                BoxShadow(
                  color: contextColor.cardShadowColor,
                  offset: const Offset(0, 4),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Row(
              children: [
                // Leading Section: Hex Icon + Number
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      ImagePath.icHex,
                      width: fortyFivePx,
                      height: fortyFivePx,
                      color: AppColor.quranPrimaryColor,
                    ),
                    Text(
                      '${widget.juzNumber}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColor.quranPrimaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                gapW12,

                // Title Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Juz ${widget.juzNumber}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: sixteenPx,
                        ),
                      ),
                      gapH4,
                      Text(
                        '${widget.startSurah} - ${widget.endSurah}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: contextColor.subTitleColor,
                          fontSize: twelvePx,
                        ),
                      ),
                    ],
                  ),
                ),

                // Trailing Section: Animated Icon
                RotationTransition(
                  turns: _iconTurns,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: contextColor.textSecondaryColor,
                    size: twentyFourPx,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Expanded Content using SizeTransition for smoother behavior
        SizeTransition(
          sizeFactor: CurvedAnimation(
            parent: _controller,
            curve: Curves.fastOutSlowIn,
          ),
          child: _buildExpandedList(theme, contextColor),
        ),
      ],
    );
  }

  Widget _buildExpandedList(ThemeData theme, AppThemeColor contextColor) {
    return Container(
      decoration: BoxDecoration(
        color: contextColor.cardBgColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12.0),
          bottomRight: Radius.circular(12.0),
        ),
        boxShadow: [
          BoxShadow(
            color: contextColor.cardShadowColor,
            offset: const Offset(0, 4),
            blurRadius: 16,
          ),
        ],
      ),
      child: Column(
        children: [
          // Expanded Item 1
          ContentListTile(
            padding: padding12,

            borderRadius: 12,
            enableRipple: true,
            onTap: () {},
            leading: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  SvgPath.imgQuranNumbBg,
                  height: 50,
                  width: 50,
                  colorFilter: buildColorFilter(
                    color: contextColor.primaryColor,
                  ),
                ),
                Text(
                  '1',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: contextColor.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: thirteenPx,
                  ),
                ),
              ],
            ),
            leadingGap: twelvePx,
            title: 'Al Faatiha',
            subtitle: '7 Ayahs',
            titleStyle: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: context.titleMediumFontSize,
            ),
            subtitleStyle: theme.textTheme.bodySmall?.copyWith(
              color: contextColor.subTitleColor,
            ),
            trailing: 'الفاتحة',
            trailingStyle: theme.textTheme.headlineMedium?.copyWith(
              fontFamily: FontFamily.surahName,
              fontSize: twentyPx,
              color: contextColor.textPrimaryColor,
            ),
            isTrailingRtl: true,
          ),
          gapH10,
          // Expanded Item 2
          ContentListTile(
            padding: padding12,

            borderRadius: 12,
            enableRipple: true,
            onTap: () {},
            leading: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  SvgPath.imgQuranNumbBg,
                  height: 50,
                  width: 50,
                  colorFilter: buildColorFilter(
                    color: contextColor.primaryColor,
                  ),
                ),
                Text(
                  '2',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: contextColor.primaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: thirteenPx,
                  ),
                ),
              ],
            ),
            leadingGap: twelvePx,
            title: 'Al-Baqara',
            subtitle: '286 Ayahs',
            titleStyle: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: context.titleMediumFontSize,
            ),
            subtitleStyle: theme.textTheme.bodySmall?.copyWith(
              color: contextColor.subTitleColor,
            ),
            trailing: 'البقرة',
            trailingStyle: theme.textTheme.headlineMedium?.copyWith(
              fontFamily: FontFamily.surahName,
              fontSize: twentyPx,
              color: contextColor.textPrimaryColor,
            ),
            isTrailingRtl: true,
          ),
        ],
      ),
    );
  }
}

class _PageList extends StatelessWidget {
  final TestQuranHomePresenter presenter;
  const _PageList({required this.presenter});

  double _getFontSizeRatio() => 0.25;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contextColor = context.colors;

    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: fivePx,
      ),
      itemCount: 604,
      separatorBuilder: (context, index) => gapH10,
      itemBuilder: (context, index) {
        final pageNumber = index + 1;
        return ContentListTile(
          padding: padding12,
          borderRadius: 12,
          enableRipple: true,
          onTap: () {},
          leading: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                ImagePath.icHex,
                width: fortyFivePx,
                height: fortyFivePx,
              ),
              Text(
                '$pageNumber',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontSize: fiftyTwoPx * _getFontSizeRatio(),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          leadingGap: twelvePx,
          title: 'Page $pageNumber',
          subtitle: 'Al-Fatiha', // Placeholder
          titleStyle: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: context.titleMediumFontSize,
          ),
          subtitleStyle: theme.textTheme.bodySmall?.copyWith(
            color: contextColor.subTitleColor,
          ),
        );
      },
    );
  }
}
