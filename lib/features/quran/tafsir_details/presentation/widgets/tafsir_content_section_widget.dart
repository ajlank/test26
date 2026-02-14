import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_content_view.dart';

/// Widget that displays tafsir content based on selected tab index
/// Shows download prompt when no tafsir sources available
class TafsirContentSectionWidget extends StatelessWidget {
  const TafsirContentSectionWidget({
    super.key,
    required this.ayah,
    required this.selectedTabIndex,
    required this.tafsirSources,
    required this.getTafsirText,
    required this.isLoading,
    required this.errorMessage,
    required this.onNavigateToAddTafsirSources,
  });

  final AyahEntity ayah;
  final int selectedTabIndex;
  final List<TafsirSourceModel> tafsirSources;
  final Future<String?> Function(int surahNumber, int ayahNumber, String tafsirKey) getTafsirText;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onNavigateToAddTafsirSources;

  @override
  Widget build(BuildContext context) {
    // If no tafsir sources available, show prompt to download
    if (tafsirSources.isEmpty) {
      return _buildEmptyStateWidget(context);
    }

    // If index is within tafsir sources range, show content
    if (selectedTabIndex >= 0 && selectedTabIndex < tafsirSources.length) {
      final TafsirSourceModel selectedSource = tafsirSources[selectedTabIndex];

      return TafsirContentView(
        ayah: ayah,
        tafsirSource: selectedSource,
        getTafsirText: getTafsirText,
        isLoading: isLoading,
        errorMessage: errorMessage,
      );
    }

    // Add More tab or invalid index - return empty
    return const SizedBox.shrink();
  }

  Widget _buildEmptyStateWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(thirtyTwoPx),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.menu_book_rounded,
            size: 64.0,
            color: context.colors.textSecondaryColor.withValues(alpha: 0.5),
          ),
          gapH16,
          Text(
            'No Tafsir Downloaded',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colors.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          gapH8,
          Text(
            'Download tafsir sources to read detailed explanations of the Quran',
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          gapH24,
          ElevatedButton.icon(
            onPressed: onNavigateToAddTafsirSources,
            icon: const Icon(Icons.download_rounded, size: twentyPx),
            label: const Text('Download Tafsir'),
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: twentyFourPx,
                vertical: twelvePx,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
