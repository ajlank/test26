import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/ayah_number_list_item.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/expanded_column.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

/// A column widget that displays a searchable list of Ayah numbers.
class AyahListColumn extends StatefulWidget {
  const AyahListColumn({
    super.key,
    required this.theme,
    required this.selectedAyahIndex,
    required this.filteredAyahs,
    required this.onSearchChanged,
    required this.ayahSearchController,
    required this.onAyahSelected,
    this.initialAyahIndex,
  });

  final ThemeData theme;
  final int selectedAyahIndex;
  final List<int> filteredAyahs;
  final void Function(String) onSearchChanged;
  final TextEditingController ayahSearchController;
  final void Function(int ayahId)? onAyahSelected;
  final int? initialAyahIndex;

  @override
  State<AyahListColumn> createState() => _AyahListColumnState();
}

class _AyahListColumnState extends State<AyahListColumn> {
  final ItemScrollController _scrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialAyahIndex != null && _scrollController.isAttached) {
        _scrollController.jumpTo(index: widget.initialAyahIndex!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ExpandedColumn(
      flex: 1,
      searchTextField: UserInputField(
        borderRadius: BorderRadius.circular(fiftyPx),
        textEditingController: widget.ayahSearchController,
        hintText: context.l10n.ayah,
        onChanged: widget.onSearchChanged,
        prefixIconPath: SvgPath.icSearch,
        fillColor: colors.cardBgColor,
        borderColor: colors.primaryColor10,
        borderWidth: onePx,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(3),
        ],
      ),
      listViewBuilder: () {
        if (widget.filteredAyahs.isEmpty) {
          return Center(
            child: Padding(
              padding: padding20,
              child: Text(
                context.l10n.noResultsFound,
                style: widget.theme.textTheme.bodyMedium?.copyWith(
                  color: colors.subTitleColor,
                ),
              ),
            ),
          );
        }

        return ScrollablePositionedList.builder(
          itemScrollController: _scrollController,
          itemCount: widget.filteredAyahs.length,
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            final ayahId = widget.filteredAyahs[index];
            return AyahNumberListItem(
              index: ayahId - 1,
              theme: widget.theme,
              selectedAyahIndex: widget.selectedAyahIndex,
              onSelect: () => widget.onAyahSelected?.call(ayahId - 1),
            );
          },
        );
      },
    );
  }
}
