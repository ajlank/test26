import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

/// A list item widget for displaying a single Surah in the jump selection list.
class SurahListItem extends StatelessWidget {
  const SurahListItem({
    super.key,
    required this.surah,
    required this.index,
    required this.theme,
    required this.selectedSurahIndex,
    this.onSelect,
  });

  final SurahEntity surah;
  final int index;
  final ThemeData theme;
  final int selectedSurahIndex;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isSelected = index == selectedSurahIndex;

    return Padding(
      padding: EdgeInsets.only(bottom: tenPx),
      child: InkWell(
        onTap: () {
          FocusScope.of(context).unfocus();
          onSelect?.call();
        },
        borderRadius: radius5,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: tenPx, vertical: eightPx),
          decoration: BoxDecoration(
            borderRadius: radius5,
            color: isSelected ? colors.primaryColor10 : null,
          ),
          child: Text(
            '${surah.serial.toLocalizedString(context)}.  ${QuranUtils.getTranslatedSurahName(surahNumber: surah.serial, context: context)}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: isSelected ? colors.primaryColor : null,
            ),
          ),
        ),
      ),
    );
  }
}
