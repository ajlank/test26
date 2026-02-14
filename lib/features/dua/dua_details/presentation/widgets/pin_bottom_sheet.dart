import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/core/constants/bookmark_colors.dart';
import 'package:one_ummah/features/dua/core/validators/folder_validation_service.dart';
import 'package:one_ummah/features/dua/dua_pin/data/datasources/dua_pin_datasource.dart';
import 'package:one_ummah/features/dua/dua_pin/domain/entities/dua_pin_folder_entity.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Dua pin bottom sheet widget
class DuaPinBottomSheet {
  /// Shows the pin selection bottom sheet for a dua
  static Future<void> show({
    required BuildContext context,
    required int duaId,
    Function()? onDone,
  }) async {
    if (!context.mounted) return;

    final DuaPinDataSource pinDataSource = locate<DuaPinDataSource>();

    // Load folders and find currently pinned folder
    List<DuaPinFolderEntity> folders = await pinDataSource.getAllPinFolders();
    int? selectedFolderId;

    // Find if this dua is already pinned to any folder
    for (final folder in folders) {
      final isPinned = await pinDataSource.isDuaPinned(
        duaId: duaId,
        folderId: folder.id,
      );
      if (isPinned) {
        selectedFolderId = folder.id;
        break;
      }
    }

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<DuaPinFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<DuaPinFolderEntity>(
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

          if (currentSelection != null) {
            // First, remove pin from all other folders
            for (final folder in folders) {
              final isPinned = await pinDataSource.isDuaPinned(
                duaId: duaId,
                folderId: folder.id,
              );
              if (isPinned && folder.id != currentSelection) {
                await pinDataSource.removeDuaFromPin(
                  duaId: duaId,
                  folderId: folder.id,
                );
              }
            }

            // Then add to the selected folder
            final isAlreadyPinned = await pinDataSource.isDuaPinned(
              duaId: duaId,
              folderId: currentSelection,
            );
            if (!isAlreadyPinned) {
              await pinDataSource.addDuaToPin(
                duaId: duaId,
                folderId: currentSelection,
              );
            }
          } else {
            // If no folder selected, remove from all folders (unpin)
            for (final folder in folders) {
              final isPinned = await pinDataSource.isDuaPinned(
                duaId: duaId,
                folderId: folder.id,
              );
              if (isPinned) {
                await pinDataSource.removeDuaFromPin(
                  duaId: duaId,
                  folderId: folder.id,
                );
              }
            }
          }
        },
        onLoadFolders: () async {
          return await pinDataSource.getAllPinFolders();
        },
        onCreateFolder: () async {
          DuaPinFolderEntity? newFolder;
          int? newFolderId;

          await CreateFolderBottomSheet.show(
            context: context,
            folderType: FolderType.pin,
            initialName: '',
            initialColor: null,
            availableColors: BookmarkColors.defaultColors,
            validationConfig: FolderValidationConfig(
              validate: (name) => FolderValidationService.validateName(name),
            ),
            onSave: (String name, Color color) async {
              newFolderId = await pinDataSource.createPinFolder(
                name: name,
                colorValue: color.toARGB32(),
              );
            },
          );

          if (newFolderId != null) {
            // Reload folders and find the newly created one
            final updatedFolders = await pinDataSource.getAllPinFolders();
            newFolder = updatedFolders.firstWhere(
              (f) => f.id == newFolderId,
              orElse: () => updatedFolders.last,
            );
          }

          return newFolder;
        },
        onDone: onDone,
      ),
    );
  }
}
