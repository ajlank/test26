import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';

/// Widget that displays a circular badge for Quran ayah numbers
///
/// This widget shows the ayah number in a rounded container with optional
/// bookmark and pin icons, following the Quran-Majeed design pattern.
class AyahBadgeWidget extends StatelessWidget {
  /// The ayah number to display
  final int ayahNumber;

  /// Whether this ayah is bookmarked
  final bool isBookmarked;

  /// Whether this ayah is pinned
  final bool isPinned;

  /// Whether this ayah requires Sajdah (prostration)
  final bool isSajdah;

  /// Theme configuration for the badge
  final ContentCardTheme theme;

  /// Callback when the badge is tapped
  final VoidCallback? onTap;

  const AyahBadgeWidget({
    super.key,
    required this.ayahNumber,
    required this.theme,
    this.isBookmarked = false,
    this.isPinned = false,
    this.isSajdah = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle badgeTextStyle =
        theme.ayahBadgeTextStyle ??
        Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).primaryColor,
        );

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(left: tenPx),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Bookmark icon (if bookmarked)
            if (isBookmarked) ...[
              Icon(
                Icons.bookmark,
                size: sixteenPx,
                color: badgeTextStyle.color,
              ),
              gapW10,
            ],
            // Pin icon (if pinned)
            if (isPinned) ...[
              Icon(
                Icons.push_pin,
                size: sixteenPx,
                color: badgeTextStyle.color,
              ),
              gapW10,
            ],
            // Ayah number text (no background)
            Text(
              ayahNumber.toString(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: badgeTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
