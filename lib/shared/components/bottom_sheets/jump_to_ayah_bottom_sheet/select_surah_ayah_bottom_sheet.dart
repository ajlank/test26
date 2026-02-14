import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/tafsir_details_page.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/ayah_list_column.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/bottom_sheet_header.dart';
import 'package:one_ummah/shared/components/bottom_sheets/jump_to_ayah_bottom_sheet/widgets/surah_list_column.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';

/// A bottom sheet widget for selecting a Surah and Ayah to jump to.
/// This provides a searchable two-column interface similar to Quran Majeed.
class SelectSurahAyahBottomSheet extends StatefulWidget {
  const SelectSurahAyahBottomSheet({
    super.key,
    this.initialSurahIndex = 0,
    this.initialAyahIndex = 0,
    this.onSelected,
    this.title,
  });

  final int initialSurahIndex;
  final int initialAyahIndex;

  /// Optional callback for selection mode. If provided, returns selection instead of navigating.
  final void Function(int surahId, int ayahId)? onSelected;

  /// Optional custom title for the bottom sheet.
  final String? title;

  /// Shows the bottom sheet and returns the selected result
  static Future<void> show({
    required BuildContext context,
    int initialSurahIndex = 0,
    int initialAyahIndex = 0,
  }) async {
    await context.showBottomSheet<void>(
      SelectSurahAyahBottomSheet(
        initialSurahIndex: initialSurahIndex,
        initialAyahIndex: initialAyahIndex,
      ),
    );
  }

  /// Shows the bottom sheet for audio selection with callback.
  static Future<void> showForAudioSelection({
    required BuildContext context,
    required String title,
    required void Function(int surahId, int ayahId) onSelected,
    int initialSurahIndex = 0,
    int initialAyahIndex = 0,
  }) async {
    await context.showBottomSheet<void>(
      SelectSurahAyahBottomSheet(
        initialSurahIndex: initialSurahIndex,
        initialAyahIndex: initialAyahIndex,
        onSelected: onSelected,
        title: title,
      ),
    );
  }

  @override
  State<SelectSurahAyahBottomSheet> createState() =>
      _SelectSurahAyahBottomSheetState();
}

