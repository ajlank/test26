import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/constants.dart' as constants;
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/selectors/flutter_color_selector/src/selectable_color_list.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Bottom sheet for creating/editing notes on ayahs
class CreateNoteBottomSheet extends StatefulWidget {
  const CreateNoteBottomSheet({
    super.key,
    this.initialTitle,
    this.initialContent,
    this.initialColor,
    this.isEditing = false,
    required this.onSave,
    this.onDelete,
  });

  final String? initialTitle;
  final String? initialContent;
  final Color? initialColor;
  final bool isEditing;
  final void Function(String title, String content, Color color) onSave;
  final VoidCallback? onDelete;

  /// Show the bottom sheet
  static Future<void> show({
    required BuildContext context,
    String? initialTitle,
    String? initialContent,
    Color? initialColor,
    bool isEditing = false,
    required void Function(String title, String content, Color color) onSave,
    VoidCallback? onDelete,
  }) async {
    if (!context.mounted) return;

    final Color color = initialColor ?? constants.availableColors.first;

    await FlexiBottomSheet.show(
      context: context,
      title: isEditing ? context.l10n.editNote : context.l10n.createNote,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: CreateNoteBottomSheet(
        initialTitle: initialTitle,
        initialContent: initialContent,
        initialColor: color,
        isEditing: isEditing,
        onSave: onSave,
        onDelete: onDelete,
      ),
    );
  }

  @override
  State<CreateNoteBottomSheet> createState() => _CreateNoteBottomSheetState();
}

