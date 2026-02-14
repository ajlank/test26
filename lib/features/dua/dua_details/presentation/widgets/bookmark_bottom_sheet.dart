import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/core/constants/bookmark_colors.dart';
import 'package:one_ummah/features/dua/core/validators/folder_validation_service.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_presenter.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Dua bookmark bottom sheet widget
class BookmarkBottomSheet {
  /// Shows the bookmark selection bottom sheet for a dua
  static Future<void> show({
    required BuildContext context,
    int? duaId,
    Function()? onDone,
  }) async {
    if (!context.mounted) return;

    final DuaBookmarkPresenter presenter = locate<DuaBookmarkPresenter>();

    // Load folders from database
    await presenter.loadBookmarkFolders(context: context, duaId: duaId);

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<BookmarkFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<BookmarkFolderEntity>(
        title: context.l10n.bookmarks,
        selectionMode: SelectionMode.multiple,
        iconPath: SvgPath.icFolder,
        iconSize: 19,
        emptyFoldersMessage: context.l10n.noFoldersYet,
        noResultsMessage: context.l10n.noFoldersFoundSearch,
        folders: presenter.filteredFolders,
        selectedFolderIds: presenter.currentUiState.selectedFolderIds,
        onSave: (selection) async {
          // Save selected folders for the dua
          if (duaId != null && context.mounted) {
            // Update the presenter's selected folders
            final List<int> selectedIds = selection as List<int>;
            for (final id in selectedIds) {
              if (!presenter.currentUiState.selectedFolderIds.contains(id)) {
                presenter.toggleBookmarkSelection(id);
              }
            }
            // Remove unselected folders
            final currentIds = presenter.currentUiState.selectedFolderIds
                .toList();
            for (final id in currentIds) {
              if (!selectedIds.contains(id)) {
                presenter.toggleBookmarkSelection(id);
              }
            }

            await presenter.saveBookmarksForDua(context: context, duaId: duaId);
          }
        },
        onLoadFolders: () async {
          await presenter.loadBookmarkFolders(context: context, duaId: duaId);
          return presenter.filteredFolders;
        },
        onCreateFolder: () async {
          BookmarkFolderEntity? newFolder;

          await CreateFolderBottomSheet.show(
            context: context,
            folderType: FolderType.bookmark,
            initialName: '',
            initialColor: null,
            availableColors: BookmarkColors.defaultColors,
            validationConfig: FolderValidationConfig(
              validate: (name) => FolderValidationService.validateName(name),
            ),
            onSave: (String name, Color color) async {
              await presenter.createBookmarkFolderAndSelect(
                context: context,
                name: name,
                color: color,
                duaId: duaId,
              );
              // Get the newly created folder
              final folders = presenter.filteredFolders;
              if (folders.isNotEmpty) {
                newFolder = folders.last;
              }
            },
          );

          return newFolder;
        },
        onDone: onDone,
      ),
    );
  }
}
