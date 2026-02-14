import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/domain/entities/emotion.dart'
    as domain;
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/entities/prayer.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';
import 'package:one_ummah/features/journal/presentation/widgets/emotion_selector.dart';
import 'package:one_ummah/features/journal/presentation/widgets/fasting_tracker.dart';
import 'package:one_ummah/features/journal/presentation/widgets/prayer_tracker.dart';
import 'package:one_ummah/features/journal/presentation/widgets/sunnah_checklist.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';

/// Journal entry page for adding or editing daily reflections and check-ins
class JournalEntryPage extends StatefulWidget {
  /// Optional date for editing an existing entry
  final DateTime? entryDate;

  const JournalEntryPage({
    super.key,
    this.entryDate,
  });

  @override
  State<JournalEntryPage> createState() => _JournalEntryPageState();
}

class _JournalEntryPageState extends State<JournalEntryPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _reflectionController = TextEditingController();

  // Reflections tab state
  Set<String> _selectedEmotionIds = {};
  static const int _maxCharacterCount = 5000;

  // Check-in tab state
  Set<JournalPrayerType> _completedPrayers = {};
  bool _isFasting = false;
  Set<String> _completedSunnahItems = {};
  Set<String> _expandedSunnahCategories = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _reflectionController.dispose();
    super.dispose();
  }

  void _onEmotionSelectionChanged(Set<String> selectedIds) {
    setState(() {
      _selectedEmotionIds = selectedIds;
    });
  }

  void _onPrayerToggle(JournalPrayerType prayer) {
    setState(() {
      if (_completedPrayers.contains(prayer)) {
        _completedPrayers = Set.from(_completedPrayers)..remove(prayer);
      } else {
        _completedPrayers = Set.from(_completedPrayers)..add(prayer);
      }
    });
  }

  void _onFastingChanged(bool value) {
    setState(() {
      _isFasting = value;
    });
  }

  void _onSunnahItemToggle(String itemId) {
    setState(() {
      if (_completedSunnahItems.contains(itemId)) {
        _completedSunnahItems = Set.from(_completedSunnahItems)..remove(itemId);
      } else {
        _completedSunnahItems = Set.from(_completedSunnahItems)..add(itemId);
      }
    });
  }

  void _onSunnahCategoryToggle(String categoryId) {
    setState(() {
      if (_expandedSunnahCategories.contains(categoryId)) {
        _expandedSunnahCategories = Set.from(_expandedSunnahCategories)
          ..remove(categoryId);
      } else {
        _expandedSunnahCategories = Set.from(_expandedSunnahCategories)
          ..add(categoryId);
      }
    });
  }

  Future<void> _saveEntry() async {
    final DateTime entryDate = widget.entryDate ?? DateTime.now();
    final String entryId = JournalEntry.generateId(entryDate);

    // Map emotion IDs to domain Emotion enums
    final List<domain.Emotion> emotions = _selectedEmotionIds
        .map((id) {
          try {
            return domain.Emotion.values.byName(id);
          } catch (_) {
            return null;
          }
        })
        .whereType<domain.Emotion>()
        .toList();

    // Map UI prayer types to domain Prayer enums (excluding tahajjud/witr)
    final List<Prayer> completedPrayers = _completedPrayers
        .where((p) =>
            p != JournalPrayerType.tahajjud && p != JournalPrayerType.witr)
        .map((p) {
          try {
            return Prayer.values.byName(p.name.toLowerCase());
          } catch (_) {
            return null;
          }
        })
        .whereType<Prayer>()
        .toList();

    // Check if tahajjud and witr are completed
    final bool tahajjudPrayer =
        _completedPrayers.contains(JournalPrayerType.tahajjud);
    final bool witrPrayer = _completedPrayers.contains(JournalPrayerType.witr);

    // Create the journal entry
    final entry = JournalEntry(
      id: entryId,
      date: entryDate,
      reflections: _reflectionController.text.isNotEmpty
          ? _reflectionController.text
          : null,
      emotions: emotions,
      completedPrayers: completedPrayers,
      tahajjudPrayer: tahajjudPrayer,
      witrPrayer: witrPrayer,
      didFast: _isFasting,
      completedSunnah: _completedSunnahItems.toList(),
    );

    try {
      // Save the entry using the repository
      final repository = locate<JournalRepository>();
      await repository.saveEntry(entry);

      if (mounted) {
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Entry saved successfully!'),
            backgroundColor: AppColor.primaryColorLight100,
          ),
        );
        context.navigatorPop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save entry: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Add today's entry",
      ),
      body: Column(
        children: [
          // Tab bar
          Padding(
            padding: paddingH12,
            child: CustomTabBar(
              tabController: _tabController,
              backgroundColor: themeColor.cardBgColor,
              border: Border.all(
                color: themeColor.primaryColor10,
              ),
              unselectedLabelColor: themeColor.textPrimaryColor,
              selectedColor: themeColor.primaryColor,
              labelColor: AppColor.white,
              selectedFontSize: context.bodyMediumFontSize,
              unselectedFontSize: context.bodyMediumFontSize,
              tabs: const [
                Tab(text: 'Reflections'),
                Tab(text: 'Check-in'),
              ],
            ),
          ),
          gapH16,
          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildReflectionsTab(themeColor),
                _buildCheckInTab(themeColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReflectionsTab(AppThemeColor themeColor) {
    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thoughts section
          Text(
            'What are your thoughts today?',
            style: TextStyle(
              fontSize: context.bodyLargeFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          // Text input area
          Container(
            decoration: BoxDecoration(
              color: themeColor.cardBgColor,
              borderRadius: radius16,
              border: Border.all(
                color: themeColor.borderColor,
                width: onePx,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextField(
                  controller: _reflectionController,
                  maxLines: 8,
                  maxLength: _maxCharacterCount,
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    color: themeColor.textPrimaryColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Write down your reflections here',
                    hintStyle: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      color: themeColor.subTitleColor,
                    ),
                    border: InputBorder.none,
                    contentPadding: padding16,
                    counterText: '',
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                // Character counter
                Padding(
                  padding: const EdgeInsets.only(
                    right: sixteenPx,
                    bottom: twelvePx,
                  ),
                  child: Text(
                    '${_reflectionController.text.length}/$_maxCharacterCount',
                    style: TextStyle(
                      fontSize: context.labelExtraSmallFontSize,
                      color: themeColor.subTitleColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          gapH24,

          // Emotions section
          Text(
            'How did you feel today?',
            style: TextStyle(
              fontSize: context.bodyLargeFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          // Need to use Transform.translate to offset the horizontal padding
          Transform.translate(
            offset: const Offset(-sixteenPx, 0),
            child: EmotionSelector(
              selectedEmotionIds: _selectedEmotionIds,
              onSelectionChanged: _onEmotionSelectionChanged,
            ),
          ),
          gapH24,

          // Photo upload section
          Text(
            'How would you remember today?',
            style: TextStyle(
              fontSize: context.bodyLargeFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          _buildPhotoUploadSection(themeColor),
          gapH30,
        ],
      ),
    );
  }

  Widget _buildPhotoUploadSection(AppThemeColor themeColor) {
    return GestureDetector(
      onTap: () {
        // TODO: Implement image picker
      },
      child: Container(
        width: double.infinity,
        padding: padding24,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius16,
          border: Border.all(
            color: themeColor.borderColor,
            style: BorderStyle.solid,
            width: onePx,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: fiftyPx,
              height: fiftyPx,
              decoration: BoxDecoration(
                color: themeColor.primaryColor10,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.camera_alt_outlined,
                size: twentyFourPx,
                color: themeColor.primaryColor,
              ),
            ),
            gapH12,
            Text(
              "Upload a photo to remember today's highlights",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                color: themeColor.subTitleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckInTab(AppThemeColor themeColor) {
    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Prayers section
          Text(
            'Prayers',
            style: TextStyle(
              fontSize: context.bodyLargeFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          PrayerTracker(
            completedPrayers: _completedPrayers,
            onPrayerToggle: _onPrayerToggle,
          ),
          gapH24,

          // Fasting section
          Text(
            'Fasting',
            style: TextStyle(
              fontSize: context.bodyLargeFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          FastingTracker(
            isFasting: _isFasting,
            onChanged: _onFastingChanged,
          ),
          gapH24,

          // Sunnah checklist section
          SunnahChecklist.withDefaults(
            completedItems: _completedSunnahItems,
            expandedCategories: _expandedSunnahCategories,
            onItemToggle: _onSunnahItemToggle,
            onCategoryToggle: _onSunnahCategoryToggle,
          ),
          gapH30,

          // Save button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveEntry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColorLight100,
                foregroundColor: AppColor.white,
                padding: paddingV16,
                shape: RoundedRectangleBorder(
                  borderRadius: radius12,
                ),
                elevation: 0,
              ),
              child: Text(
                "Save today's entry",
                style: TextStyle(
                  fontSize: context.buttonTextFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).padding.bottom + twentyPx,
          ),
        ],
      ),
    );
  }
}