class _CreateNoteBottomSheetState extends State<CreateNoteBottomSheet> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late ValueNotifier<Color> _selectedColorNotifier;
  late FocusNode _titleFocusNode;
  late FocusNode _contentFocusNode;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle ?? '');
    _contentController = TextEditingController(
      text: widget.initialContent ?? '',
    );
    _selectedColorNotifier = ValueNotifier<Color>(
      widget.initialColor ?? constants.availableColors.first,
    );
    _titleFocusNode = FocusNode();
    _contentFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _selectedColorNotifier.dispose();
    _titleFocusNode.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  void _onColorSelected(Color color) {
    _selectedColorNotifier.value = color;
  }

  Future<void> _onSavePressed() async {
    final String title = _titleController.text.trim();
    final String content = _contentController.text.trim();

    if (content.isEmpty) {
      _titleFocusNode.unfocus();
      _contentFocusNode.unfocus();
      FocusScope.of(context).unfocus();
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted) {
        await showMessage(message: 'Please write your note');
      }
      return;
    }

    widget.onSave(
      title.isEmpty ? 'Note' : title,
      content,
      _selectedColorNotifier.value,
    );

    if (mounted) {
      context.navigatorPop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppLocalizations l10n = context.l10n;
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight > 0 ? keyboardHeight : 0),
      child: Padding(
        padding: padding16,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Note title label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.noteTitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.bodyMediumFontSize,
                    color: context.colors.titleColor,
                  ),
                ),
              ),
              gapH8,

              // Note title input
              ValueListenableBuilder<Color>(
                valueListenable: _selectedColorNotifier,
                builder: (context, selectedColor, _) {
                  return UserInputField(
                    textEditingController: _titleController,
                    focusNode: _titleFocusNode,
                    hintText: l10n.enterNoteTitle,
                    prefixIconColor: selectedColor,
                    prefixIconPath: SvgPath.icNote,
                    borderColor: context.colors.borderColor,
                    fillColor: context.colors.completedTextColor,
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                      LengthLimitingTextInputFormatter(100),
                    ],
                    showSuffixIcon: _titleController.text.isNotEmpty,
                    onTapSuffixIcon: () {
                      _titleController.clear();
                      setState(() {});
                    },
                    onChanged: (_) => setState(() {}),
                  );
                },
              ),
              gapH16,

              // Choose color label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.chooseColor,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.bodyMediumFontSize,
                    color: context.colors.titleColor,
                  ),
                ),
              ),
              gapH8,

              // Color selector grid
              SelectableColorList(
                selectedColorNotifier: _selectedColorNotifier,
                availableColors: constants.availableColors,
                onColorSelected: _onColorSelected,
              ),

              // Note content label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.noteContent,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.bodyMediumFontSize,
                    color: context.colors.titleColor,
                  ),
                ),
              ),
              gapH8,

              // Note content input
              TextField(
                controller: _contentController,
                focusNode: _contentFocusNode,
                maxLines: 4,
                maxLength: 500,
                decoration: InputDecoration(
                  hintText: l10n.writeYourNote,
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondaryColor,
                  ),
                  filled: true,
                  fillColor: context.colors.completedTextColor,
                  border: OutlineInputBorder(
                    borderRadius: radius12,
                    borderSide: BorderSide(color: context.colors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: radius12,
                    borderSide: BorderSide(color: context.colors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: radius12,
                    borderSide: BorderSide(
                      color: context.colors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: padding14,
                ),
              ),
              gapH16,

              // Action buttons
              TwoWayActionButton(
                theme: theme,
                submitButtonTitle: l10n.save,
                cancelButtonTitle: l10n.cancel,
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

/// Note entity for display
class NoteEntity {
  final String id;
  final String title;
  final String content;
  final Color color;
  final DateTime createdAt;
  final int surahNumber;
  final int ayahNumber;

  const NoteEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.color,
    required this.createdAt,
    required this.surahNumber,
    required this.ayahNumber,
  });
}

/// Note card widget for displaying a note
class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final NoteEntity note;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: radius12,
      child: Container(
        padding: padding14,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border(
            left: BorderSide(color: note.color, width: fourPx),
          ),
          boxShadow: [
            BoxShadow(
              color: themeColor.cardShadowColor.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and actions row
            Row(
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (String value) {
                    if (value == 'edit') {
                      onEdit();
                    } else if (value == 'delete') {
                      onDelete();
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    const PopupMenuItem<String>(
                      value: 'edit',
                      child: Text('Edit'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'delete',
                      child: Text('Delete'),
                    ),
                  ],
                  child: Icon(
                    Icons.more_vert,
                    size: twentyPx,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
              ],
            ),
            gapH8,

            // Content preview
            Text(
              note.content,
              style: context.textTheme.bodySmall?.copyWith(
                color: themeColor.textSecondaryColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            gapH8,

            // Timestamp
            Text(
              _formatDate(note.createdAt),
              style: context.textTheme.labelSmall?.copyWith(
                color: themeColor.textSecondaryColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

/// Expandable note display widget for tafsir page
class NoteExpandableWidget extends StatefulWidget {
  const NoteExpandableWidget({
    super.key,
    required this.notes,
    required this.onEdit,
    required this.onDelete,
    this.initiallyExpanded = false,
  });

  final List<NoteEntity> notes;
  final void Function(NoteEntity note) onEdit;
  final void Function(NoteEntity note) onDelete;
  final bool initiallyExpanded;

  @override
  State<NoteExpandableWidget> createState() => _NoteExpandableWidgetState();
}

class _NoteExpandableWidgetState extends State<NoteExpandableWidget> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    if (widget.notes.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: paddingH12,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
        border: Border.all(
          color: themeColor.borderColor.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          // Header
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: _isExpanded
                ? const BorderRadius.vertical(top: Radius.circular(twelvePx))
                : radius12,
            child: Padding(
              padding: padding14,
              child: Row(
                children: [
                  Icon(
                    Icons.sticky_note_2_outlined,
                    size: twentyPx,
                    color: themeColor.primaryColor,
                  ),
                  gapW8,
                  Text(
                    'Notes',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapW8,
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: twelvePx,
                      vertical: fourPx,
                    ),
                    decoration: BoxDecoration(
                      color: themeColor.primaryColor.withValues(alpha: 0.1),
                      borderRadius: radius8,
                    ),
                    child: Text(
                      '${widget.notes.length}',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: themeColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: themeColor.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Notes list
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              children: [
                Divider(
                  height: onePx,
                  color: themeColor.borderColor.withValues(alpha: 0.1),
                ),
                ...widget.notes.map((NoteEntity note) {
                  return Padding(
                    padding: const EdgeInsets.all(twelvePx),
                    child: NoteCard(
                      note: note,
                      onTap: () {},
                      onEdit: () => widget.onEdit(note),
                      onDelete: () => widget.onDelete(note),
                    ),
                  );
                }),
              ],
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
