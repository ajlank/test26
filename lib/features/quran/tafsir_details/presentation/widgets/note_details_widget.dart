import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/create_note_bottom_sheet.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'dart:math' as math;

/// Widget that displays a note for an Ayah in an expandable format
/// Positioned between the Ayah card and Tafsir tab bar
/// Similar to Quran-Majeed's NoteDetailsWidget implementation
class NoteDetailsWidget extends StatefulWidget {
  const NoteDetailsWidget({
    super.key,
    required this.note,
    required this.onEdit,
    required this.onDelete,
    this.initiallyExpanded = false,
  });

  final NoteEntity? note;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool initiallyExpanded;

  @override
  State<NoteDetailsWidget> createState() => _NoteDetailsWidgetState();
}

class _NoteDetailsWidgetState extends State<NoteDetailsWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _expansionAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _expansionAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.fastOutSlowIn,
    );
    if (_isExpanded) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Return empty if no note exists
    if (widget.note == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: paddingH12,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return _buildNoteContainer(context);
        },
      ),
    );
  }

  Widget _buildNoteContainer(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final NoteEntity note = widget.note!;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Expandable Header
          NoteExpandableHeader(
            note: note,
            animationValue: _rotationAnimation.value,
            isExpanded: _isExpanded,
            onToggle: _toggleExpansion,
            onEdit: widget.onEdit,
            onDelete: widget.onDelete,
          ),

          // Expandable Content
          SizeTransition(
            sizeFactor: _expansionAnimation,
            child: AyahNoteContent(note: note),
          ),
        ],
      ),
    );
  }
}

/// Header widget for the expandable note
/// Shows note icon, title, options menu (when expanded), and arrow
class NoteExpandableHeader extends StatelessWidget {
  const NoteExpandableHeader({
    super.key,
    required this.note,
    required this.animationValue,
    required this.isExpanded,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final NoteEntity note;
  final double animationValue;
  final bool isExpanded;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  /// Show note options bottom sheet
  Future<void> _showOptionsBottomSheet(BuildContext context) async {
    final result = await NoteOptionsBottomSheet.show(context: context);
    if (result == null) return;

    switch (result) {
      case NoteOptionResult.edit:
        onEdit();
        break;
      case NoteOptionResult.delete:
        onDelete();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return InkWell(
      onTap: onToggle,
      borderRadius: radius12,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: sixteenPx,
          vertical: fourteenPx,
        ),
        child: Row(
          children: [
            // Note icon with color from note
            SvgImage(
              SvgPath.icNote,
              width: twentyPx,
              height: twentyPx,
              color: note.color,
            ),
            gapW10,

            // Note title
            Expanded(
              child: Text(
                note.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: themeColor.titleColor,
                ),
              ),
            ),

            // Options button (visible when expanded)
            if (isExpanded)
              GestureDetector(
                onTap: () => _showOptionsBottomSheet(context),
                child: Icon(
                  Icons.more_vert,
                  size: twentyPx,
                  color: themeColor.textSecondaryColor,
                ),
              ),

            gapW8,

            // Animated arrow icon
            Transform.rotate(
              angle: math.pi * animationValue,
              alignment: Alignment.center,
              child: Icon(
                Icons.keyboard_arrow_down,
                size: twentyFourPx,
                color: themeColor.textSecondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Result enum for note options
enum NoteOptionResult { edit, delete }

/// Bottom sheet for note options (Edit, Delete)
class NoteOptionsBottomSheet {
  NoteOptionsBottomSheet._();

  /// Show note options bottom sheet
  static Future<NoteOptionResult?> show({required BuildContext context}) {
    final l10n = context.l10n;
    return FlexiBottomSheet.show<NoteOptionResult>(
      context: context,
      title: l10n.otherOptions,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      children: [
        gapH10,
        ActionListTile.svg(
          title: l10n.edit,
          iconPath: SvgPath.icEdit2,
          onTap: () => Navigator.pop(context, NoteOptionResult.edit),
          theme: ActionListTileTheme(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: context.labelSmallFontSize,
            ),
          ),
        ),
        ActionListTile.svg(
          title: l10n.delete,
          iconPath: SvgPath.icDeleteOutline,
          onTap: () => Navigator.pop(context, NoteOptionResult.delete),
          theme: ActionListTileTheme(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            iconColor: context.colors.primaryColor,
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: context.labelSmallFontSize,
            ),
          ),
        ),
        gapH18,
      ],
    );
  }
}

/// Content widget showing the note content when expanded
class AyahNoteContent extends StatelessWidget {
  const AyahNoteContent({super.key, required this.note});

  final NoteEntity note;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        left: sixteenPx,
        right: sixteenPx,
        bottom: fourteenPx,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Divider
          Divider(
            height: onePx,
            color: themeColor.borderColor.withValues(alpha: 0.2),
          ),
          gapH12,

          // Note content
          Text(
            note.content,
            style: context.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: themeColor.textSecondaryColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
