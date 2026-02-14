import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart'
    hide fortyEightPx, fiftyPx;
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart'
    hide sixteenPx, twelvePx, fortyFourPx;
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/draggable_custom_bottom_sheet/draggable_custom_bottom_sheet.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/src/user_input_field_widget.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/domain/entities/base_folder_entity.dart';

/// Result enum for the collection selector bottom sheet
enum CollectionSelectorResult { none, createFolder }

/// Selection mode for the collection selector
enum SelectionMode {
  /// Multiple folders can be selected (bookmarks)
  multiple,

  /// Only one folder can be selected (pins)
  single,
}

/// Configuration for the collection selector bottom sheet
class CollectionSelectorConfig<T extends BaseFolderEntity> {
  /// Title of the bottom sheet
  final String title;

  /// Selection mode (single or multiple)
  final SelectionMode selectionMode;

  /// Icon path for the folder/pin icon
  final String iconPath;

  /// Icon size
  final double iconSize;

  /// Empty state message when no folders exist
  final String emptyFoldersMessage;

  /// Empty state message when search returns no results
  final String noResultsMessage;

  /// List of available folders
  final List<T> folders;

  /// Currently selected folder IDs (for multiple selection)
  final Set<int>? selectedFolderIds;

  /// Currently selected folder ID (for single selection)
  final int? selectedFolderId;

  /// Callback when folders are selected/saved
  final Future<void> Function(dynamic selection)? onSave;

  /// Callback to load/refresh folders
  final Future<List<T>> Function()? onLoadFolders;

  /// Callback to create a new folder
  final Future<T?> Function()? onCreateFolder;

  /// Optional callback when done is pressed (for additional actions)
  final Function()? onDone;

  const CollectionSelectorConfig({
    required this.title,
    required this.selectionMode,
    required this.iconPath,
    required this.iconSize,
    required this.emptyFoldersMessage,
    required this.noResultsMessage,
    required this.folders,
    this.selectedFolderIds,
    this.selectedFolderId,
    this.onSave,
    this.onLoadFolders,
    this.onCreateFolder,
    this.onDone,
  });
}

