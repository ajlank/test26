import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/firebase/auth_service.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/collection_import_export_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/bookmark_details/presentation/pages/bookmark_details_page.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/note_entity.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/pin_item_entity.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/presenter/collection_presenter.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/presenter/collection_ui_state.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/widgets/collection_folder_card.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/widgets/collection_search_sort_bar.dart';
import 'package:one_ummah/shared/widgets/folder_options_bottom_sheet.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/widgets/note_item_card.dart';
import 'package:one_ummah/features/quran/collection/collection_main/presentation/widgets/pin_item_card.dart';
import 'package:one_ummah/shared/widgets/sort_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/shared/components/dialogs/import_export_dialog.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
import 'package:one_ummah/shared/external_libs/custom_library/sync_with_google_notice.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Collection page for managing Bookmarks and Pins
class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  late final CollectionPresenter presenter;

  @override
  void initState() {
    super.initState();
    presenter = CollectionPresenter();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final ThemeData theme = Theme.of(context);

    return PresentableWidgetBuilder<CollectionPresenter>(
      presenter: presenter,
      builder: () {
        final CollectionUiState uiState = presenter.uiState.value;

        return Scaffold(
          appBar: CustomAppBar(
            title: context.l10n.collection,
            actions: [
              // Login/Logout button
              IconButton(
                onPressed: () =>
                    _handleAuthAction(context, uiState.isAuthenticated),
                icon: SvgPicture.asset(
                  uiState.isAuthenticated ? SvgPath.icProfile : SvgPath.icLogin,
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
                          height:
                              74.0, // 50 (tab height) + 24 (12px top + 12px bottom padding)
                          padding: EdgeInsets.symmetric(
                            horizontal: twelvePx,
                            vertical: twelvePx,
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
                              Tab(text: context.l10n.note),
                            ],
                          ),
                        ),
                      ),
                      // Search and sort bar
                      SliverToBoxAdapter(
                        child: CollectionSearchSortBar(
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
                        presenter: presenter,
                        folders: presenter.filteredBookmarkFolders,
                        themeColor: themeColor,
                      ),
                      // Pin tab - shows pins directly for 1-tap navigation
                      _PinListView(
                        presenter: presenter,
                        pins: presenter.filteredPinItems,
                        themeColor: themeColor,
                      ),
                      // Note tab - shows notes for quick access
                      _NoteListView(
                        presenter: presenter,
                        notes: presenter.filteredNoteItems,
                        themeColor: themeColor,
                      ),
                    ],
                  ),
                ),
              ),
              // Sync with Google notice at bottom
              SyncWithGoogleNotice(
                visible: !uiState.isAuthenticated && uiState.showSyncNotice,
                onClose: presenter.dismissSyncNotice,
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showSortBottomSheet(
    BuildContext context,
    SortOptionType currentSort,
  ) async {
    final l10n = context.l10n;
    final SortOptionType? result = await SortBottomSheet.show<SortOptionType>(
      context: context,
      currentSortType: currentSort,
      sortOptions: [
        SortOption(value: SortOptionType.name, label: l10n.sortByName),
        SortOption(
          value: SortOptionType.createdDate,
          label: l10n.sortByCreatedDate,
        ),
        SortOption(
          value: SortOptionType.updatedDate,
          label: l10n.sortByLastUpdated,
        ),
      ],
    );
    if (result != null) {
      presenter.updateSortOption(result);
    }
  }

  /// Show import/export dialog
  Future<void> showImportExportDialog(BuildContext context) async {
    final importExportService = locate<CollectionImportExportService>();

    await ImportExportDialog.show(
      context: context,
      onImportSelected: () async {
        final result = await importExportService.importCollections();
        if (!context.mounted) return;
        if (result == CollectionOperationResult.success) {
          showMessage(message: context.l10n.importSuccess);
          await presenter.refresh();
        } else if (result == CollectionOperationResult.cancelled) {
          // User cancelled, no message needed
        } else if (result == CollectionOperationResult.invalidFile) {
          showMessage(message: context.l10n.invalidFileFormat);
        } else {
          showMessage(message: context.l10n.signInFailed);
        }
      },
      onExportSelected: () async {
        final result = await importExportService.exportCollections();
        if (!context.mounted) return;
        if (result == CollectionOperationResult.success) {
          showMessage(message: context.l10n.exportSuccess);
        } else {
          showMessage(message: context.l10n.signInFailed);
        }
      },
    );
  }

  /// Handle login/logout action
  Future<void> _handleAuthAction(
    BuildContext context,
    bool isAuthenticated,
  ) async {
    final authService = locate<AuthService>();

    try {
      if (isAuthenticated) {
        // Sign out
        await authService.signOut();
        presenter.updateAuthState(false);
        if (context.mounted) {
          showMessage(message: context.l10n.signedOut);
        }
      } else {
        // Sign in
        await authService.signIn();
        presenter.updateAuthState(true);

        // Auto-sync after sign-in
        final syncService = locate<CollectionSyncService>();
        await syncService.syncAll();

        if (context.mounted) {
          showMessage(message: context.l10n.signedIn);
        }
      }
    } on AuthException catch (e) {
      if (context.mounted) {
        showMessage(message: '${context.l10n.signInFailed}: ${e.message}');
      }
    } catch (e) {
      if (context.mounted) {
        showMessage(message: context.l10n.signInFailed);
      }
    }
  }
}

/// Bookmark list view
class _BookmarkListView extends StatelessWidget {
  const _BookmarkListView({
    required this.presenter,
    required this.folders,
    required this.themeColor,
  });

  final CollectionPresenter presenter;
  final List<BookmarkFolderEntity> folders;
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
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      itemCount: folders.length,
      itemBuilder: (context, index) {
        final BookmarkFolderEntity folder = folders[index];
        return CollectionFolderCard(
          name: folder.name,
          itemCount: folder.bookmarkCount,
          color: folder.color,
          iconPath: SvgPath.icFolder,
          onTap: () {
            if (folder.bookmarkCount == 0) {
              showMessage(message: context.l10n.noBookmarksFound);
              return;
            }
            context.navigatorPush(
              BookmarkDetailsPage(
                folderId: folder.id,
                folderName: folder.name,
                folderColor: folder.color,
              ),
            );
          },
          // Hide menu for system-default Favourites folder
          onMenuTap: folder.isFavouritesFolder
              ? null
              : () => _showFolderOptions(context, folder),
        );
      },
    );
  }

  Future<void> _showFolderOptions(
    BuildContext context,
    BookmarkFolderEntity folder,
  ) async {
    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      await CreateFolderBottomSheet.show(
        context: context,
        folderType: FolderType.bookmark,
        initialName: folder.name,
        initialColor: folder.color,
        availableColors: constants.availableColors,
        isEdit: true,
        folderId: folder.id,
        validationConfig: FolderValidationConfig(
          checkDuplicate: (name, excludeId) async {
            final repo = locate<QuranCollectionRepository>();
            return await repo.isBookmarkFolderNameDuplicate(
              name,
              excludeId: excludeId,
            );
          },
        ),
        onSave: (String name, Color color) {
          presenter.upsertBookmarkFolder(
            folderId: folder.id,
            name: name,
            color: color,
          );
        },
      );
    } else if (result == FolderOptionResult.delete) {
      await RemoveDialog.show(
        context: context,
        title: folder.name,
        onRemove: () async {
          await presenter.deleteBookmarkFolder(folder.id);
        },
      );
    }
  }
}

