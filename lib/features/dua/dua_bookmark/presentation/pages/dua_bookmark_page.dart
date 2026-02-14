import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/firebase/auth_service.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_presenter.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_ui_state.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/pages/dua_bookmark_details_page.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/widgets/dua_bookmark_folder_card.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/widgets/dua_bookmark_search_sort_bar.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/folder_options_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/sort_bottom_sheet.dart';
import 'package:one_ummah/features/dua/core/constants/bookmark_colors.dart';
import 'package:one_ummah/features/dua/core/validators/folder_validation_service.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/external_libs/custom_library/sync_with_google_notice.dart';

/// Dua Bookmark page for managing Bookmarks
class DuaBookmarkPage extends StatefulWidget {
  const DuaBookmarkPage({super.key});

  @override
  State<DuaBookmarkPage> createState() => _DuaBookmarkPageState();
}

class _DuaBookmarkPageState extends State<DuaBookmarkPage> {
  late final DuaBookmarkPresenter presenter;

  @override
  void initState() {
    super.initState();
    presenter = locate<DuaBookmarkPresenter>();
    // Load bookmark folders when page is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      presenter.loadBookmarkFolders(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<DuaBookmarkPresenter>(
      presenter: presenter,
      builder: () {
        final DuaBookmarkUiState uiState = presenter.uiState.value;

        return Scaffold(
          appBar: CustomAppBar(
            title: context.l10n.bookmark,
            actions: [
              // Login button
              IconButton(
                onPressed: () async {
                  final authService = locate<AuthService>();
                  if (uiState.isAuthenticated) {
                    await authService.signOut();
                    presenter.setAuthenticated(false);
                    if (context.mounted) {
                      showMessage(message: context.l10n.signedOut);
                    }
                  } else {
                    try {
                      await authService.signIn();
                      presenter.setAuthenticated(true);

                      // Auto-sync after sign-in
                      final syncService = locate<CollectionSyncService>();
                      await syncService.syncAll();

                      if (context.mounted) {
                        showMessage(message: context.l10n.signedIn);
                      }
                    } on AuthException catch (e) {
                      if (context.mounted) {
                        showMessage(
                          message: '${context.l10n.signInFailed}: ${e.message}',
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        showMessage(message: context.l10n.signInFailed);
                      }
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
              gapH10,
              // Search and sort bar
              DuaBookmarkSearchSortBar(
                controller: presenter.searchController,
                onChanged: presenter.onSearchChanged,
                onSortTap: () =>
                    _showSortBottomSheet(context, uiState.sortType),
              ),
              // Bookmark list
              Expanded(
                child: _BookmarkListView(
                  folders: presenter.filteredFolders,
                  themeColor: themeColor,
                  presenter: presenter,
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
    BookmarkSortType currentSort,
  ) async {
    final l10n = context.l10n;
    final BookmarkSortType? result =
        await SortBottomSheet.show<BookmarkSortType>(
          context: context,
          currentSortType: currentSort,
          sortOptions: [
            SortOption(value: BookmarkSortType.byName, label: l10n.sortByName),
            SortOption(
              value: BookmarkSortType.byDate,
              label: l10n.sortByCreatedDate,
            ),
            SortOption(
              value: BookmarkSortType.byLastChanges,
              label: l10n.sortByLastUpdated,
            ),
          ],
        );
    if (result != null) {
      presenter.updateSortType(result);
    }
  }
}

/// Bookmark list view
class _BookmarkListView extends StatelessWidget {
  const _BookmarkListView({
    required this.folders,
    required this.themeColor,
    required this.presenter,
  });

  final List<BookmarkFolderEntity> folders;
  final AppThemeColor themeColor;
  final DuaBookmarkPresenter presenter;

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
        final BookmarkFolderEntity folder = folders[index];
        return DuaBookmarkFolderCard(
          name: folder.name,
          itemCount: folder.bookmarkCount,
          color: folder.color,
          onTap: () {
            if (folder.bookmarkCount > 0) {
              context.navigatorPush(
                DuaBookmarkDetailsPage(
                  folderId: folder.id,
                  folderName: folder.name,
                  folderColor: folder.color,
                ),
              );
            } else {
              showMessage(message: context.l10n.folderIsEmpty);
            }
          },
          // Hide menu for system-default Favourite folder
          onMenuTap: folder.isFavorite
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
    // Don't show options for the default Favourite folder
    if (folder.isFavorite) {
      return;
    }

    final FolderOptionResult? result = await FolderOptionsBottomSheet.show(
      context: context,
    );

    if (!context.mounted) return;

    if (result == FolderOptionResult.edit) {
      presenter.initializeCreateFolderMode(
        name: folder.name,
        color: folder.color,
        isEdit: true,
        editingFolderId: folder.id,
      );
      await CreateFolderBottomSheet.show(
        context: context,
        folderType: FolderType.bookmark,
        initialName: folder.name,
        initialColor: folder.color,
        availableColors: BookmarkColors.defaultColors,
        isEdit: true,
        folderId: folder.id,
        validationConfig: FolderValidationConfig(
          validate: (name) => FolderValidationService.validateName(name),
        ),
        onSave: (String name, Color color) {
          presenter.updateBookmarkFolder(
            context: context,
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
          await presenter.deleteBookmarkFolder(context: context, id: folder.id);
        },
      );
    }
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
