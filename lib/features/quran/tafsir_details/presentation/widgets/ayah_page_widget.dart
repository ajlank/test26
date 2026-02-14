import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/create_note_bottom_sheet.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/expandable_ayah_widget.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/note_details_widget.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_tab_bar_delegate.dart';

/// Widget that builds an individual ayah page with scrollable content
/// Uses NestedScrollView for sticky TabBar behavior
class AyahPageWidget extends StatelessWidget {
  const AyahPageWidget({
    super.key,
    required this.ayah,
    required this.scrollController,
    required this.isSettingsOpen,
    required this.isAyahExpanded,
    required this.currentAyahNote,
    required this.onToggleAyahExpansion,
    required this.onEditNote,
    required this.onDeleteNote,
    required this.tabBarContent,
    required this.tafsirContent,
  });

  final AyahEntity ayah;
  final ScrollController scrollController;
  final bool isSettingsOpen;
  final bool isAyahExpanded;
  final NoteEntity? currentAyahNote;
  final VoidCallback onToggleAyahExpansion;
  final VoidCallback onEditNote;
  final VoidCallback onDeleteNote;
  final Widget tabBarContent;
  final Widget tafsirContent;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    // Top padding for AppBar - use viewPadding for consistent behavior across all devices
    final double topPadding =
        kToolbarHeight + MediaQuery.of(context).viewPadding.top;

    // Gap from top when tab bar is sticky
    const double stickyTopOffset = twelvePx;

    return NestedScrollView(
      controller: scrollController,
      floatHeaderSlivers: true,
      physics: isSettingsOpen ? const NeverScrollableScrollPhysics() : null,
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          // Header content that scrolls away
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Top padding to account for app bar
                SizedBox(height: topPadding),

                // Expandable Ayah section (scrolls away)
                ExpandableAyahWidget(
                  ayah: ayah,
                  isExpanded: isAyahExpanded,
                  onToggle: onToggleAyahExpansion,
                ),

                // Note details widget (between ayah card and tafsir tab bar)
                if (currentAyahNote != null)
                  Padding(
                    padding: const EdgeInsets.only(top: eightPx),
                    child: NoteDetailsWidget(
                      note: currentAyahNote,
                      onEdit: onEditNote,
                      onDelete: onDeleteNote,
                    ),
                  ),
              ],
            ),
          ),

          // Pinned spacer for top gap (creates visible offset when sticky)
          SliverPersistentHeader(
            pinned: true,
            delegate: StickySpacerDelegate(
              height: stickyTopOffset,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            ),
          ),

          // Pinned TabBar (sticks below the spacer)
          SliverPersistentHeader(
            pinned: true,
            delegate: TafsirTabBarDelegate(
              tabBar: tabBarContent,
              cardBackgroundColor: themeColor.cardBgColor,
              tabBarHeight: 48.0,
              horizontalPadding: paddingH12,
            ),
          ),
        ];
      },
      // Body now only contains the scrollable content
      body: Padding(
        padding: paddingH12,
        child: Container(
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(twelvePx),
            ),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(twelvePx),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 120),
              child: tafsirContent,
            ),
          ),
        ),
      ),
    );
  }
}
