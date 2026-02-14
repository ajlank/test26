import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_item.dart';

class InspirationStoryCircle extends StatelessWidget {
  final InspirationStory story;
  final VoidCallback? onTap;

  const InspirationStoryCircle({super.key, required this.story, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: seventyPx,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: sixtyPx,
              height: sixtyPx,
              padding: EdgeInsets.all(threePx),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: story.isViewed
                      ? [Colors.grey.shade400, Colors.grey.shade300]
                      : [AppColor.primaryColorLight100, AppColor.primaryColorLight50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(twoPx),
                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColor.white),
                child: story.imagePath != null
                    ? ClipOval(child: Image.asset(story.imagePath!, fit: BoxFit.cover))
                    : Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: story.gradientColors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
              ),
            ),
            gapH8,
            Text(
              story.title,
              style: TextStyle(
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.w500,
                color: AppColor.textPrimaryColorLight,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class InspirationStoriesRow extends StatelessWidget {
  final List<InspirationStory> stories;
  final Function(InspirationStory)? onStoryTap;

  const InspirationStoriesRow({super.key, required this.stories, this.onStoryTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ninetyPx,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: twelvePx),
        itemCount: stories.length,
        separatorBuilder: (_, _) => gapW12,
        itemBuilder: (context, index) {
          final story = stories[index];
          return InspirationStoryCircle(story: story, onTap: () => onStoryTap?.call(story));
        },
      ),
    );
  }
}
