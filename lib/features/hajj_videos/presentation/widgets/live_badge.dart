import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class LiveBadge extends StatelessWidget {
  const LiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding5,
      child: Container(
        padding: paddingH4,

        decoration: BoxDecoration(
          color: context.colors.liveTitle, // red background
          borderRadius: radius12, // pill shape
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.circle,
              color: Colors.white,
              size: eightPx,
            ), // small dot
            gapW2,
            Text(
              'Live',
              style: context.textTheme.bodyMedium!.copyWith(
                fontFamily: 'roboto',
                fontWeight: FontWeight.w400,
                fontSize: elevenPointSevenPx,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
