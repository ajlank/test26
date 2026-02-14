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

enum CollectionBottomSheetResult { none, createFolder }

enum CollectionType { bookmark, pin }

/// A generic bottom sheet for managing collections (bookmarks or pins) of any content type.
/// Supports both multi-select (bookmarks) and single-select (pins) modes.
///
/// Generic type [T] represents the folder entity type.
class CollectionBottomSheet<T> extends StatelessWidget {
  final String title;
  final CollectionType collectionType;
  final Function()? onDone;
  final List<T>? initialFolders;

  /// For bookmarks (multi-select): Set of selected folder IDs
  final Set<int>? initialSelectedFolderIds;

  /// For pins (single-select): Single selected folder ID
  final int? initialSelectedFolderId;

  /// Optional: Original database selection for change tracking
  final Set<int>? originalDatabaseSelectedIds;
  final int? originalDatabaseSelectedId;

  /// Callbacks to extract data from folder entity
  final int Function(T folder) getFolderId;
  final String Function(T folder) getFolderName;
  final Color Function(T folder) getFolderColor;

  /// Callback to save selections
  final Future<void> Function(dynamic selection) onSave;

  /// Optional empty state widget
  final Widget Function(BuildContext context, bool isSearchEmpty)?
  emptyStateBuilder;

  const CollectionBottomSheet({
    super.key,
    required this.title,
    required this.collectionType,
    this.onDone,
    this.initialFolders,
    this.initialSelectedFolderIds,
    this.initialSelectedFolderId,
    this.originalDatabaseSelectedIds,
    this.originalDatabaseSelectedId,
    required this.getFolderId,
    required this.getFolderName,
    required this.getFolderColor,
    required this.onSave,
    this.emptyStateBuilder,
  });

