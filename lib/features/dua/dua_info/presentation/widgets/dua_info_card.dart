import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_info/domain/entities/dua_info_entity.dart';
import 'package:one_ummah/shared/widgets/content_details_page/content_details_page.dart';

class DuaInfoCard extends StatelessWidget {
  const DuaInfoCard({required this.duaInfo, super.key});

  final DuaInfoEntity duaInfo;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Card(
      margin: EdgeInsets.only(bottom: tenPx),
      elevation: 0,
      color: themeColor.cardBgColor,
      shape: RoundedRectangleBorder(borderRadius: radius12),
      child: InkWell(
        onTap: () => _navigateToDetails(context, duaInfo),
        borderRadius: radius12,
        child: Padding(
          padding: padding16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title row with category badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      duaInfo.name,
                      style: textTheme.bodyMedium?.copyWith(
                        color: themeColor.textPrimaryColor,
                        fontSize: context.titleMediumFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              gapH8,
              // Preview text
              Text(
                _getPreviewText(duaInfo.description),
                style: textTheme.bodyMedium?.copyWith(
                  color: themeColor.subTitleColor,
                  fontSize: context.bodySmallFontSize,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              gapH15,
              // Bottom row with metadata
              Row(
                children: [
                  if (duaInfo.arabicText != null ||
                      duaInfo.description.isNotEmpty) ...[
                    Icon(
                      Icons.translate,
                      size: fourteenPx,
                      color: themeColor.primaryColor,
                    ),
                    gapW4,
                    Text(
                      context.l10n.translation,
                      style: textTheme.bodySmall?.copyWith(
                        color: themeColor.primaryColor,
                        fontSize: context.labelExtraSmallFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    gapW12,
                  ],
                  const Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: twentyPixels,
                    color: themeColor.subTitleColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getPreviewText(String htmlContent) {
    // Remove HTML tags
    String plainText = htmlContent.replaceAll(RegExp(r'<[^>]*>'), '');
    // Normalize whitespace
    plainText = plainText.replaceAll(RegExp(r'\s+'), ' ').trim();

    if (plainText.length > 120) {
      return '${plainText.substring(0, 120)}...';
    }
    return plainText;
  }

  Future<void> _navigateToDetails(
    BuildContext context,
    DuaInfoEntity duaInfo,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await context.navigatorPush(
      ContentDetailsPage(
        title: duaInfo.name,
        headerLabel: context.l10n.duaInfo,
        headerValue: duaInfo.name,
        content: duaInfo.description,
        reference: duaInfo.reference,
      ),
    );
    if (context.mounted) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
