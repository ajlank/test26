import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

class EditSchedulePlanBottomSheet extends StatefulWidget {
  final SchedulePlanEntity? plan;
  final bool isEdit;

  const EditSchedulePlanBottomSheet({
    super.key,
    this.plan,
    this.isEdit = false,
  });

  static Future<SchedulePlanEntity?> show({
    required BuildContext context,
    SchedulePlanEntity? plan,
    bool isEdit = false,
  }) async {
    final l10n = context.l10n;
    final colors = context.colors;

    return FlexiBottomSheet.show<SchedulePlanEntity>(
      context: context,
      title: isEdit ? l10n.editSchedule : l10n.createSchedulePlan,
      backgroundColor: colors.cardBgColor,
      useDynamicHeight: true,
      child: EditSchedulePlanBottomSheet(plan: plan, isEdit: isEdit),
    );
  }

  @override
  State<EditSchedulePlanBottomSheet> createState() =>
      _EditSchedulePlanBottomSheetState();
}

class _EditSchedulePlanBottomSheetState
    extends State<EditSchedulePlanBottomSheet> {
  late TextEditingController _nameController;
  late FocusNode _nameFocusNode;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _notificationEnabled = true;
  TimeOfDay _notificationTime = const TimeOfDay(hour: 9, minute: 0);
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.isEdit ? widget.plan?.planName ?? '' : '',
    );
    _nameFocusNode = FocusNode();

    if (widget.isEdit && widget.plan != null) {
      _notificationEnabled = widget.plan!.notificationsEnabled;
      if (widget.plan!.reminderHour != null &&
          widget.plan!.reminderMinute != null) {
        _notificationTime = TimeOfDay(
          hour: widget.plan!.reminderHour!,
          minute: widget.plan!.reminderMinute!,
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  bool _validatePlanName(String value) {
    final trimmedValue = value.trim();
    final l10n = context.l10n;

    if (trimmedValue.isEmpty) {
      setState(() => _errorText = l10n.planNameCannotBeEmpty);
      return false;
    }

    if (trimmedValue.length < 3) {
      setState(() => _errorText = l10n.planNameTooShort);
      return false;
    }

    if (trimmedValue.length > 50) {
      setState(() => _errorText = l10n.planNameTooLong);
      return false;
    }

    setState(() => _errorText = null);
    return true;
  }

  Future<void> _showTimePicker() async {
    FocusScope.of(context).unfocus();
    await Future.delayed(const Duration(milliseconds: 100));

    if (!mounted) return;

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: _notificationTime,
      initialEntryMode: TimePickerEntryMode.dialOnly,
      builder: (BuildContext context, Widget? child) {
        // Force English locale to avoid Bangla numeral issues
        return Localizations.override(
          context: context,
          locale: const Locale('en'),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
            child: child!,
          ),
        );
      },
    );

    if (selectedTime != null) {
      setState(() => _notificationTime = selectedTime);
    }
  }

  /// Formats the time in English numerals regardless of locale
  String _formatTimeInEnglish(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  void _onSave() {
    final planName = _nameController.text.trim();

    if (!_validatePlanName(planName)) {
      return;
    }

    final result = SchedulePlanEntity(
      id: widget.plan?.id,
      planName: planName,
      duaCount: widget.plan?.duaCount ?? 0,
      notificationsEnabled: _notificationEnabled,
      reminderHour: _notificationTime.hour,
      reminderMinute: _notificationTime.minute,
    );

    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final colors = context.colors;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight > 0 ? keyboardHeight : 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapH16,
                Padding(
                  padding: paddingH12,
                  child: UserInputField(
                    textEditingController: _nameController,
                    focusNode: _nameFocusNode,
                    borderColor: colors.borderColor,
                    showPrefixIcon: false,
                    showSuffixIcon: _nameController.text.isNotEmpty,
                    onTapSuffixIcon: () {
                      _nameController.clear();
                      setState(() {});
                    },
                    hintText: l10n.enterPlanName,
                    maxLength: 50,
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                      LengthLimitingTextInputFormatter(50),
                    ],
                    isError: _errorText != null,
                    onChanged: (value) {
                      _validatePlanName(value);
                      setState(() {});
                    },
                  ),
                ),
                if (_errorText != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, top: 4),
                    child: Text(
                      _errorText!,
                      style: TextStyle(
                        color: theme.colorScheme.error,
                        fontSize: context.labelExtraSmallFontSize,
                      ),
                    ),
                  ),
                gapH16,
                ActionListTile.svgWithSwitch(
                  theme: ActionListTileTheme(
                    padding: paddingH12V8,
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                  ),
                  iconPath: SvgPath.icBellOutlined,
                  title: l10n.enableNotification,
                  switchValue: _notificationEnabled,
                  onSwitchChanged: (value) {
                    setState(() => _notificationEnabled = value);
                  },
                ),
                ActionListTile.svg(
                  title: l10n.notificationTime,
                  iconPath: SvgPath.icClock2,
                  theme: ActionListTileTheme(
                    padding: paddingH12V8,
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                  ),
                  trailing: GestureDetector(
                    onTap: _notificationEnabled ? _showTimePicker : null,
                    child: Opacity(
                      opacity: _notificationEnabled ? 1.0 : 0.5,
                      child: Container(
                        alignment: Alignment.center,
                        padding: paddingH12V8,
                        decoration: BoxDecoration(
                          color: colors.shadeColor,
                          border: Border.all(color: colors.primaryColor20),
                          borderRadius: radius50,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_formatTimeInEnglish(_notificationTime)),
                            gapW8,
                            const Icon(Icons.arrow_drop_down, size: 22),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                gapH24,
              ],
            ),
          ),
          Padding(
            padding: paddingH12,
            child: TwoWayActionButton(
              theme: theme,
              submitButtonTitle: widget.isEdit ? l10n.update : l10n.createNew,
              cancelButtonTitle: l10n.cancel,
              buttonRadius: twelvePx,
              buttonHeight: fiftyPx,
              onCancelButtonTap: () => Navigator.pop(context),
              onSubmitButtonTap: _onSave,
            ),
          ),
          gapH18,
          if (keyboardHeight > 0) gapH18,
        ],
      ),
    );
  }
}
