import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Quran bookmark bottom sheet widget
class BookmarkBottomSheet {
  /// Shows the bookmark selection bottom sheet for an ayah
  static Future<void> show({
    required BuildContext context,
    int? surahNumber,
    int? ayahNumber,
    int? duaId,
    Function()? onDone,
    Future<void> Function()? onCreateNew,
  }) async {
    if (!context.mounted) return;

    if (duaId == null && (surahNumber == null || ayahNumber == null)) {
      throw ArgumentError('Provide either duaId or (surahNumber, ayahNumber).');
    }

    final repo = locate<QuranCollectionRepository>();
    List<BookmarkFolderEntity> folders = await repo.getBookmarkFolders();
    final selectedIds = (surahNumber != null && ayahNumber != null)
        ? (await repo.getBookmarkFolderIdsForAyah(
            surahNumber: surahNumber,
            ayahNumber: ayahNumber,
          )).toSet()
        : <int>{};

    // Store the original database selection to correctly detect changes
    final Set<int> originalDatabaseIds = Set<int>.from(selectedIds);

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<BookmarkFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<BookmarkFolderEntity>(
        title: context.l10n.bookmarks,
        
        selectionMode: SelectionMode.multiple,
        iconPath: SvgPath.icFolder,
        iconSize: 24,
        emptyFoldersMessage: context.l10n.noFoldersYet,
        noResultsMessage: context.l10n.noFoldersFoundSearch,
        folders: folders,
        selectedFolderIds: selectedIds,
        onSave: (selection) async {
          if (surahNumber != null && ayahNumber != null && context.mounted) {
            final List<int> selectedFolderIds = selection as List<int>;

            final hasChanges =
                selectedFolderIds.length != originalDatabaseIds.length ||
                !selectedFolderIds.toSet().containsAll(originalDatabaseIds);

            await repo.saveBookmarksToAyah(
              surahNumber: surahNumber,
              ayahNumber: ayahNumber,
              folderIds: selectedFolderIds,
            );

            // Show appropriate toast message
            if (hasChanges && context.mounted) {
              if (selectedFolderIds.isEmpty && originalDatabaseIds.isNotEmpty) {
                showMessage(message: context.l10n.bookmarkRemoved);
              } else if (selectedFolderIds.isNotEmpty) {
                showMessage(message: context.l10n.bookmarkSaved);
              }
            }
          }
        },
        onLoadFolders: () async {
          return await repo.getBookmarkFolders();
        },
        onCreateFolder: () async {
          BookmarkFolderEntity? newFolder;

          if (onCreateNew != null) {
            await onCreateNew();
          } else {
            await CreateFolderBottomSheet.show(
              context: context,
              folderType: FolderType.bookmark,
              initialName: '',
              initialColor: null,
              availableColors: constants.availableColors,
              validationConfig: FolderValidationConfig(
                checkDuplicate: (name, excludeId) async {
                  return await repo.isBookmarkFolderNameDuplicate(
                    name,
                    excludeId: excludeId,
                  );
                },
              ),
              onSave: (String name, Color color) async {
                newFolder = await repo.upsertBookmarkFolder(
                  name: name,
                  color: color,
                );
              },
            );
          }

          return newFolder;
        },
        onDone: onDone,
      ),
    );
  }
}
