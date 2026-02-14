import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Widget that builds the main tafsir body content (PageView)
/// Displays a horizontal page view for navigating between ayahs
class TafsirBodyWidget extends StatelessWidget {
  const TafsirBodyWidget({
    super.key,
    required this.ayahs,
    required this.pageController,
    required this.isSettingsOpen,
    required this.onPageChanged,
    required this.itemBuilder,
    required this.l10n,
  });

  final List<AyahEntity> ayahs;
  final PageController pageController;
  final bool isSettingsOpen;
  final ValueChanged<int> onPageChanged;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    if (ayahs.isEmpty) {
      return Center(
        child: Padding(
          padding: padding20,
          child: Text(
            l10n.noAyahsAvailable,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.textSecondaryColor,
            ),
          ),
        ),
      );
    }

    return PageView.builder(
      controller: pageController,
      itemCount: ayahs.length,
      physics: isSettingsOpen ? const NeverScrollableScrollPhysics() : null,
      onPageChanged: onPageChanged,
      itemBuilder: itemBuilder,
    );
  }
}
