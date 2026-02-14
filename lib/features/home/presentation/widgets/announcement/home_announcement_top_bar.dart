import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class HomeAnnouncementTopBar extends StatelessWidget {
  const HomeAnnouncementTopBar({
    super.key,
    required this.title,
    required this.onClose,
  });

  final String title;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      height: 11.percentWidth,
      padding: EdgeInsets.only(left: fifteenPx, right: fifteenPx),
      decoration: BoxDecoration(
        color: context.colors.primaryColor20,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(
                  Icons.notification_important,
                  color: theme.primaryColor,
                  size: 22,
                ),
                SizedBox(width: tenPx),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: sixteenPx,
                      color: context.colors.primaryColor,
                      fontFamily: FontFamily.kalpurush,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: Icon(
              Icons.close,
              size: eighteenPx,
              color: theme.primaryColor.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
