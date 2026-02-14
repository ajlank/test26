import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import '../models/content_card_theme.dart';

class ContentCardReference extends StatelessWidget {
  final String referenceText;

  final ContentCardTheme theme;

  final String? labelText;

  final bool useContentPadding;

  const ContentCardReference({
    super.key,
    required this.referenceText,
    required this.theme,
    this.labelText,
    this.useContentPadding = true,
  });

  @override
  Widget build(BuildContext context) {
    final String label = labelText ?? context.l10n.reference;
    final referenceContent = Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SelectionContainer.disabled(
            child: Text(label, style: theme.referenceLabelStyle),
          ),
          SizedBox(height: theme.referenceTextSpacing),
          SelectableText(
            referenceText,
            style: theme.referenceTextStyle,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );

    if (!useContentPadding) {
      return referenceContent;
    }

    return Padding(padding: theme.contentPadding, child: referenceContent);
  }
}
