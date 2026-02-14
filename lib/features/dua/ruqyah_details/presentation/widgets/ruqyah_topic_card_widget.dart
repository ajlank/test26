import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_content_widget.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';

class RuqyahTopicCard extends StatelessWidget {
  final List<RuqyahDetailEntity> topicDetails;
  final String? searchQuery;
  final double? translationFontSize;
  final double? arabicFontSize;

  const RuqyahTopicCard({
    super.key,
    required this.topicDetails,
    this.searchQuery,
    this.translationFontSize,
    this.arabicFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: topicDetails
          .map((detail) => _buildContent(detail, context))
          .toList(growable: false),
    );
  }

  Widget _buildContent(RuqyahDetailEntity detail, BuildContext context) {
    final colors = context.colors;
    final content = detail.text ?? '';

    if (content.isEmpty) {
      return const SizedBox.shrink();
    }

    final fontSize = translationFontSize ?? sixteenPx;

    final theme = HtmlThemeConfig(
      baseFontSize: fontSize,
      lineHeight: 1.6,
      textColor: colors.textPrimaryColor,
      headingColor: colors.titleColor,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: fifteenPx,
        right: fifteenPx,
        bottom: twentyPx,
      ),
      child: HtmlContentWidget(htmlContent: content, themeConfig: theme),
    );
  }
}
