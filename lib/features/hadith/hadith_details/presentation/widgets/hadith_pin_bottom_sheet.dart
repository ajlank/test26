import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/hadith_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Hadith pin bottom sheet widget
class HadithPinBottomSheet {
  /// Shows the pin selection bottom sheet for a hadith
  static Future<void> show({
    required BuildContext context,
    required int hadithId,
    required String bookName,
    required int chapterId,
    Function()? onDone,
  }) async {
    if (!context.mounted) return;

    final pinRepo = locate<HadithPinRepository>();

    // Find which folder (if any) contains this hadith
    List<HadithPinFolderEntity> folders = await pinRepo.getAllPinFolders();
    int? selectedFolderId;

    for (final folder in folders) {
      final isPinned = await pinRepo.isHadithPinned(
        hadithId: hadithId,
        bookName: bookName,
        chapterId: chapterId,
        folderId: folder.id,
      );
      if (isPinned) {
        selectedFolderId = folder.id;
        break;
      }
    }

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<HadithPinFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<HadithPinFolderEntity>(
        title: context.l10n.pins,
        selectionMode: SelectionMode.single,
        iconPath: SvgPath.icPin,
        iconSize: 26,
        emptyFoldersMessage: context.l10n.noPinFoldersYet,
        noResultsMessage: context.l10n.noFoldersFoundSearch,
        folders: folders,
        selectedFolderId: selectedFolderId,
        onSave: (selection) async {
          final int? currentSelection = selection as int?;

          // Save selected folder for the hadith
          await pinRepo.savePinForHadith(
            hadithId: hadithId,
            bookName: bookName,
            chapterId: chapterId,
            selectedFolderId: currentSelection,
          );
        },
        onLoadFolders: () async {
          return await pinRepo.getAllPinFolders();
        },
        onCreateFolder: () async {
          HadithPinFolderEntity? newFolder;
          int? newFolderId;

          await CreateFolderBottomSheet.show(
            context: context,
            folderType: FolderType.pin,
            initialName: '',
            initialColor: null,
            availableColors: constants.availableColors,
            onSave: (String name, Color color) async {
              // Persist the new folder via repository
              newFolderId = await pinRepo.createPinFolder(
                name: name,
                colorValue: color.toColorValue(),
              );
            },
          );

          if (newFolderId != null) {
            // Reload folders and find the newly created one
            final updatedFolders = await pinRepo.getAllPinFolders();
            newFolder = updatedFolders.firstWhere(
              (f) => f.id == newFolderId,
              orElse: () => updatedFolders.last,
            );

            // Auto-save so the hadith is immediately pinned to the new folder
            await pinRepo.savePinForHadith(
              hadithId: hadithId,
              bookName: bookName,
              chapterId: chapterId,
              selectedFolderId: newFolderId,
            );
          }

          return newFolder;
        },
        onDone: onDone,
      ),
    );
  }
}
