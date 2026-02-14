import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// A bottom sheet for creating or editing Aamal checklist tasks
class AddEditTaskBottomSheet extends StatefulWidget {
  final AamalTaskEntity? task;
  final bool isEdit;
  final FutureOr<void> Function(String nameEn, String nameBn)? onSave;

  const AddEditTaskBottomSheet({
    super.key,
    this.task,
    this.isEdit = false,
    this.onSave,
  });

  /// Shows the add/edit task bottom sheet
  static Future<void> show({
    required BuildContext context,
    AamalTaskEntity? task,
    bool isEdit = false,
    FutureOr<void> Function(String nameEn, String nameBn)? onSave,
  }) async {
    if (!context.mounted) return;

    await FlexiBottomSheet.show(
      context: context,
      title: isEdit ? 'Edit Task' : 'Add New Task',
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: AddEditTaskBottomSheet(
        task: task,
        isEdit: isEdit,
        onSave: onSave,
      ),
    );
  }

  @override
  State<AddEditTaskBottomSheet> createState() => _AddEditTaskBottomSheetState();
}

class _AddEditTaskBottomSheetState extends State<AddEditTaskBottomSheet> {
  late TextEditingController _nameEnController;
  late TextEditingController _nameBnController;
  late FocusNode _nameEnFocusNode;
  late FocusNode _nameBnFocusNode;
  late ValueNotifier<String?> _errorTextNotifier;

  @override
  void initState() {
    super.initState();
    _nameEnController = TextEditingController(
      text: widget.isEdit ? widget.task?.nameEn : '',
    );
    _nameBnController = TextEditingController(
      text: widget.isEdit ? widget.task?.nameBn : '',
    );
    _nameEnFocusNode = FocusNode();
    _nameBnFocusNode = FocusNode();
    _errorTextNotifier = ValueNotifier<String?>(null);
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameBnController.dispose();
    _nameEnFocusNode.dispose();
    _nameBnFocusNode.dispose();
    _errorTextNotifier.dispose();
    super.dispose();
  }

  bool _validate() {
    final nameEn = _nameEnController.text.trim();
    final nameBn = _nameBnController.text.trim();

    if (nameEn.isEmpty && nameBn.isEmpty) {
      _errorTextNotifier.value = 'Please enter a task name';
      return false;
    }

    _errorTextNotifier.value = null;
    return true;
  }

  Future<void> _onSavePressed() async {
    if (!_validate()) {
      _nameEnFocusNode.unfocus();
      _nameBnFocusNode.unfocus();
      FocusScope.of(context).unfocus();
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted && _errorTextNotifier.value != null) {
        showMessage(message: _errorTextNotifier.value!);
      }
      return;
    }

    final nameEn = _nameEnController.text.trim();
    final nameBn = _nameBnController.text.trim();

    // If only one language is provided, use it for both
    final finalNameEn = nameEn.isNotEmpty ? nameEn : nameBn;
    final finalNameBn = nameBn.isNotEmpty ? nameBn : nameEn;

    await widget.onSave?.call(finalNameEn, finalNameBn);

    if (mounted && context.mounted) {
      context.navigatorPop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColor = context.colors;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight > 0 ? keyboardHeight : 0),
      child: Padding(
        padding: padding16,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // English Name
              Text(
                'Task Name (English)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.bodyLargeFontSize,
                  color: themeColor.titleColor,
                ),
              ),
              gapH8,
              ValueListenableBuilder<String?>(
                valueListenable: _errorTextNotifier,
                builder: (context, errorText, _) {
                  return TextField(
                    controller: _nameEnController,
                    focusNode: _nameEnFocusNode,
                    textCapitalization: TextCapitalization.sentences,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter task name in English',
                      hintStyle: TextStyle(
                        color: themeColor.subTitleColor,
                        fontSize: context.bodyMediumFontSize,
                      ),
                      filled: true,
                      fillColor: themeColor.completedTextColor,
                      border: OutlineInputBorder(
                        borderRadius: radius10,
                        borderSide: BorderSide(
                          color: errorText != null
                              ? AppColor.errorColor
                              : themeColor.primaryColor,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: radius10,
                        borderSide: BorderSide(
                          color: errorText != null
                              ? AppColor.errorColor
                              : AppColor.primaryColorLight20,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: radius10,
                        borderSide: BorderSide(
                          color: errorText != null
                              ? AppColor.errorColor
                              : themeColor.primaryColor,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: twelvePx,
                        vertical: twelvePx,
                      ),
                    ),
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(100),
                    ],
                    onChanged: (_) {
                      if (_errorTextNotifier.value != null) {
                        _validate();
                      }
                    },
                  );
                },
              ),
              gapH16,

              // Bangla Name
              Text(
                'Task Name (Bangla)',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.bodyLargeFontSize,
                  color: themeColor.titleColor,
                ),
              ),
              gapH8,
              TextField(
                controller: _nameBnController,
                focusNode: _nameBnFocusNode,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter task name in Bangla',
                  hintStyle: TextStyle(
                    color: themeColor.subTitleColor,
                    fontSize: context.bodyMediumFontSize,
                  ),
                  filled: true,
                  fillColor: themeColor.completedTextColor,
                  border: OutlineInputBorder(
                    borderRadius: radius10,
                    borderSide: BorderSide(color: themeColor.primaryColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: radius10,
                    borderSide: const BorderSide(color: AppColor.primaryColorLight20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: radius10,
                    borderSide: BorderSide(color: themeColor.primaryColor),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: twelvePx,
                    vertical: twelvePx,
                  ),
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(100),
                ],
                onChanged: (_) {
                  if (_errorTextNotifier.value != null) {
                    _validate();
                  }
                },
              ),
              gapH8,
              Text(
                'You can enter the name in one or both languages',
                style: TextStyle(
                  color: themeColor.subTitleColor,
                  fontSize: context.labelExtraSmallFontSize,
                ),
              ),
              gapH20,

              // Action Buttons
              TwoWayActionButton(
                theme: theme,
                submitButtonTitle: 'Save',
                cancelButtonTitle: 'Cancel',
                buttonRadius: twelvePx,
                buttonHeight: fiftyPx,
                onCancelButtonTap: () => context.navigatorPop(),
                onSubmitButtonTap: _onSavePressed,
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