class _SelectSurahAyahBottomSheetState
    extends State<SelectSurahAyahBottomSheet> {
  late final TextEditingController _surahSearchController;
  late final TextEditingController _ayahSearchController;

  late int _selectedSurahIndex;
  late int _selectedAyahIndex;

  List<SurahEntity> _filteredSurahs = [];
  List<int> _filteredAyahs = [];

  List<SurahEntity> get _allSurahs => locate<SurahRepository>().cachedSurahs;

  int get _currentAyahCount =>
      _allSurahs.isNotEmpty ? _allSurahs[_selectedSurahIndex].totalAyah : 0;

  @override
  void initState() {
    super.initState();
    _surahSearchController = TextEditingController();
    _ayahSearchController = TextEditingController();
    _selectedSurahIndex = widget.initialSurahIndex;
    _selectedAyahIndex = widget.initialAyahIndex;

    // Initialize filtered lists
    _filteredSurahs = List.from(_allSurahs);
    _updateFilteredAyahs();
  }

  @override
  void dispose() {
    _surahSearchController.dispose();
    _ayahSearchController.dispose();
    super.dispose();
  }

  void _updateFilteredAyahs() {
    final count = _currentAyahCount;
    _filteredAyahs = List.generate(count, (index) => index + 1);
  }

  void _onSurahSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredSurahs = List.from(_allSurahs);
      } else {
        final lowerQuery = query.toLowerCase();
        _filteredSurahs = _allSurahs.where((surah) {
          return surah.nameEn.toLowerCase().contains(lowerQuery) ||
              surah.nameBn.contains(query) ||
              surah.name.contains(query) ||
              surah.serial.toString().contains(query) ||
              surah.meaning.toLowerCase().contains(lowerQuery) ||
              surah.meaningBn.contains(query);
        }).toList();
      }
    });
  }

  void _onAyahSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _updateFilteredAyahs();
      } else {
        final count = _currentAyahCount;
        _filteredAyahs = List.generate(
          count,
          (index) => index + 1,
        ).where((ayah) => ayah.toString().contains(query)).toList();
      }
    });
  }

  void _onSurahSelected(int surahIndex) {
    setState(() {
      _selectedSurahIndex = surahIndex;
      _selectedAyahIndex = 0;
      _ayahSearchController.clear();
      _updateFilteredAyahs();
    });
  }

  void _onAyahSelected(int ayahIndex) {
    setState(() {
      _selectedAyahIndex = ayahIndex;
    });
  }

  void _jumpToAyah() {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Close the bottom sheet
    Navigator.of(context).pop();

    // Navigate to Quran Details Page
    context.navigatorPush(
      QuranDetailsPage(
        surah: selectedSurah,
        initialAyahNumber: selectedAyahNumber,
      ),
    );
  }

  void _jumpToTafseer() {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Create a placeholder AyahEntity for navigation
    final AyahEntity placeholderAyah = AyahEntity(
      id: selectedAyahNumber,
      surahNumber: selectedSurah.serial,
      ayahNumber: selectedAyahNumber,
      arabicText: '',
      translation: '',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    );

    // Close the bottom sheet
    Navigator.of(context).pop();

    // Navigate to Tafsir Details Page
    context.navigatorPush(
      TafsirDetailsPage(
        ayah: placeholderAyah,
        allAyahsInSurah: [placeholderAyah],
      ),
    );
  }

  /// Handle selection callback mode
  void _onSelectPressed() {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Close the bottom sheet
    Navigator.of(context).pop();

    // Return selection via callback
    widget.onSelected?.call(selectedSurah.serial, selectedAyahNumber);
  }

  /// Check if in callback selection mode
  bool get _isSelectionMode => widget.onSelected != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.92,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(twentyPx),
          topRight: Radius.circular(twentyPx),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          BottomSheetHeader(
            theme: theme,
            title: widget.title ?? context.l10n.jumpToAyah,
          ),

          gapH16,

          // Surah and Ayah columns
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: twentyPx),
              child: Row(
                children: [
                  SurahListColumn(
                    theme: theme,
                    selectedSurahIndex: _selectedSurahIndex,
                    filteredSurahs: _filteredSurahs,
                    onSearchChanged: _onSurahSearchChanged,
                    surahSearchController: _surahSearchController,
                    onSurahSelected: _onSurahSelected,
                    initialSurahIndex: _selectedSurahIndex,
                  ),
                  gapW10,
                  AyahListColumn(
                    theme: theme,
                    selectedAyahIndex: _selectedAyahIndex,
                    filteredAyahs: _filteredAyahs,
                    onSearchChanged: _onAyahSearchChanged,
                    ayahSearchController: _ayahSearchController,
                    onAyahSelected: _onAyahSelected,
                    initialAyahIndex: _selectedAyahIndex,
                  ),
                ],
              ),
            ),
          ),

          // Action buttons - different for selection mode vs navigation mode
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: twentyPx,
              vertical: tenPx,
            ),
            child: _isSelectionMode
                ? TwoWayActionButton(
                    theme: theme,
                    submitButtonTitle: context.l10n.done,
                    cancelButtonTitle: context.l10n.cancel,
                    onSubmitButtonTap: _onSelectPressed,
                    onCancelButtonTap: () => Navigator.of(context).pop(),
                    submitButtonBgColor: colors.primaryColor,
                    submitButtonTextColor: colors.buttonTextColor,
                    cancelButtonBgColor: colors.cardBgColor,
                    cancelButtonTextColor: colors.titleColor,
                    commonFontSize: context.headlineMediumFontSize,
                    commonFontWeight: FontWeight.w600,
                  )
                : TwoWayActionButton(
                    theme: theme,
                    submitButtonTitle: context.l10n.jumpToAyah,
                    cancelButtonTitle: context.l10n.jumpToTafseer,
                    onSubmitButtonTap: _jumpToAyah,
                    onCancelButtonTap: _jumpToTafseer,
                    submitButtonBgColor: colors.primaryColor,
                    submitButtonTextColor: colors.buttonTextColor,
                    cancelButtonBgColor: colors.primaryColor,
                    cancelButtonTextColor: colors.buttonTextColor,
                    commonFontSize: context.headlineMediumFontSize,
                    commonFontWeight: FontWeight.w600,
                  ),
          ),

          // Bottom safe area padding
          SizedBox(height: MediaQuery.of(context).padding.bottom + twentyPx),
        ],
      ),
    );
  }
}
