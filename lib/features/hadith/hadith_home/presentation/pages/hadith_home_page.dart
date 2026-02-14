import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/pages/daily_hadith_page.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_chapters_page.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/pages/hadith_collection_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_home_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_sub_category_page.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/app_bars/hadith_language_switcher.dart';
import 'package:one_ummah/shared/components/dialogs/custom_animated_dialog/custom_animated_dialog.dart';
import 'package:one_ummah/shared/components/dialogs/hadith_download_dialog.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/jump_to_hadith_dialog.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_category_list_widget.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/floating_last_read_widget.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/hadith_book_list_widget.dart';
import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/widgets/hadith_home_shimmer.dart';

class HadithHomePage extends StatefulWidget {
  const HadithHomePage({super.key});

  @override
  State<HadithHomePage> createState() => _HadithHomePageState();
}

class _HadithHomePageState extends State<HadithHomePage> {
  @override
  void dispose() {
    dislocate<HadithHomePresenter>();
    super.dispose();
  }

  Future<void> _navigateToBook(
    BuildContext context,
    HadithHomePresenter presenter,
    HadithBookEntity book,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final languageCode = presenter.getCurrentLanguageCode();

    if (!book.isDownloaded) {
      final success = await HadithDownloadDialog.show(
        context,
        book: book,
        languageCode: languageCode,
      );
      if (success) {
        await presenter.refreshBooks();
      }
      // Don't navigate after download - stay on home page
      return;
    }

    if (!context.mounted) return;

    context
        .navigatorPush(HadithChaptersPage(book: book))
        .then((_) => presenter.refreshLastRead());
  }

  Future<void> _navigateToLastRead(
    BuildContext context,
    HadithHomePresenter presenter,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final lastRead = presenter.lastRead;
    if (lastRead == null) return;

    HadithBookEntity? book = presenter.getBookById(lastRead.bookId);
    if (book == null) return;

    final languageCode = presenter.getCurrentLanguageCode();

    if (!book.isDownloaded) {
      final success = await HadithDownloadDialog.show(
        context,
        book: book,
        languageCode: languageCode,
      );
      if (!success) return;
      await presenter.refreshBooks();
      book = presenter.getBookById(lastRead.bookId);
      if (book == null) return;
    }

    final chapter = await presenter.getChapterById(
      book.bookName,
      lastRead.chapterId,
    );
    if (chapter == null) return;

    if (!context.mounted) return;

    context
        .navigatorPush(
          HadithListPage(
            book: book,
            chapter: chapter,
            scrollToSectionId: lastRead.sectionId,
          ),
        )
        .then((_) => presenter.refreshLastRead());
  }

  @override
  Widget build(BuildContext context) {
    final HadithHomePresenter presenter = locate<HadithHomePresenter>();
    final AppThemeColor contextColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<HadithHomePresenter>(
      presenter: presenter,
      builder: () {
        final HadithHomeUiState uiState = presenter.currentUiState;

        return Scaffold(
          appBar: CustomAppBar(
            title: l10n.hadith,
            actions: const [HadithLanguageSwitcher()],
          ),
          body: uiState.isBooksLoading
              ? const HadithHomeShimmer()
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
                                        onTap: () {
                                          showDialog<void>(
                                            context: context,
                                            barrierDismissible: true,
                                            barrierColor:
                                                contextColor.dialogBarrierColor,
                                            builder: (BuildContext dialogContext) {
                                              return const JumpToHadithDialog();
                                            },
                                          );
                                        },
                                      ),
                                      QuickAccessCardData(
                                        iconPath: SvgPath.iconDaily2,
                                        title: l10n.dailyHadith,
                                        onTap: () {
                                          context.navigatorPush(
                                            const DailyHadithPage(),
                                          );
                                        },
                                      ),
                                      QuickAccessCardData(
                                        iconPath: SvgPath.iconCollection,
                                        title: l10n.collection,
                                        onTap: () {
                                          context.navigatorPush(
                                            const HadithCollectionPage(),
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
                                  Tab(text: l10n.books),
                                  Tab(text: l10n.subjectwise),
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
                                child: HadithBookListWidget(
                                  books: presenter.hadithBookCategories,
                                  requiresDownload: presenter.requiresDownload,
                                  onBookTap: (category) {
                                    final book = presenter.getBookById(
                                      category.id,
                                    );
                                    if (book != null) {
                                      _navigateToBook(context, presenter, book);
                                    }
                                  },
                                  onDownloadTap: (category) async {
                                    final confirmed =
                                        await showDownloadConfirmation(
                                          context: context,
                                          title: l10n.downloadBook,
                                          message:
                                              l10n.downloadBookConfirmation,
                                        );
                                    if (!confirmed || !context.mounted) return;

                                    await presenter.startBookDownload(
                                      category.id,
                                    );
                                  },
                                  onCancelDownload: (category) {
                                    presenter.cancelBookDownload(category.id);
                                  },
                                ),
                              ),
                            ],
                          ),
                          CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: HadithCategoryListWidget(
                                  hadithCategories:
                                      presenter.subjectwiseCategories,
                                  onCategoryTap: (category) {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                    context.navigatorPush(
                                      HadithSubCategoryPage(category: category),
                                    );
                                  },
                                ),
                              ),
                            ],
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
                                '${presenter.lastRead!.bookName}: ${l10n.hadith} ${presenter.lastRead!.hadithNumber.toLocalizedString(context)}',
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
}