/// Pin list view - displays individual pins for direct navigation to Ayah
class _PinListView extends StatelessWidget {
  const _PinListView({
    required this.presenter,
    required this.pins,
    required this.themeColor,
  });

  final CollectionPresenter presenter;
  final List<PinItemEntity> pins;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    if (pins.isEmpty) {
      return _EmptyState(
        message: context.l10n.noPinsFound,
        themeColor: themeColor,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      itemCount: pins.length,
      itemBuilder: (context, index) {
        final PinItemEntity pin = pins[index];
        return PinItemCard(
          pin: pin,
          surahName: presenter.getSurahName(pin.surahNumber),
          onTap: () => _navigateToAyah(context, pin),
          onMenuTap: () => _showPinOptions(context, pin),
        );
      },
    );
  }

  /// Navigate directly to the pinned ayah in QuranDetailsPage
  void _navigateToAyah(BuildContext context, PinItemEntity pin) {
    final surah = presenter.getSurahBySerial(pin.surahNumber);
    if (surah != null) {
      context.navigatorPush(
        QuranDetailsPage(surah: surah, initialAyahNumber: pin.ayahNumber),
      );
    }
  }

  /// Show pin options bottom sheet (Edit, Delete)
  Future<void> _showPinOptions(BuildContext context, PinItemEntity pin) async {
    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      // Show CreateFolderBottomSheet to edit folder name and color
      await CreateFolderBottomSheet.show(
        context: context,
        folderType: FolderType.pin,
        initialName: pin.folderName,
        initialColor: pin.folderColor,
        availableColors: constants.availableColors,
        isEdit: true,
        folderId: pin.folderId,
        validationConfig: FolderValidationConfig(
          checkDuplicate: (name, excludeId) async {
            final repo = locate<QuranCollectionRepository>();
            return await repo.isPinFolderNameDuplicate(
              name,
              excludeId: excludeId,
            );
          },
        ),
        onSave: (String name, Color color) {
          presenter.upsertPinFolder(
            folderId: pin.folderId,
            name: name,
            color: color,
          );
        },
      );
    } else if (result == FolderOptionResult.delete) {
      await _confirmDelete(context, pin);
    }
  }

  Future<void> _confirmDelete(BuildContext context, PinItemEntity pin) async {
    await RemoveDialog.show(
      context: context,
      title:
          '${presenter.getSurahName(pin.surahNumber)} : ${context.l10n.ayah} ${pin.ayahNumber}',
      onRemove: () async {
        await presenter.removePin(pin);
      },
    );
  }
}

