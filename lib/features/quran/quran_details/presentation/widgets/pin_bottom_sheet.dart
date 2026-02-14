import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/pin_folder_entity.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/collection_selector_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/create_folder_bottom_sheet.dart';

/// Quran pin bottom sheet widget
class PinBottomSheet {
  /// Shows the pin selection bottom sheet for an ayah
  static Future<void> show({
    required BuildContext context,
    required int surahNumber,
    required int ayahNumber,
    Function()? onDone,
    Future<void> Function()? onCreateNew,
  }) async {
    if (!context.mounted) return;

    final repo = locate<QuranCollectionRepository>();
    List<PinFolderEntity> folders = await repo.getPinFolders();
    int? selectedFolderId = await repo.getPinFolderIdForAyah(
      surahNumber: surahNumber,
      ayahNumber: ayahNumber,
    );

    // Store the original database selection to correctly detect changes
    final int? originalDatabaseId = selectedFolderId;

    if (!context.mounted) return;

    await CollectionSelectorBottomSheet.show<PinFolderEntity>(
      context: context,
      config: CollectionSelectorConfig<PinFolderEntity>(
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

          // Use original database ID for change detection
          final hasChanges = currentSelection != originalDatabaseId;

          await repo.savePinToAyah(
            surahNumber: surahNumber,
            ayahNumber: ayahNumber,
            folderId: currentSelection,
          );

          // Show appropriate toast message
          if (hasChanges && context.mounted) {
            if (currentSelection == null && originalDatabaseId != null) {
              showMessage(message: context.l10n.pinRemoved);
            } else if (currentSelection != null) {
              showMessage(message: context.l10n.pinSaved);
            }
          }
        },
        onLoadFolders: () async {
          return await repo.getPinFolders();
        },
        onCreateFolder: () async {
          PinFolderEntity? newFolder;

          if (onCreateNew != null) {
            await onCreateNew();
          } else {
            await CreateFolderBottomSheet.show(
              context: context,
              folderType: FolderType.pin,
              initialName: '',
              initialColor: null,
              availableColors: constants.availableColors,
              validationConfig: FolderValidationConfig(
                checkDuplicate: (name, excludeId) async {
                  return await repo.isPinFolderNameDuplicate(
                    name,
                    excludeId: excludeId,
                  );
                },
              ),
              onSave: (String name, Color color) async {
                newFolder = await repo.upsertPinFolder(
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
