import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';
import 'package:one_ummah/features/home/presentation/widgets/announcement/home_announcement_top_bar.dart';
import 'package:one_ummah/features/home/presentation/widgets/announcement/home_announcement_body.dart';

class HomeAnnouncementWidget extends StatelessWidget {
  const HomeAnnouncementWidget({
    super.key,
    required this.announcement,
    required this.onClose,
    required this.onTap,
  });

  final HomeAnnouncementEntity announcement;
  final VoidCallback onClose;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: radius12,
          color: theme.cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeAnnouncementTopBar(
              title: announcement.post.title,
              onClose: onClose,
            ),
            HomeAnnouncementBody(
              body: announcement.post.body,
              onSeeMore: onTap,
            ),
          ],
        ),
      ),
    );
  }
}
