import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/tafsir_details_page.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/ayah_repository.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_ayah/jump_to_ayah_header.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_ayah/jump_to_ayah_wheel_scroller.dart';

/// Modal widget for jumping to a specific Ayah in the Quran
/// Displays parallel wheel scrollers for Surah selection and Ayah number selection
class JumpToAyahModal extends StatefulWidget {
  const JumpToAyahModal({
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

  /// Optional custom title for the modal.
  final String? title;

  /// Shows the modal for selecting Surah and Ayah (for audio settings, etc.)
  static Future<void> showForSelection({
    required BuildContext context,
    required String title,
    required void Function(int surahId, int ayahId) onSelected,
    int initialSurahIndex = 0,
    int initialAyahIndex = 0,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (context) => JumpToAyahModal(
        initialSurahIndex: initialSurahIndex,
        initialAyahIndex: initialAyahIndex,
        onSelected: onSelected,
        title: title,
      ),
    );
  }

  @override
  State<JumpToAyahModal> createState() => _JumpToAyahModalState();
}

class _JumpToAyahModalState extends State<JumpToAyahModal> {
  late FixedExtentScrollController _surahScrollController;
  late FixedExtentScrollController _ayahScrollController;
  late TextEditingController _surahSearchController;
  late TextEditingController _ayahSearchController;

  late int _selectedSurahIndex;
  late int _selectedAyahIndex;

  List<SurahEntity> get _allSurahs => locate<SurahRepository>().cachedSurahs;

  // Get ayah count for selected surah
  int get _currentAyahCount =>
      _allSurahs.isNotEmpty ? _allSurahs[_selectedSurahIndex].totalAyah : 0;

  /// Check if in callback selection mode
  bool get _isSelectionMode => widget.onSelected != null;

  @override
  void initState() {
    super.initState();
    _selectedSurahIndex = widget.initialSurahIndex;
    _selectedAyahIndex = widget.initialAyahIndex;
    _surahScrollController = FixedExtentScrollController(
      initialItem: _selectedSurahIndex,
    );
    _ayahScrollController = FixedExtentScrollController(
      initialItem: _selectedAyahIndex,
    );
    _surahSearchController = TextEditingController();
    _ayahSearchController = TextEditingController();
  }

  @override
  void dispose() {
    _surahScrollController.dispose();
    _ayahScrollController.dispose();
    _surahSearchController.dispose();
    _ayahSearchController.dispose();
    super.dispose();
  }

  /// Handle Surah search - scroll to matching surah
  void _onSurahSearchChanged(String query) {
    if (query.isEmpty) return;

    final lowerQuery = query.toLowerCase();

    // Find matching surah index
    int matchIndex = -1;

    // First try to match by serial number
    final serialMatch = int.tryParse(query);
    if (serialMatch != null &&
        serialMatch > 0 &&
        serialMatch <= _allSurahs.length) {
      matchIndex = serialMatch - 1;
    } else {
      // Try to match by name
      for (int i = 0; i < _allSurahs.length; i++) {
        final surah = _allSurahs[i];
        if (surah.nameEn.toLowerCase().startsWith(lowerQuery) ||
            surah.nameBn.startsWith(query) ||
            surah.name.startsWith(query)) {
          matchIndex = i;
          break;
        }
      }

      // If no startsWith match, try contains
      if (matchIndex == -1) {
        for (int i = 0; i < _allSurahs.length; i++) {
          final surah = _allSurahs[i];
          if (surah.nameEn.toLowerCase().contains(lowerQuery) ||
              surah.nameBn.contains(query) ||
              surah.name.contains(query)) {
            matchIndex = i;
            break;
          }
        }
      }
    }

    if (matchIndex != -1) {
      _surahScrollController.animateToItem(
        matchIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Handle Ayah search - scroll to specific ayah number
  void _onAyahSearchChanged(String query) {
    if (query.isEmpty) return;

    final ayahNumber = int.tryParse(query);
    if (ayahNumber != null &&
        ayahNumber > 0 &&
        ayahNumber <= _currentAyahCount) {
      _ayahScrollController.animateToItem(
        ayahNumber - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Handle Surah selection change
  void _onSurahChanged(int index) {
    setState(() {
      _selectedSurahIndex = index;
      // Reset ayah selection if it exceeds new surah's ayah count
      if (_selectedAyahIndex >= _currentAyahCount) {
        _selectedAyahIndex = 0;
        _ayahScrollController.animateToItem(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  /// Handle Ayah selection change
  void _onAyahChanged(int index) {
    setState(() {
      _selectedAyahIndex = index;
    });
  }

  /// Navigate to Quran Details Page for the selected Surah and Ayah
  void _goToAyah() {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Close modal first
    Navigator.of(context).pop();

    // Navigate to Quran Details Page
    context.navigatorPush(
      QuranDetailsPage(
        surah: selectedSurah,
        initialAyahNumber: selectedAyahNumber,
      ),
    );
  }

  /// Navigate to Tafsir Details Page for the selected Surah and Ayah
  Future<void> _goToTafsir() async {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Fetch actual Ayah data
    final AyahRepository ayahRepository = locate<AyahRepository>();
    final List<AyahEntity> ayahs = await ayahRepository.getAyahsBySurah(
      selectedSurah.serial,
    );

    if (ayahs.isEmpty) return;

    final AyahEntity selectedAyah = ayahs.firstWhere(
      (a) => a.ayahNumber == selectedAyahNumber,
      orElse: () => ayahs.first,
    );

    if (!mounted) return;

    // Close modal first
    Navigator.of(context).pop();

    // Navigate to Tafsir Details Page
    context.navigatorPush(
      TafsirDetailsPage(ayah: selectedAyah, allAyahsInSurah: ayahs),
    );
  }

  /// Handle selection callback mode
  void _onSelectPressed() {
    if (_allSurahs.isEmpty) return;

    final SurahEntity selectedSurah = _allSurahs[_selectedSurahIndex];
    final int selectedAyahNumber = _selectedAyahIndex + 1;

    // Close modal first
    Navigator.of(context).pop();

    // Return selection via callback
    widget.onSelected?.call(selectedSurah.serial, selectedAyahNumber);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final ThemeData theme = Theme.of(context);
    final double screenHeight = MediaQuery.sizeOf(context).height;
    final double keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    // Calculate available height considering keyboard
    final double availableHeight = screenHeight - keyboardHeight;

    return Dialog(
      backgroundColor: themeColor.backgroundColor.withValues(alpha: 0),
      insetPadding: padding16,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: availableHeight * 0.85,
          maxWidth: 400,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: themeColor.backgroundColor,
            borderRadius: radius16,
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.15),
                blurRadius: twentyPx,
                spreadRadius: twoPx,
                offset: const Offset(0, tenPx),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              gapH24,

              // Header with search inputs (fixed)
              JumpToAyahHeader(
                surahSearchController: _surahSearchController,
                ayahSearchController: _ayahSearchController,
                onSurahSearchChanged: _onSurahSearchChanged,
                onAyahSearchChanged: _onAyahSearchChanged,
              ),

              gapH16,

              // Wheel scrollers - Flexible so it shrinks when keyboard opens
              Flexible(
                child: Padding(
                  padding: paddingH12,
                  child: JumpToAyahWheelScroller(
                    surahScrollController: _surahScrollController,
                    ayahScrollController: _ayahScrollController,
                    allSurahs: _allSurahs,
                    selectedSurahIndex: _selectedSurahIndex,
                    selectedAyahIndex: _selectedAyahIndex,
                    currentAyahCount: _currentAyahCount,
                    onSurahChanged: _onSurahChanged,
                    onAyahChanged: _onAyahChanged,
                  ),
                ),
              ),

              gapH20,

              // Action buttons - different for selection mode vs navigation mode
              Padding(
                padding: paddingH20,
                child: _isSelectionMode
                    ? TwoWayActionButton(
                        theme: theme,
                        cancelButtonTitle: context.l10n.cancel,
                        submitButtonTitle: context.l10n.done,
                        onCancelButtonTap: () => Navigator.of(context).pop(),
                        onSubmitButtonTap: _onSelectPressed,
                        submitButtonBgColor: themeColor.primaryColor,
                        submitButtonTextColor: theme.colorScheme.onPrimary,
                        cancelButtonBgColor: themeColor.primaryColor10,
                        cancelButtonTextColor: themeColor.titleColor,
                        commonFontSize: fourteenPx,
                        commonFontWeight: FontWeight.w600,
                        buttonRadius: twelvePx,
                        buttonHeight: fiftyPx,
                      )
                    : TwoWayActionButton(
                        theme: theme,
                        cancelButtonTitle: context.l10n.jumpToTafseer,
                        submitButtonTitle: context.l10n.jumpToAyah,
                        onCancelButtonTap: _goToTafsir,
                        onSubmitButtonTap: _goToAyah,
                        submitButtonBgColor: themeColor.primaryColor,
                        submitButtonTextColor: theme.colorScheme.onPrimary,
                        cancelButtonBgColor: themeColor.primaryColor,
                        cancelButtonTextColor: theme.colorScheme.onPrimary,
                        commonFontSize: fourteenPx,
                        commonFontWeight: FontWeight.w600,
                        buttonRadius: twelvePx,
                        buttonHeight: fiftyPx,
                      ),
              ),

              gapH24,
            ],
          ),
        ),
      ),
    );
  }
}