  /// Generic show method with type safety.
  /// Returns Future of void and handles the create folder loop internally.
  static Future<void> show<T>({
    required BuildContext context,
    required String title,
    required CollectionType collectionType,
    Function()? onDone,

    /// Callback to load folders from database
    required Future<List<T>> Function() loadFolders,

    /// Callback to load current selection from database
    /// For bookmarks: returns Set<int>
    /// For pins: returns int?
    required Future<dynamic> Function() loadSelection,

    /// Callback to show create folder bottom sheet
    required Future<T?> Function(BuildContext context) showCreateFolder,

    /// Callbacks to extract data from folder entity
    required int Function(T folder) getFolderId,
    required String Function(T folder) getFolderName,
    required Color Function(T folder) getFolderColor,

    /// Callback to save selections
    /// For bookmarks: receives Set<int>
    /// For pins: receives int?
    required Future<void> Function(dynamic selection) onSave,

    /// Optional: Callback to check if item exists in folder (for pins)
    Future<bool> Function(T folder)? checkItemInFolder,

    /// Optional empty state widget builder
    Widget Function(BuildContext context, bool isSearchEmpty)?
    emptyStateBuilder,
  }) async {
    final BuildContext effectiveContext = Get.context ?? context;

    if (!effectiveContext.mounted) return;

    List<T> folders = await loadFolders();
    dynamic selection = await loadSelection();

    if (!effectiveContext.mounted) return;

    // Store original selection for change tracking
    final dynamic originalSelection = collectionType == CollectionType.bookmark
        ? (selection as Set<int>?)?.toSet() ?? <int>{}
        : selection;

    while (effectiveContext.mounted) {
      final CollectionBottomSheetResult? result =
          await DraggableCustomBottomSheet.show<CollectionBottomSheetResult?>(
            context: effectiveContext,
            title: title,
            backgroundColor: AppColor.white,
            child: CollectionBottomSheet<T>(
              key: ValueKey('CollectionBottomSheet_${folders.length}'),
              title: title,
              collectionType: collectionType,
              onDone: onDone,
              initialFolders: folders,
              initialSelectedFolderIds:
                  collectionType == CollectionType.bookmark
                  ? selection as Set<int>?
                  : null,
              initialSelectedFolderId: collectionType == CollectionType.pin
                  ? selection as int?
                  : null,
              originalDatabaseSelectedIds:
                  collectionType == CollectionType.bookmark
                  ? originalSelection as Set<int>?
                  : null,
              originalDatabaseSelectedId: collectionType == CollectionType.pin
                  ? originalSelection as int?
                  : null,
              getFolderId: getFolderId,
              getFolderName: getFolderName,
              getFolderColor: getFolderColor,
              onSave: onSave,
              emptyStateBuilder: emptyStateBuilder,
            ),
            initialChildSize: 0.88,
            minChildSize: 0.4,
          );

      if (!effectiveContext.mounted) {
        return;
      }

      if (result == CollectionBottomSheetResult.createFolder) {
        final T? newFolder = await showCreateFolder(effectiveContext);

        if (!effectiveContext.mounted) {
          return;
        }

        // Reload folders
        folders = await loadFolders();

        // Auto-select newly created folder
        if (newFolder != null) {
          if (collectionType == CollectionType.bookmark) {
            (selection as Set<int>).add(getFolderId(newFolder));
          } else {
            selection = getFolderId(newFolder);
          }
        }

        continue;
      }

      break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _CollectionBottomSheetContent<T>(
      title: title,
      collectionType: collectionType,
      onDone: onDone,
      initialFolders: initialFolders,
      initialSelectedFolderIds: initialSelectedFolderIds,
      initialSelectedFolderId: initialSelectedFolderId,
      originalDatabaseSelectedIds: originalDatabaseSelectedIds,
      originalDatabaseSelectedId: originalDatabaseSelectedId,
      getFolderId: getFolderId,
      getFolderName: getFolderName,
      getFolderColor: getFolderColor,
      onSave: onSave,
      emptyStateBuilder: emptyStateBuilder,
    );
  }
}

class _CollectionBottomSheetContent<T> extends StatefulWidget {
  final String title;
  final CollectionType collectionType;
  final Function()? onDone;
  final List<T>? initialFolders;
  final Set<int>? initialSelectedFolderIds;
  final int? initialSelectedFolderId;
  final Set<int>? originalDatabaseSelectedIds;
  final int? originalDatabaseSelectedId;
  final int Function(T folder) getFolderId;
  final String Function(T folder) getFolderName;
  final Color Function(T folder) getFolderColor;
  final Future<void> Function(dynamic selection) onSave;
  final Widget Function(BuildContext context, bool isSearchEmpty)?
  emptyStateBuilder;

  const _CollectionBottomSheetContent({
    required this.title,
    required this.collectionType,
    this.onDone,
    this.initialFolders,
    this.initialSelectedFolderIds,
    this.initialSelectedFolderId,
    this.originalDatabaseSelectedIds,
    this.originalDatabaseSelectedId,
    required this.getFolderId,
    required this.getFolderName,
    required this.getFolderColor,
    required this.onSave,
    this.emptyStateBuilder,
  });

  @override
  State<_CollectionBottomSheetContent<T>> createState() =>
      _CollectionBottomSheetContentState<T>();
}

class _CollectionBottomSheetContentState<T>
    extends State<_CollectionBottomSheetContent<T>> {
  late TextEditingController _searchController;
  late List<T> _folders;
  late Set<int> _selectedFolderIds;
  int? _selectedFolderId;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _folders = widget.initialFolders ?? [];

    if (widget.collectionType == CollectionType.bookmark) {
      _selectedFolderIds = Set<int>.from(widget.initialSelectedFolderIds ?? {});
    } else {
      _selectedFolderId = widget.initialSelectedFolderId;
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
      return _folders;
    }
    return _folders
        .where(
          (folder) =>
              widget.getFolderName(folder).toLowerCase().contains(query),
        )
        .toList();
  }

