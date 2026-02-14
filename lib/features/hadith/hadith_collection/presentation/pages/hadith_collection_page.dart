import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/services/firebase/auth_service.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_collection_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_collection_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/widgets/hadith_collection_folder_card.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/widgets/hadith_collection_search_sort_bar.dart';
import 'package:one_ummah/shared/widgets/folder_options_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/sort_bottom_sheet.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/pages/hadith_bookmark_details_page.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/widgets/hadith_pin_item_card.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_pin_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/external_libs/custom_library/sync_with_google_notice.dart';

/// Hadith Collection page for managing Bookmarks and Pins
class HadithCollectionPage extends StatefulWidget {
  const HadithCollectionPage({super.key});

  @override
  State<HadithCollectionPage> createState() => _HadithCollectionPageState();
}

class _HadithCollectionPageState extends State<HadithCollectionPage> {
  late final HadithCollectionPresenter presenter;

  @override
  void initState() {
    super.initState();
    presenter = locate<HadithCollectionPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final ThemeData theme = Theme.of(context);

    return PresentableWidgetBuilder<HadithCollectionPresenter>(
      presenter: presenter,
      builder: () {
        final HadithCollectionUiState uiState = presenter.uiState.value;

        return Scaffold(
          appBar: CustomAppBar(
            title: context.l10n.collection,
            actions: [
              //folder Export icon button
              // IconButton(
              //   onPressed: () {
              //     HadithImportExportDialog.show(
              //       context: context,
              //       onImportSelected: () async {
              //         final importExportService = locate<CollectionImportExportService>();
              //         final result = await importExportService.importCollections();
              //         if (!context.mounted) return;
              //         if (result == CollectionOperationResult.success) {
              //           showMessage(message: context.l10n.importSuccess);
              //           presenter.refresh();
              //         } else if (result == CollectionOperationResult.invalidFile) {
              //           showMessage(message: context.l10n.invalidFileFormat);
              //         }
              //       },
              //       onExportSelected: () async {
              //         final importExportService = locate<CollectionImportExportService>();
              //         final result = await importExportService.exportCollections();
              //         if (!context.mounted) return;
              //         if (result == CollectionOperationResult.success) {
              //           showMessage(message: context.l10n.exportSuccess);
              //         }
              //       },
              //     );
              //   },
              //   icon: SvgPicture.asset(
              //     SvgPath.icFolderExport,
              //     width: twentyFourPx,
              //     height: twentyFourPx,
              //     colorFilter: ColorFilter.mode(
              //       themeColor.primaryColor,
              //       BlendMode.srcIn,
              //     ),
              //   ),
              // ),

              // Login/Logout icon
              IconButton(
                onPressed: () async {
                  final authService = locate<AuthService>();
                  if (uiState.isAuthenticated) {
                    await authService.signOut();
                    presenter.setAuthenticated(false);
                    if (!context.mounted) return;
                    showMessage(message: context.l10n.signedOut);
                  } else {
                    try {
                      await authService.signIn();
                      presenter.setAuthenticated(true);

                      // Auto-sync after sign-in
                      final syncService = locate<CollectionSyncService>();
                      await syncService.syncAll();

                      if (!context.mounted) return;
                      showMessage(message: context.l10n.signedIn);
                    } on AuthException catch (e) {
                      if (!context.mounted) return;
                      showMessage(
                        message: '${context.l10n.signInFailed}: ${e.message}',
                      );
                    } catch (e) {
                      if (!context.mounted) return;
                      showMessage(message: context.l10n.signInFailed);
                    }
                  }
                },
                icon: SvgPicture.asset(
                  uiState.isAuthenticated ? SvgPath.icLogout : SvgPath.icLogin,
                  width: twentyFourPx,
                  height: twentyFourPx,
                  colorFilter: ColorFilter.mode(
                    themeColor.primaryColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      // Sticky tab bar
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: StickyTabBarDelegate(
                          backgroundColor: theme.scaffoldBackgroundColor,
                          padding: EdgeInsets.only(
                            left: twelvePx,
                            right: twelvePx,
                            top: tenPx,
                            bottom: fivePx,
                          ),
                          child: CustomTabBar(
                            tabController: presenter.tabController,
                            backgroundColor: themeColor.cardBgColor,
                            border: Border.all(
                              color: themeColor.primaryColor10,
                            ),
                            unselectedLabelColor: themeColor.textPrimaryColor,
                            selectedColor: themeColor.primaryColor10,
                            labelColor: themeColor.primaryColor,
                            selectedFontSize: fourteenPx,
                            unselectedFontSize: fourteenPx,
                            tabs: [
                              Tab(text: context.l10n.bookmark),
                              Tab(text: context.l10n.pin),
                            ],
                          ),
                        ),
                      ),
                      // Search and sort bar
                      SliverToBoxAdapter(
                        child: HadithCollectionSearchSortBar(
                          controller: presenter.searchController,
                          onChanged: presenter.onSearchChanged,
                          onSortTap: () => _showSortBottomSheet(
                            context,
                            uiState.selectedSortOption,
                          ),
                        ),
                      ),
                    ];
                  },
                  body: TabBarView(
                    controller: presenter.tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      // Bookmark tab
                      _BookmarkListView(
                        folders: presenter.filteredBookmarkFolders,
                        themeColor: themeColor,
                      ),
                      // Pin tab
                      _PinListView(
                        presenter: presenter,
                        pins: presenter.filteredPinItems,
                        themeColor: themeColor,
                      ),
                    ],
                  ),
                ),
              ),
              // Sync with Google notice at bottom
              SafeArea(
                top: false,
                child: SyncWithGoogleNotice(
                  visible: !uiState.isAuthenticated && uiState.showSyncNotice,
                  onClose: presenter.dismissSyncNotice,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showSortBottomSheet(
    BuildContext context,
    HadithSortOptionType currentSort,
  ) async {
    final l10n = context.l10n;
    final HadithSortOptionType? result =
        await SortBottomSheet.show<HadithSortOptionType>(
          context: context,
          currentSortType: currentSort,
          sortOptions: [
            SortOption(
              value: HadithSortOptionType.name,
              label: l10n.sortByName,
            ),
            SortOption(
              value: HadithSortOptionType.createdDate,
              label: l10n.sortByCreatedDate,
            ),
            SortOption(
              value: HadithSortOptionType.updatedDate,
              label: l10n.sortByLastUpdated,
            ),
          ],
        );
    if (result != null) {
      presenter.updateSortOption(result);
    }
  }
}

/// Bookmark list view
class _BookmarkListView extends StatelessWidget {
  const _BookmarkListView({required this.folders, required this.themeColor});

  final List<HadithBookmarkFolderEntity> folders;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    if (folders.isEmpty) {
      return _EmptyState(
        message: context.l10n.noBookmarksFound,
        themeColor: themeColor,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(twelvePx, fivePx, twelvePx, 0),
      itemCount: folders.length,
      itemBuilder: (context, index) {
        final HadithBookmarkFolderEntity folder = folders[index];
        return HadithCollectionFolderCard(
          name: folder.name,
          itemCount: folder.bookmarkCount,
          colorValue: folder.colorValue,
          iconPath: SvgPath.icFolder,
          onTap: () {
            if (folder.bookmarkCount == 0) {
              showMessage(message: context.l10n.noBookmarksFound);
              return;
            }
            context.navigatorPush(
              HadithBookmarkDetailsPage(
                folderId: folder.id,
                folderName: folder.name,
                folderColorValue: folder.colorValue,
              ),
            );
          },
          onMenuTap: folder.isFavorite
              ? null
              : () => _showFolderOptions(context, folder),
        );
      },
    );
  }

  Future<void> _showFolderOptions(
    BuildContext context,
    HadithBookmarkFolderEntity folder,
  ) async {
    final presenter = context
        .findAncestorStateOfType<_HadithCollectionPageState>()
        ?.presenter;
    if (presenter == null) return;

    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      await CreateFolderBottomSheet.show(
        context: context,
        folderType: FolderType.bookmark,
        initialName: folder.name,
        initialColor: folder.colorValue.toColor(),
        availableColors: constants.availableColors,
        isEdit: true,
        folderId: folder.id,
        onSave: (String name, Color color) {
          presenter.updateBookmarkFolder(
            id: folder.id,
            name: name,
            color: color,
          );
        },
      );
    } else if (result == FolderOptionResult.delete) {
      await RemoveDialog.show(
        context: context,
        title: context.l10n.deleteFolder,
        onRemove: () async {
          await presenter.deleteBookmarkFolder(folder.id);
        },
      );
    }
  }
}

/// Pin list view
class _PinListView extends StatelessWidget {
  const _PinListView({
    required this.presenter,
    required this.pins,
    required this.themeColor,
  });

  final HadithCollectionPresenter presenter;
  final List<HadithPinEntity> pins;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    if (pins.isEmpty) {
      return _PinEmptyState(themeColor: themeColor);
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(twelvePx, fivePx, twelvePx, 0),
      itemCount: pins.length,
      itemBuilder: (context, index) {
        final HadithPinEntity pin = pins[index];
        return HadithPinItemCard(
          pin: pin,
          onTap: () => _navigateToHadith(context, pin),
          onMenuTap: () => _showPinOptions(context, pin),
        );
      },
    );
  }

  Future<void> _navigateToHadith(
    BuildContext context,
    HadithPinEntity pin,
  ) async {
    final String languageCode = locate<HadithLanguageService>()
        .getLanguageCode();
    final HadithRepository repository = locate<HadithRepository>();

    HadithBookEntity book = HadithBookEntity(
      id: 0,
      titleBn: pin.bookName,
      titleEn: pin.bookName,
      titleAr: pin.bookName,
      numberOfHadisBn: 0,
      numberOfHadisEn: 0,
      abvrCode: pin.bookName.isNotEmpty ? pin.bookName[0] : 'H',
      bookName: pin.bookName,
      colorCode: null,
    );

    try {
      final books = await repository.getAllBooks(languageCode: languageCode);
      for (final b in books) {
        if (b.bookName == pin.bookName) {
          book = b;
          break;
        }
      }
    } catch (_) {
      // Fallback to minimal book
    }

    HadithChapterEntity chapter = HadithChapterEntity(
      chapterId: pin.chapterId,
      title: 'Chapter ${pin.chapterId}',
    );

    try {
      final loadedChapter = await repository.getChapterById(
        book.bookName,
        pin.chapterId,
        languageCode: languageCode,
      );
      if (loadedChapter != null) {
        chapter = loadedChapter;
      }
    } catch (_) {
      // Fallback to minimal chapter
    }

    if (!context.mounted) return;

    context.navigatorPush(
      HadithListPage(
        book: book,
        chapter: chapter,
        scrollToHadithId: pin.hadithId,
      ),
    );
  }

  Future<void> _showPinOptions(
    BuildContext context,
    HadithPinEntity pin,
  ) async {
    // Using folder options for now as placeholder or custom bottom sheet
    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      // Edit logic if needed (e.g. move to another folder)
      await CreateFolderBottomSheet.show(
        context: context,
        folderType: FolderType.pin,
        initialName: pin.folderName,
        initialColor: pin.folderColorValue.toColor(),
        availableColors: constants.availableColors,
        isEdit: true,
        folderId: pin.folderId,
        onSave: (String name, Color color) {
          presenter.updatePinFolder(id: pin.folderId, name: name, color: color);
        },
      );
    } else if (result == FolderOptionResult.delete) {
      // Delete pin logic
      // Note: The UI shows 'delete folder' option from standard bottom sheet,
      // we might want a specific 'Remove Pin' option here.
      // For now implementing delete pin.
      // Ideally we need a 'HadithPinOptionsBottomSheet'.
      // Since the request is to "Pin er bhitor kono fevret folder mane default folder thakbe na",
      // removing the folder structure is the key.
      // The user might want to remove the PIN, not the FOLDER.
      // But the current bottomsheet is `FolderOptionsBottomSheet`.
      // We should arguably show a remove dialog instead.
      await _confirmDelete(context, pin);
    }
  }

  Future<void> _confirmDelete(BuildContext context, HadithPinEntity pin) async {
    final String title =
        '${pin.bookName} : ${context.l10n.chapter} ${pin.chapterId}';

    // We can use RemoveDialog which is standard in the app
    await RemoveDialog.show(
      context: context,
      title: title,
      onRemove: () async {
        await presenter.removePin(pin);
      },
    );
  }
}

/// Empty state widget
class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message, required this.themeColor});

  final String message;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: padding20,
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: themeColor.textSecondaryColor,
          ),
        ),
      ),
    );
  }
}

/// Pin empty state widget with icon and two lines of text
class _PinEmptyState extends StatelessWidget {
  const _PinEmptyState({required this.themeColor});

  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: padding20,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              SvgPath.icBoxSearch2,
              width: sixtyPx,
              height: sixtyPx,
              colorFilter: ColorFilter.mode(
                themeColor.primaryColor.withValues(alpha: 0.6),
                BlendMode.srcIn,
              ),
            ),
            gapH10,
            Text(
              context.l10n.noPinsAddedYet,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: themeColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            gapH8,
            Text(
              context.l10n.addPinsToCollection,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: themeColor.primaryColor80,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
