import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/note_entity.dart';

/// Card widget for displaying a note item
class NoteItemCard extends StatelessWidget {
  const NoteItemCard({
    super.key,
    required this.note,
    required this.surahName,
    this.onTap,
    this.onMenuTap,
  });

  /// The note item to display
  final NoteEntity note;

  /// Name of the surah
  final String surahName;

  /// Callback when card is tapped (navigates to ayah)
  final VoidCallback? onTap;

  /// Callback when 3-dot menu is tapped
  final VoidCallback? onMenuTap;

  /// Convert hex string to Color
  Color _getColorFromHex(String hexColor) {
    String hex = hexColor.replaceFirst('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex'; // Add alpha if not present
    }
    return Color(int.parse(hex, radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final Color noteColor = _getColorFromHex(note.color);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: tenPx),
        padding: padding12,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(color: themeColor.primaryColor10),
        ),
        child: Row(
          children: [
            // Colored note icon with background
            Container(
              width: fiftyPx,
              height: fiftyPx,
              padding: padding10,
              decoration: BoxDecoration(
                color: noteColor.withValues(alpha: 0.1),
                borderRadius: radius10,
              ),
              child: SvgPicture.asset(
                SvgPath.icNote,
                colorFilter: ColorFilter.mode(noteColor, BlendMode.srcIn),
              ),
            ),
            gapW12,
            // Title + surah-ayah info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapH4,
                  Text(
                    '${context.l10n.surah} ${note.surahId.toLocalizedString(context)}:${note.ayahNumber.toLocalizedString(context)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            // 3-dot menu (only show if onMenuTap is provided)
            if (onMenuTap != null)
              InkWell(
                onTap: onMenuTap,
                borderRadius: radius10,
                child: Padding(
                  padding: padding8,
                  child: SvgPicture.asset(
                    SvgPath.icMenuThreedot,
                    width: twentyPx,
                    height: twentyPx,
                    colorFilter: ColorFilter.mode(
                      themeColor.textSecondaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
