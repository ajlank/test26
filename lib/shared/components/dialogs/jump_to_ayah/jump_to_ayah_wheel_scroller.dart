import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

/// Dual wheel scroller for selecting Surah and Ayah
/// Left wheel displays Surah names, right wheel displays Ayah numbers
class JumpToAyahWheelScroller extends StatelessWidget {
  const JumpToAyahWheelScroller({
    super.key,
    required this.surahScrollController,
    required this.ayahScrollController,
    required this.allSurahs,
    required this.selectedSurahIndex,
    required this.selectedAyahIndex,
    required this.currentAyahCount,
    required this.onSurahChanged,
    required this.onAyahChanged,
  });

  final FixedExtentScrollController surahScrollController;
  final FixedExtentScrollController ayahScrollController;
  final List<SurahEntity> allSurahs;
  final int selectedSurahIndex;
  final int selectedAyahIndex;
  final int currentAyahCount;
  final ValueChanged<int> onSurahChanged;
  final ValueChanged<int> onAyahChanged;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    // Use LayoutBuilder to get available height and make wheel responsive
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use available height, with min 150px and max 300px
        final double wheelHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight.clamp(150.0, 300.0)
            : 300.0;

        return SizedBox(
          height: wheelHeight,
          child: Stack(
            children: [
              // Fixed background highlight for selected item
              _buildSelectionHighlight(themeColor, wheelHeight),

              // Scrollable content
              Row(
                children: [
                  // Surah Names Column
                  Expanded(
                    flex: 3,
                    child: _buildSurahWheel(textTheme, themeColor),
                  ),

                  // Ayah Numbers Column
                  Expanded(child: _buildAyahWheel(textTheme, themeColor)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build the fixed selection highlight background
  Widget _buildSelectionHighlight(
    AppThemeColor themeColor,
    double wheelHeight,
  ) {
    // Center the 50px height highlight within the wheel
    final double highlightTop = (wheelHeight - fiftyPx) / 2;
    return Positioned(
      left: 0.0,
      right: 0.0,
      top: highlightTop,
      height: fiftyPx,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: themeColor.primaryColor10,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(eightPx),
                  bottomLeft: Radius.circular(eightPx),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: themeColor.primaryColor10,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(eightPx),
                  bottomRight: Radius.circular(eightPx),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build the Surah names wheel
  Widget _buildSurahWheel(TextTheme textTheme, AppThemeColor themeColor) {
    return ListWheelScrollView.useDelegate(
      controller: surahScrollController,
      itemExtent: fiftyPx,
      perspective: 0.004,
      diameterRatio: 2.5,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: onSurahChanged,
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: allSurahs.length,
        builder: (context, index) {
          final SurahEntity surah = allSurahs[index];
          final bool isSelected = index == selectedSurahIndex;

          return Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: twentyPx),
            child: Text(
              '${surah.serial.toLocalizedString(context)}. ${QuranUtils.getTranslatedSurahName(surahNumber: surah.serial, context: context)}',
              style: textTheme.bodyMedium?.copyWith(
                fontSize: sixteenPx,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? themeColor.textPrimaryColor
                    : themeColor.textSecondaryColor,
              ),
            ),
          );
        },
      ),
    );
  }

  /// Build the Ayah numbers wheel
  Widget _buildAyahWheel(TextTheme textTheme, AppThemeColor themeColor) {
    return ListWheelScrollView.useDelegate(
      controller: ayahScrollController,
      itemExtent: fiftyPx,
      perspective: 0.004,
      diameterRatio: 2.5,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: onAyahChanged,
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: currentAyahCount,
        builder: (context, index) {
          final bool isSelected = index == selectedAyahIndex;
          final int ayahNumber = index + 1;

          return Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: twentyPx),
            child: Text(
              ayahNumber.toLocalizedString(context),
              style: textTheme.bodyMedium?.copyWith(
                fontSize: sixteenPx,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? themeColor.primaryColor
                    : themeColor.textSecondaryColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
