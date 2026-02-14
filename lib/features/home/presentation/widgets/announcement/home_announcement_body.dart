import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';

class HomeAnnouncementBody extends StatelessWidget {
  const HomeAnnouncementBody({
    super.key,
    required this.body,
    required this.onSeeMore,
  });

  final String body;
  final VoidCallback onSeeMore;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final String displayBody = body.replaceAll('\\n', '... ');
    final String truncatedBody = displayBody.length > 100
        ? '${displayBody.substring(0, 100)}...'
        : displayBody;

    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(twelvePx),
          bottomRight: Radius.circular(twelvePx),
        ),
      ),
      padding: EdgeInsets.only(
        left: sixteenPx,
        right: sixteenPx,
        bottom: fourteenPx,
        top: eightPx,
      ),
      child: GestureDetector(
        onTap: onSeeMore,
        child: RichText(
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          text: TextSpan(
            children: [
              TextSpan(
                text: '$truncatedBody ',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  height: 1.6,
                  fontFamily: FontFamily.kalpurush,
                  fontSize: fifteenPx,
                ),
              ),
              TextSpan(
                text: 'আরো দেখুন',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
