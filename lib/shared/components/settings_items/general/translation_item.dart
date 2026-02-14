import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/pages/translation_selection_page.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';

/// Reusable Translation selector - can be used anywhere
class TranslationItem extends StatelessWidget {
  const TranslationItem({super.key});

  Future<String> _getSelectedTranslationsText() async {
    final cacheService = locate<LocalCacheService>();
    final List<dynamic>? cached = cacheService.getData(
      key: CacheKeys.selectedTranslations,
    );

    if (cached == null || cached.isEmpty) {
      return 'English - Sahih International';
    }

    final selected = List<String>.from(cached);
    if (selected.length == 1) {
      return _formatTranslationName(selected.first);
    }
    return '${selected.length} translations selected';
  }

  String _formatTranslationName(String fileName) {
    final parts = fileName.split('_');
    return parts
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _getSelectedTranslationsText(),
      builder: (context, snapshot) {
        final displayText = snapshot.data ?? 'Loading...';

        return SelectionBox(
          title: 'Translation',
          value: displayText,
          onTap: () => context.navigatorPush(const TranslationSelectionPage()),
        );
      },
    );
  }
}
