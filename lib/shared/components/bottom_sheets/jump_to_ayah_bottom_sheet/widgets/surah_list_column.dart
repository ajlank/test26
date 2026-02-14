import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/expanded_column.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/surah_list_item.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

/// A column widget that displays a searchable list of Surahs.
class SurahListColumn extends StatefulWidget {
  const SurahListColumn({
    super.key,
    required this.theme,
    required this.selectedSurahIndex,
    required this.filteredSurahs,
    required this.onSearchChanged,
    required this.surahSearchController,
    required this.onSurahSelected,
    this.initialSurahIndex,
  });

  final ThemeData theme;
  final int selectedSurahIndex;
  final List<SurahEntity> filteredSurahs;
  final void Function(String) onSearchChanged;
  final TextEditingController surahSearchController;
  final void Function(int surahId)? onSurahSelected;
  final int? initialSurahIndex;

  @override
  State<SurahListColumn> createState() => _SurahListColumnState();
}

class _SurahListColumnState extends State<SurahListColumn> {
  final ItemScrollController _scrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialSurahIndex != null && _scrollController.isAttached) {
        _scrollController.jumpTo(index: widget.initialSurahIndex!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ExpandedColumn(
      flex: 2,
      searchTextField: UserInputField(
        borderRadius: BorderRadius.circular(fiftyPx),
        textEditingController: widget.surahSearchController,
        hintText: context.l10n.searchSurah,
        onChanged: widget.onSearchChanged,
        prefixIconPath: SvgPath.icSearch,
        fillColor: colors.cardBgColor,
        borderColor: colors.primaryColor10,
        borderWidth: onePx,
      ),
      listViewBuilder: () {
        if (widget.filteredSurahs.isEmpty) {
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
          itemCount: widget.filteredSurahs.length,
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            final surah = widget.filteredSurahs[index];
            return SurahListItem(
              surah: surah,
              theme: widget.theme,
              index: surah.serial - 1,
              onSelect: () => widget.onSurahSelected?.call(surah.serial - 1),
              selectedSurahIndex: widget.selectedSurahIndex,
            );
          },
        );
      },
    );
  }
}
