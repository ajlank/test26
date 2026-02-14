import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class DrawerTitleWidget extends StatelessWidget {
  const DrawerTitleWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SizedBox(
          width: width,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Text(
              title,
              style: context.theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: context.labelSmallFontSize,
              ),
            ),
          ),
        ),
        Divider(
          color: context.colors.primaryColor10,
          thickness: 0.8,
          endIndent: twentyPx,
          indent: twentyPx,
        ),
      ],
    );
  }
}
