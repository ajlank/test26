import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/selectors/flutter_color_selector/src/selectable_color_list.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Defines the type of folder to create
enum FolderType {
  /// Bookmark folder type
  bookmark,

  /// Pin folder type
  pin,
}

/// Configuration for folder validation
class FolderValidationConfig {
  /// Function to check if a folder name is duplicate
  final Future<bool> Function(String name, int? excludeId)? checkDuplicate;

  /// Function to validate folder name
  final String? Function(String name)? validate;

  const FolderValidationConfig({this.checkDuplicate, this.validate});
}

/// A reusable bottom sheet for creating or editing folders (bookmarks/pins)
///
/// This widget provides a unified interface for creating and editing folder
/// across different features (Quran, Hadith, Dua). It handles:
/// - Folder name input with validation
/// - Color selection
/// - Edit/create modes
/// - Duplicate name checking
/// - Customizable callbacks
///
/// Example usage:
/// ```dart
/// await CreateFolderBottomSheet.show(
///   context: context,
///   folderType: FolderType.bookmark,
///   onSave: (name, color) async {
///     // Save folder logic
///   },
/// );
/// ```
class CreateFolderBottomSheet extends StatefulWidget {
  final String initialName;
  final Color initialColor;
  final List<Color> availableColors;
  final bool isEdit;
  final int? folderId;
  final FolderType folderType;
  final FolderValidationConfig? validationConfig;
  final FutureOr<void> Function(String name, Color color)? onSave;

  const CreateFolderBottomSheet({
    super.key,
    required this.initialName,
    required this.initialColor,
    required this.availableColors,
    required this.folderType,
    this.isEdit = false,
    this.folderId,
    this.validationConfig,
    this.onSave,
  });

  /// Shows the create/edit folder bottom sheet
  ///
  /// Parameters:
  /// - [context]: BuildContext for showing the bottom sheet
  /// - [folderType]: Type of folder (bookmark or pin)
  /// - [initialName]: Initial folder name (for edit mode)
  /// - [initialColor]: Initial folder color
  /// - [availableColors]: List of available colors to choose from
  /// - [isEdit]: Whether this is edit mode or create mode
  /// - [folderId]: Folder ID (for edit mode)
  /// - [validationConfig]: Configuration for folder validation
  /// - [onSave]: Callback when save is pressed
  static Future<void> show({
    required BuildContext context,
    required FolderType folderType,
    String initialName = '',
    Color? initialColor,
    List<Color>? availableColors,
    bool isEdit = false,
    int? folderId,
    FolderValidationConfig? validationConfig,
    FutureOr<void> Function(String name, Color color)? onSave,
  }) async {
    if (!context.mounted) return;

    final List<Color> colors = availableColors ?? [];
    final Color color =
        initialColor ?? (colors.isNotEmpty ? colors.first : Colors.blue);

    await FlexiBottomSheet.show(
      context: context,
      title: isEdit ? context.l10n.editFolder : context.l10n.createNewFolder,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: CreateFolderBottomSheet(
        initialName: initialName,
        initialColor: color,
        availableColors: colors,
        folderType: folderType,
        isEdit: isEdit,
        folderId: folderId,
        validationConfig: validationConfig,
        onSave: onSave,
      ),
    );
  }

  @override
  State<CreateFolderBottomSheet> createState() =>
      _CreateFolderBottomSheetState();
}

class _CreateFolderBottomSheetState extends State<CreateFolderBottomSheet> {
  late TextEditingController nameController;
  late ValueNotifier<Color> selectedColorNotifier;
  late ValueNotifier<String?> errorTextNotifier;
  late FocusNode nameFocusNode;
  Timer? _debounceTimer;
  bool _isDuplicateName = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(
      text: widget.isEdit ? widget.initialName : '',
    );
    selectedColorNotifier = ValueNotifier<Color>(widget.initialColor);
    errorTextNotifier = ValueNotifier<String?>(null);
    nameFocusNode = FocusNode();

