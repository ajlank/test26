import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/core/utils/svg_precache.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/floating_last_read_widget.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/pages/collection_page.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/pages/daily_ayah_page.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_hizb_list_widget.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_juz_list_widget.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_list_shimmer.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_page_list_widget.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_surah_list_widget.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_ayah_modal.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';

class QuranHomePage extends StatefulWidget {
  const QuranHomePage({super.key});

  @override
  State<QuranHomePage> createState() => _QuranHomePageState();
}

class _QuranHomePageState extends State<QuranHomePage> {
  bool _svgPrecached = false;

  @override
  void dispose() {
    dislocate<QuranHomePresenter>();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_svgPrecached) {
      _svgPrecached = true;
      SvgPrecache.precacheQuranListSvgs(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final presenter = locate<QuranHomePresenter>();
    final contextColor = context.colors;
    final theme = Theme.of(context);
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return PresentableWidgetBuilder<QuranHomePresenter>(
      presenter: presenter,
      builder: () {
        final uiState = presenter.uiState.value;

        return Scaffold(
          appBar: CustomAppBar(title: l10n.alQuran),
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
                              title: l10n.learnQuranDaily,
                              subtitle: l10n.learnQuranDailySubtitle,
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
                                  title: l10n.jump,
                                  onTap: () => _showJumpBottomSheet(context),
                                ),
                                QuickAccessCardData(
                                  iconPath: SvgPath.iconDaily2,
                                  title: l10n.dailyAyah,
                                  onTap: () => context.navigatorPush(
                                    const DailyAyahPage(),
                                  ),
                                ),
                                QuickAccessCardData(
                                  iconPath: SvgPath.iconCollection,
                                  title: l10n.collection,
                                  onTap: () => context.navigatorPush(
                                    const CollectionPage(),
                                  ),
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
                          tabController: presenter.tabController,
                          backgroundColor: contextColor.cardBgColor,
                          border: Border.all(
                            color: contextColor.primaryColor10,
                          ),
                          unselectedLabelColor: contextColor.textPrimaryColor,
                          selectedColor: contextColor.primaryColor10,
                          labelColor: contextColor.primaryColor,
                          selectedFontSize: context.titleMediumFontSize,
                          selectedFontWeight: FontWeight.w600,
                          unselectedFontSize: context.titleMediumFontSize,
                          unselectedFontWeight: FontWeight.w500,
                          tabs: [
                            Tab(text: l10n.surah),
                            Tab(text: l10n.juz),
                            Tab(text: l10n.page),
                            Tab(text: l10n.hizb),
                          ],
                        ),
                      ),
                    ),
                  ];
                },
                body: uiState.isLoading
                    ? const QuranListShimmer()
                    : TabBarView(
                        controller: presenter.tabController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          QuranSurahListWidget(
                            surahs: uiState.surahs,
                            onReturnFromDetails: presenter.refreshLastRead,
                            showLastRead: presenter.showLastRead,
                          ),
                          QuranJuzListWidget(
                            juzList: uiState.juzList,
                            expandedJuzIds: uiState.expandedJuzIds,
                            onToggleExpansion: presenter.toggleJuzExpansion,
                            onReturnFromDetails: presenter.refreshLastRead,
                            showLastRead: presenter.showLastRead,
                          ),
                          QuranPageListWidget(
                            pages: uiState.pages,
                            onReturnFromDetails: presenter.refreshLastRead,
                            showLastRead: presenter.showLastRead,
                          ),
                          QuranHizbListWidget(
                            hizbs: uiState.hizbs,
                            onReturnFromDetails: presenter.refreshLastRead,
                            showLastRead: presenter.showLastRead,
                          ),
                        ],
                      ),
              ),
              // Floating Last Read Widget at bottom
              if (presenter.showLastRead)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SafeArea(
                    top: false,
                    child: FloatingLastReadWidget(
                      title: l10n.lastRead,
                      subtitle:
                          '${QuranUtils.getTranslatedSurahName(surahNumber: uiState.lastRead!.surahNumber, context: context)}: ${l10n.ayah} ${uiState.lastRead!.ayahNumber.toLocalizedString(context)}',
                      trailing: uiState.lastRead!.surahArabic,
                      trailingTextStyle: textTheme.headlineMedium?.copyWith(
                        fontFamily: FontFamily.surahName,
                        fontSize: twentyFourPx,
                        color: contextColor.textPrimaryColor,
                      ),
                      onTap: () => _navigateToLastRead(context, presenter),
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

  void _showJumpBottomSheet(BuildContext context) {
    final contextColor = context.colors;
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: contextColor.dialogBarrierColor,
      builder: (BuildContext dialogContext) {
        return const JumpToAyahModal();
      },
    );
  }

  void _navigateToLastRead(BuildContext context, QuranHomePresenter presenter) {
    final lastRead = presenter.currentUiState.lastRead;
    if (lastRead == null) return;

    final surah = presenter.getSurahByNumber(lastRead.surahNumber);
    if (surah == null) return;

    context
        .navigatorPush(
          QuranDetailsPage(
            surah: surah,
            initialAyahNumber: lastRead.ayahNumber,
          ),
        )
        .then((_) => presenter.refreshLastRead());
  }
}