/// Note list view - displays individual notes
class _NoteListView extends StatelessWidget {
  const _NoteListView({
    required this.presenter,
    required this.notes,
    required this.themeColor,
  });

  final CollectionPresenter presenter;
  final List<NoteEntity> notes;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) {
      return _EmptyState(
        message: context.l10n.noNotesFound,
        themeColor: themeColor,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final NoteEntity note = notes[index];
        return NoteItemCard(
          note: note,
          surahName: presenter.getSurahName(note.surahId),
          onTap: () => _navigateToAyah(context, note),
          onMenuTap: () => _showNoteOptions(context, note),
        );
      },
    );
  }

  /// Navigate directly to the note's ayah in QuranDetailsPage
  void _navigateToAyah(BuildContext context, NoteEntity note) {
    final surah = presenter.getSurahBySerial(note.surahId);
    if (surah != null) {
      context.navigatorPush(
        QuranDetailsPage(surah: surah, initialAyahNumber: note.ayahNumber),
      );
    }
  }

  /// Show note options bottom sheet (Edit, Delete)
  Future<void> _showNoteOptions(BuildContext context, NoteEntity note) async {
    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      // TODO: Implement edit note functionality
      // This would open the CreateNoteBottomSheet with existing note data
    } else if (result == FolderOptionResult.delete) {
      await _confirmDelete(context, note);
    }
  }

  Future<void> _confirmDelete(BuildContext context, NoteEntity note) async {
    await RemoveDialog.show(
      context: context,
      title: note.title,
      onRemove: () async {
        await presenter.deleteNote(note);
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              SvgPath.icBoxSearch,
              width: 80,
              height: 80,
              colorFilter: ColorFilter.mode(
                themeColor.primaryColor.withValues(alpha: 0.6),
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: tenPx),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: themeColor.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