  void _toggleFolderSelection(int folderId) {
    setState(() {
      if (widget.collectionType == CollectionType.bookmark) {
        if (_selectedFolderIds.contains(folderId)) {
          _selectedFolderIds.remove(folderId);
        } else {
          _selectedFolderIds.add(folderId);
        }
      } else {
        // For pins: toggle selection - if same folder is tapped again, unpin
        if (_selectedFolderId == folderId) {
          _selectedFolderId = null;
        } else {
          _selectedFolderId = folderId;
        }
      }
    });
  }

  Widget _buildEmptyState(ThemeData theme, AppThemeColor themeColor) {
    if (widget.emptyStateBuilder != null) {
      return widget.emptyStateBuilder!(context, _searchController.text.isEmpty);
    }

    // Default empty state
    final String message = _searchController.text.isEmpty
        ? widget.collectionType == CollectionType.bookmark
              ? 'No folders yet.\nCreate one to get started!'
              : 'No pin folders yet.\nCreate one to get started!'
        : 'No folders found.\nTry a different search.';

    return Center(
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: themeColor.textSecondaryColor,
        ),
      ),
    );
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
                    borderColor: themeColor.primaryColor,
                    fillColor: themeColor.completedTextColor,
                    prefixIconPath: SvgPath.icSearch,
                    hintText: context.l10n.searchFolderName,
                    onChanged: (value) => setState(() {}),
                  ),
                  gapH16,
                  Expanded(
                    child: filteredFolders.isEmpty
                        ? _buildEmptyState(theme, themeColor)
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: filteredFolders.length,
                            padding: const EdgeInsets.only(bottom: 30),
                            itemBuilder: (context, index) {
                              final T folder = filteredFolders[index];
                              final int folderId = widget.getFolderId(folder);
                              final String folderName = widget.getFolderName(
                                folder,
                              );
                              final Color folderColor = widget.getFolderColor(
                                folder,
                              );

                              if (widget.collectionType ==
                                  CollectionType.bookmark) {
                                final bool isSelected = _selectedFolderIds
                                    .contains(folderId);

                                return ActionListTile.svgWithCheckbox(
                                  title: folderName,
                                  iconPath: SvgPath.icFolder,
                                  checkboxValue: isSelected,
                                  theme: ActionListTileTheme(
                                    padding: EdgeInsets.zero,
                                    iconColor: folderColor,
                                    iconSize: 24,
                                    textStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.labelSmallFontSize,
                                    ),
                                  ),
                                  onCheckboxChanged: (value) {
                                    _toggleFolderSelection(folderId);
                                  },
                                );
                              } else {
                                final bool isSelected =
                                    _selectedFolderId == folderId;

                                return ActionListTile.svgWithRadio(
                                  title: folderName,
                                  iconPath: SvgPath.icPin,
                                  radioValue: true,
                                  radioGroupValue: isSelected,
                                  theme: ActionListTileTheme(
                                    padding: EdgeInsets.zero,
                                    iconColor: folderColor,
                                    iconSize: 26,
                                    textStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.labelSmallFontSize,
                                    ),
                                  ),
                                  onRadioChanged: (value) {
                                    _toggleFolderSelection(folderId);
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
              cancelButtonTitle: 'Create New',
              submitButtonTitle: 'Ok',
              buttonRadius: twelvePx,
              buttonHeight: fiftyPx,
              cancelButtonBgColor: themeColor.primaryColor.withValues(
                alpha: 0.1,
              ),
              onSubmitButtonTap: () async {
                // Save the selection
                if (widget.collectionType == CollectionType.bookmark) {
                  await widget.onSave(_selectedFolderIds);
                } else {
                  await widget.onSave(_selectedFolderId);
                }

                widget.onDone?.call();
                if (context.mounted) {
                  context.navigatorPop();
                }
              },
              onCancelButtonTap: () async {
                if (context.mounted) {
                  context.navigatorPop(
                    result: CollectionBottomSheetResult.createFolder,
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