    nameFocusNode.addListener(() {
      if (!nameFocusNode.hasFocus) {
        _validateFolderName(nameController.text);
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    nameController.dispose();
    selectedColorNotifier.dispose();
    errorTextNotifier.dispose();
    nameFocusNode.dispose();
    super.dispose();
  }

  void _onTextChanged(String value) {
    _validateFolderName(value);

    // Check for duplicate name with debounce if checkDuplicate is provided
    if (widget.validationConfig?.checkDuplicate != null) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(const Duration(milliseconds: 300), () {
        _checkDuplicateName(value.trim());
      });
    }
  }

  Future<void> _checkDuplicateName(String name) async {
    if (name.isEmpty || name.length < 2) return;

    final checkDuplicate = widget.validationConfig?.checkDuplicate;
    if (checkDuplicate == null) return;

    final isDuplicate = await checkDuplicate(
      name,
      widget.isEdit ? widget.folderId : null,
    );

    if (isDuplicate && mounted) {
      _isDuplicateName = true;
      errorTextNotifier.value = context.l10n.duplicateFolderName;
    } else if (_isDuplicateName && mounted) {
      _isDuplicateName = false;
      // Re-validate to clear error if other validations pass
      _validateFolderName(nameController.text);
    }
  }

  bool _validateFolderName(String value) {
    // Use custom validation if provided
    if (widget.validationConfig?.validate != null) {
      final error = widget.validationConfig!.validate!(value);
      errorTextNotifier.value = error;
      return error == null;
    }

    // Default validation
    final String trimmedValue = value.trim();

    if (trimmedValue.isEmpty) {
      errorTextNotifier.value = 'Folder name cannot be empty';
      return false;
    }

    if (value.startsWith(' ')) {
      errorTextNotifier.value = 'Folder name cannot start with space';
      return false;
    }

    if (trimmedValue.length < 2) {
      errorTextNotifier.value =
          'Folder name is too short (minimum 2 characters)';
      return false;
    }

    if (trimmedValue.length > 50) {
      errorTextNotifier.value =
          'Folder name is too long (maximum 50 characters)';
      return false;
    }

    // Duplicate check is handled asynchronously in _checkDuplicateName
    if (_isDuplicateName) {
      errorTextNotifier.value = context.l10n.duplicateFolderName;
      return false;
    }

    errorTextNotifier.value = null;
    return true;
  }

  void _onColorSelected(Color color) {
    _debounceTimer?.cancel();
    selectedColorNotifier.value = color;
  }

  Future<void> _onSavePressed(BuildContext context) async {
    final String folderName = nameController.text.trim();
    final String invalidFolderNameMessage = context.l10n.invalidFolderName;
    final duplicateErrorMessage = context.l10n.duplicateFolderName;
    final focusScope = FocusScope.of(context);

    // Check for duplicate name one more time before saving if checkDuplicate is provided
    if (widget.validationConfig?.checkDuplicate != null) {
      final isDuplicate = await widget.validationConfig!.checkDuplicate!(
        folderName,
        widget.isEdit ? widget.folderId : null,
      );

      if (!mounted) return;

      if (isDuplicate) {
        _isDuplicateName = true;
        errorTextNotifier.value = duplicateErrorMessage;
        showMessage(message: duplicateErrorMessage);
        return;
      }
    }

    if (!_validateFolderName(nameController.text)) {
      final String errorMessage =
          errorTextNotifier.value ?? invalidFolderNameMessage;
      nameFocusNode.unfocus();
      focusScope.unfocus();
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted) {
        showMessage(message: errorMessage);
      }
      return;
    }

    // Call the onSave callback if provided
    await widget.onSave?.call(folderName, selectedColorNotifier.value);

    if (mounted && context.mounted) {
      context.navigatorPop();
    }
  }

  String get _iconPath {
    switch (widget.folderType) {
      case FolderType.bookmark:
        return SvgPath.icFolder;
      case FolderType.pin:
        return SvgPath.icPin;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight > 0 ? keyboardHeight : 0),
      child: Padding(
        padding: padding16,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.l10n.folderName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.bodyLargeFontSize,
                    color: context.colors.titleColor,
                  ),
                ),
              ),
              gapH12,
              ValueListenableBuilder<Color>(
                valueListenable: selectedColorNotifier,
                builder: (context, selectedColor, _) {
                  return ValueListenableBuilder<String?>(
                    valueListenable: errorTextNotifier,
                    builder: (context, errorText, _) {
                      return UserInputField(
                        textEditingController: nameController,
                        focusNode: nameFocusNode,
                        hintText: context.l10n.enterFolderName,
                        prefixIconColor: selectedColor,
                        prefixIconPath: _iconPath,
                        borderColor: context.colors.borderColor,
                        fillColor: context.colors.completedTextColor,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                          LengthLimitingTextInputFormatter(50),
                        ],
                        errorText: errorText,
                        isError: errorText != null,
                        errorBorderColor: Colors.red,
                        onChanged: _onTextChanged,
                        showSuffixIcon: nameController.text.isNotEmpty,
                        onTapSuffixIcon: () => nameController.clear(),
                      );
                    },
                  );
                },
              ),
              gapH22,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  context.l10n.chooseColor,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.bodyLargeFontSize,
                    color: context.colors.titleColor,
                  ),
                ),
              ),
              gapH12,

              SelectableColorList(
                selectedColorNotifier: selectedColorNotifier,
                availableColors: widget.availableColors,
                onColorSelected: _onColorSelected,
              ),
              gapH16,
              TwoWayActionButton(
                theme: theme,
                submitButtonTitle: context.l10n.done,
                cancelButtonTitle: context.l10n.cancel,
                buttonRadius: twelvePx,
                buttonHeight: fiftyPx,
                onCancelButtonTap: () => context.navigatorPop(),
                onSubmitButtonTap: () async {
                  if (nameController.text.trim().isNotEmpty) {
                    await _onSavePressed(context);
                  } else {
                    final String enterNameMessage =
                        context.l10n.enterFolderName;
                    nameFocusNode.unfocus();
                    FocusScope.of(context).unfocus();
                    errorTextNotifier.value = 'Folder name cannot be empty';
                    await Future.delayed(const Duration(milliseconds: 100));
                    if (mounted) {
                      await showMessage(message: enterNameMessage);
                    }
                  }
                },
              ),
              gapH18,
              if (keyboardHeight > 0) SizedBox(height: sixteenPx),
            ],
          ),
        ),
      ),
    );
  }
}
