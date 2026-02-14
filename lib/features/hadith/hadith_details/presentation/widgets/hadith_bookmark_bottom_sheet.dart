import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/bookmark_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Hadith bookmark bottom sheet widget
class HadithBookmarkBottomSheet {
  /// Shows the bookmark selection bottom sheet for a hadith
  static Future<void> show({
    required BuildContext context,
    required int hadithId,
    required String bookName,
    required int chapterId,
    Function()? onDone,
  }) async {
    if (!context.mounted) return;

    final bookmarkRepo = locate<HadithBookmarkRepository>();

    // Load all folders
    List<HadithBookmarkFolderEntity> folders = await bookmarkRepo
        .getAllBookmarkFolders();

    // Load existing bookmarks for this hadith
    final existingBookmarks = await bookmarkRepo.getBookmarksForHadith(
      hadithId: hadithId,
      bookName: bookName,
      chapterId: chapterId,
    );

    final selectedFolderIds = existingBookmarks.map((b) => b.folderId).toSet();

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<HadithBookmarkFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<HadithBookmarkFolderEntity>(
        title: context.l10n.bookmarks,
        selectionMode: SelectionMode.multiple,
        iconPath: SvgPath.icFolder,
        iconSize: 24,
        emptyFoldersMessage: context.l10n.noFoldersYet,
        noResultsMessage: context.l10n.noFoldersFoundSearch,
        folders: folders,
        selectedFolderIds: selectedFolderIds,
        onSave: (selection) async {
          final List<int> selectedIds = selection as List<int>;

          // Save selected folders for the hadith
          await bookmarkRepo.saveBookmarksForHadith(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            selectedFolderIds: selectedIds.toSet(),
          );
        },
        onLoadFolders: () async {
          return await bookmarkRepo.getAllBookmarkFolders();
        },
        onCreateFolder: () async {
          HadithBookmarkFolderEntity? newFolder;
          int? newFolderId;

          await CreateFolderBottomSheet.show(
            context: context,
            folderType: FolderType.bookmark,
            initialName: '',
            initialColor: null,
            availableColors: constants.availableColors,
            onSave: (String name, Color color) async {
              // Persist the new folder via repository
              newFolderId = await bookmarkRepo.createBookmarkFolder(
                name: name,
                colorValue: color.toColorValue(),
              );
            },
          );

          if (newFolderId != null) {
            // Reload folders and find the newly created one
            final updatedFolders = await bookmarkRepo.getAllBookmarkFolders();
            newFolder = updatedFolders.firstWhere(
              (f) => f.id == newFolderId,
              orElse: () => updatedFolders.last,
            );

            // Auto-save so the hadith is immediately added to the new folder
            await bookmarkRepo.saveBookmarksForHadith(
              hadithId: hadithId,
              bookName: bookName,
              chapterId: chapterId,
              selectedFolderIds: {...selectedFolderIds, newFolderId!},
            );
          }

          return newFolder;
        },
        onDone: onDone,
      ),
    );
  }
}
