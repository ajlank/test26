import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/static/ui_const.dart';

class CustomizableFeedbackWidget extends StatelessWidget {
  final String messageTitle;
  final String? messageDescription;
  final String? svgPath;
  final double? svgHeight;
  final double? descriptionFontSize;

  const CustomizableFeedbackWidget({
    super.key,
    required this.messageTitle,
    this.svgPath,
    this.messageDescription,
    this.svgHeight,
    this.descriptionFontSize,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Size screen = MediaQuery.of(context).size;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (svgPath != null) ...[
            SvgPicture.asset(svgPath!, height: svgHeight ?? screen.width * .4),
            gapH30,
          ],
          Text(
            messageTitle,
            style: theme.textTheme.titleLarge!.copyWith(
              color: theme.primaryColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          if (messageDescription != null) ...[
            gapH12,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                messageDescription!,
                style: theme.textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: descriptionFontSize,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