/// Generic collection selector bottom sheet for bookmarks and pins
///
/// This widget provides a unified interface for selecting folders across
/// different features (Quran, Hadith, Dua) and types (bookmarks, pins).
///
/// Example usage for bookmarks:
/// ```dart
/// await CollectionSelectorBottomSheet.show<BookmarkFolderEntity>(
///   context: context,
///   config: CollectionSelectorConfig(
///     title: 'Bookmarks',
///     selectionMode: SelectionMode.multiple,
///     iconPath: SvgPath.icFolder,
///     iconSize: 24,
///     folders: folders,
///     selectedFolderIds: selectedIds,
///     onSave: (selection) async {
///       // Save logic
///     },
///   ),
/// );
/// ```
class CollectionSelectorBottomSheet<T extends BaseFolderEntity>
    extends StatelessWidget {
  final CollectionSelectorConfig<T> config;

  const CollectionSelectorBottomSheet({super.key, required this.config});

  static Future<void> show<T extends BaseFolderEntity>({
    required BuildContext context,
    required CollectionSelectorConfig<T> config,
  }) async {
    final BuildContext effectiveContext = Get.context ?? context;

    if (!effectiveContext.mounted) return;

    List<T> folders = config.folders;
    Set<int> selectedFolderIds = Set<int>.from(config.selectedFolderIds ?? {});
    int? selectedFolderId = config.selectedFolderId;

    while (effectiveContext.mounted) {
      final CollectionSelectorResult? result =
          await DraggableCustomBottomSheet.show<CollectionSelectorResult?>(
            context: effectiveContext,
            title: config.title,
            backgroundColor: AppColor.white,
            child: CollectionSelectorBottomSheet<T>(
              key: ValueKey(
                'CollectionSelector_${config.title}_${folders.length}',
              ),
              config: CollectionSelectorConfig<T>(
                title: config.title,
                selectionMode: config.selectionMode,
                iconPath: config.iconPath,
                iconSize: config.iconSize,
                emptyFoldersMessage: config.emptyFoldersMessage,
                noResultsMessage: config.noResultsMessage,
                folders: folders,
                selectedFolderIds: selectedFolderIds,
                selectedFolderId: selectedFolderId,
                onSave: config.onSave,
                onLoadFolders: config.onLoadFolders,
                onCreateFolder: config.onCreateFolder,
                onDone: config.onDone,
              ),
            ),
            initialChildSize: 0.88,
            minChildSize: 0.4,
          );

      if (!effectiveContext.mounted) return;

      if (result == CollectionSelectorResult.createFolder) {
        // Call the create folder callback
        if (config.onCreateFolder != null) {
          final T? newFolder = await config.onCreateFolder!();

          if (!effectiveContext.mounted) return;

          // Reload folders
          if (config.onLoadFolders != null) {
            folders = await config.onLoadFolders!();
          }

          // Auto-select the newly created folder
          if (newFolder != null) {
            if (config.selectionMode == SelectionMode.multiple) {
              selectedFolderIds.add(newFolder.id);
            } else {
              selectedFolderId = newFolder.id;
            }
          }
        }

        continue;
      }

      break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _CollectionSelectorContent<T>(config: config);
  }
}

class _CollectionSelectorContent<T extends BaseFolderEntity>
    extends StatefulWidget {
  final CollectionSelectorConfig<T> config;

  const _CollectionSelectorContent({required this.config});

  @override
  State<_CollectionSelectorContent<T>> createState() =>
      _CollectionSelectorContentState<T>();
}

class _CollectionSelectorContentState<T extends BaseFolderEntity>
    extends State<_CollectionSelectorContent<T>> {
  late TextEditingController _searchController;
  late Set<int> _selectedFolderIds;
  late int? _selectedFolderId;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();

    if (widget.config.selectionMode == SelectionMode.multiple) {
      _selectedFolderIds = Set<int>.from(widget.config.selectedFolderIds ?? {});
    } else {
      _selectedFolderId = widget.config.selectedFolderId;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<T> get _filteredFolders {
    final String query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      return widget.config.folders;
    }
    return widget.config.folders
        .where((folder) => folder.name.toLowerCase().contains(query))
        .toList();
  }

  void _toggleFolderSelection(int folderId) {
    setState(() {
      if (widget.config.selectionMode == SelectionMode.multiple) {
        if (_selectedFolderIds.contains(folderId)) {
          _selectedFolderIds.remove(folderId);
        } else {
          _selectedFolderIds.add(folderId);
        }
      } else {
        // For single selection (pins), toggle the selection
        if (_selectedFolderId == folderId) {
          _selectedFolderId = null;
        } else {
          _selectedFolderId = folderId;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final List<T> filteredFolders = _filteredFolders;

    return Padding(
      padding: paddingH12,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  gapH10,
                  UserInputField(
                    textEditingController: _searchController,
                    borderColor: themeColor.borderColor,
                    fillColor: themeColor.completedTextColor,
                    prefixIconPath: SvgPath.icSearch,
                    hintText: context.l10n.searchFolderName,
                    onChanged: (value) => setState(() {}),
                  ),
                  gapH16,
                  Expanded(
                    child: filteredFolders.isEmpty
                        ? Center(
                            child: Text(
                              _searchController.text.isEmpty
                                  ? widget.config.emptyFoldersMessage
                                  : widget.config.noResultsMessage,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: themeColor.textSecondaryColor,
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: filteredFolders.length,
                            padding: const EdgeInsets.only(bottom: 30),
                            itemBuilder: (context, index) {
                              final T folder = filteredFolders[index];
                              final bool isSelected =
                                  widget.config.selectionMode ==
                                      SelectionMode.multiple
                                  ? _selectedFolderIds.contains(folder.id)
                                  : _selectedFolderId == folder.id;

                              // Use checkbox for multiple selection, radio for single
                              if (widget.config.selectionMode ==
                                  SelectionMode.multiple) {
                                return ActionListTile.svgWithCheckbox(
                                  title: folder.name,
                                  iconPath: widget.config.iconPath,
                                  checkboxValue: isSelected,
                                  theme: ActionListTileTheme(
                                    padding: EdgeInsets.zero,
                                    iconColor: Color(folder.colorValue),
                                    iconSize: widget.config.iconSize,
                                    textStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.labelSmallFontSize,
                                    ),
                                  ),
                                  onCheckboxChanged: (value) {
                                    _toggleFolderSelection(folder.id);
                                  },
                                );
                              } else {
                                return ActionListTile.svgWithRadio(
                                  title: folder.name,
                                  iconPath: widget.config.iconPath,
                                  radioValue: true,
                                  radioGroupValue: isSelected,
                                  theme: ActionListTileTheme(
                                    padding: EdgeInsets.zero,
                                    iconColor: Color(folder.colorValue),
                                    iconSize: widget.config.iconSize,
                                    textStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.labelSmallFontSize,
                                    ),
                                  ),
                                  onRadioChanged: (value) {
                                    _toggleFolderSelection(folder.id);
                                  },
                                );
                              }
                            },
                          ),
                  ),
                ],
              ),
            ),

            TwoWayActionButton(
              theme: theme,
              cancelButtonTitle: context.l10n.createNew,
              submitButtonTitle: context.l10n.ok,
              buttonRadius: twelvePx,
              buttonHeight: fiftyPx,
              cancelButtonBgColor: themeColor.primaryColor.withValues(
                alpha: 0.1,
              ),
              onSubmitButtonTap: () async {
                // Save the selection
                if (widget.config.onSave != null) {
                  if (widget.config.selectionMode == SelectionMode.multiple) {
                    await widget.config.onSave!(_selectedFolderIds.toList());
                  } else {
                    await widget.config.onSave!(_selectedFolderId);
                  }
                }

                // Call additional onDone callback if provided
                widget.config.onDone?.call();

                if (context.mounted) {
                  context.navigatorPop();
                }
              },
              onCancelButtonTap: () async {
                // Pop this bottom sheet with createFolder result
                if (context.mounted) {
                  context.navigatorPop(
                    result: CollectionSelectorResult.createFolder,
                  );
                }
              },
            ),
            gapH18,
          ],
        ),
      ),
    );
  }
}
