import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/widgets/tafsir_source_card.dart';

/// Static card widget for grouping tafsir sources (non-expandable)
/// Used for all sections - always shows all items
class TafsirGroupCard extends StatelessWidget {
  const TafsirGroupCard({
    super.key,
    required this.title,
    required this.sources,
    required this.onSourceTap,
    required this.onDownload,
    this.showCheckbox = false,
  });

  final String title;
  final List<TafsirSourceModel> sources;
  final Function(String) onSourceTap;
  final Function(String) onDownload;
  final bool showCheckbox;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: fourteenPx,
        vertical: sixPx,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(
            color: themeColor.borderColor.withValues(alpha: 0.1),
            width: onePx,
          ),
        ),
        child: Column(
          children: [
            // Header section (static, no expansion)
            _buildHeader(context, themeColor, textTheme),

            // Divider
            Divider(
              height: onePx,
              thickness: onePx,
              color: themeColor.borderColor.withValues(alpha: 0.1),
            ),

            // Content section (always visible)
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  /// Build header section with title and count
  Widget _buildHeader(
    BuildContext context,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
    return Container(
      padding: padding16,
      alignment: Alignment.centerLeft,
      child: Text(
        '$title (${sources.length})',
        style: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: themeColor.titleColor,
        ),
      ),
    );
  }

  /// Build content section with list of tafsir sources
  Widget _buildContent(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: sources.length,
      separatorBuilder: (context, index) => Divider(
        height: onePx,
        thickness: onePx,
        indent: fourteenPx,
        endIndent: fourteenPx,
        color: context.colors.borderColor.withValues(alpha: 0.05),
      ),
      itemBuilder: (context, index) {
        final TafsirSourceModel source = sources[index];
        return TafsirSourceCard(
          source: source,
          showCheckbox: showCheckbox,
          onTap: () => onSourceTap(source.id),
          onDownload: () => onDownload(source.id),
        );
      },
    );
  }
}
