import 'package:flutter/material.dart';

import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

/// List item widget for displaying a reciter
class ReciterListItem extends StatelessWidget {
  final ReciterEntity reciter;
  final bool isSelected;
  final int downloadCount;
  final VoidCallback? onTap;
  final VoidCallback? onDownloadTap;

  const ReciterListItem({
    super.key,
    required this.reciter,
    this.isSelected = false,
    this.downloadCount = 0,
    this.onTap,
    this.onDownloadTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return OnTapWidget(
      onTap: onTap ?? () {},
      borderRadius: twelvePx,
      child: Container(
        padding: EdgeInsets.all(twelvePx),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.primaryColor.withValues(alpha: 0.1)
              : colors.cardBgColor,
          borderRadius: BorderRadius.circular(twelvePx),
          border: Border.all(
            color: isSelected ? colors.primaryColor : colors.borderColor,
            width: isSelected ? 1.5 : onePx,
          ),
        ),
        child: Row(
          children: [
            // Reciter image
            ClipRRect(
              borderRadius: BorderRadius.circular(eightPx),
              child: Image.asset(
                reciter.imagePath ?? 'assets/images/reciters/dummy_reciter.png',
                width: fiftyPx,
                height: fiftyPx,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: fiftyPx,
                    height: fiftyPx,
                    color: colors.borderColor,
                    child: Icon(
                      Icons.person_rounded,
                      color: colors.textSecondaryColor,
                    ),
                  );
                },
              ),
            ),
            gapW12,
            // Reciter info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reciter.name,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (downloadCount > 0) ...[
                    gapH4,
                    Text(
                      '$downloadCount/114 downloaded',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: colors.textSecondaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: 'Downloads',
              onPressed: onDownloadTap,
              icon: Icon(
                Icons.download_rounded,
                color: colors.primaryColor.withValues(alpha: 0.7),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: colors.primaryColor,
                size: twentyFourPx,
              ),
          ],
        ),
      ),
    );
  }
}
