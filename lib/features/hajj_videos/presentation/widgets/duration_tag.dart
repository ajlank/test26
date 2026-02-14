import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A gray tag to display the video duration.
class DurationTag extends StatelessWidget {
  final String duration;
  const DurationTag({super.key, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: paddingBottom5,
      child: Container(
        padding: paddingH5V0Point4,
        decoration: BoxDecoration(
          color: context.colors.appBarTitleColor.withValues(
            alpha: zeroPointOnePx,
          ),
          borderRadius: radius4,
        ),
        child: Text(
          duration,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: context.colors.appBarTitleColor,
            fontSize: elevenPointFivePx,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
