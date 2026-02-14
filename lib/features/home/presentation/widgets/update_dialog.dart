import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/constants.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/domain/entities/update_info_entity.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateDialog extends StatelessWidget {
  const UpdateDialog({super.key, required this.updateInfo});

  final UpdateInfoEntity updateInfo;

  static Future<void> show(
    BuildContext context,
    UpdateInfoEntity updateInfo,
  ) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => UpdateDialog(updateInfo: updateInfo),
    );
  }

  Future<void> _openStore() async {
    final String url = Platform.isIOS ? appStoreUrl : playStoreUrl;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final double screenWidth = MediaQuery.of(context).size.width;

    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: fourteenPx,
        vertical: twentyPixels,
      ),
      actionsPadding: EdgeInsets.symmetric(vertical: fivePx),
      contentPadding: EdgeInsets.zero,
      actionsAlignment: MainAxisAlignment.center,
      backgroundColor: themeColor.cardBgColor,
      shape: RoundedRectangleBorder(borderRadius: radius12),
      content: Container(
        decoration: BoxDecoration(borderRadius: radius12),
        width: screenWidth,
        height: screenWidth * 0.85,
        child: ClipRRect(
          borderRadius: radius12,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background SVG
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: screenWidth,
                  height: screenWidth * 0.65,
                  child: SvgPicture.asset(
                    SvgPath.dialogBg,
                    fit: BoxFit.fill,
                    width: screenWidth,
                  ),
                ),
              ),
              // Top icon
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: fifteenPx),
                  child: SvgPicture.asset(
                    SvgPath.dialogPlane,
                    fit: BoxFit.cover,
                    height: screenWidth * 0.25,
                    colorFilter: ColorFilter.mode(
                      themeColor.primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              // Content
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: padding20,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        updateInfo.title.isEmpty
                            ? 'Update Your App'
                            : updateInfo.title,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: themeColor.textPrimaryColor,
                        ),
                      ),
                      gapH15,
                      SizedBox(
                        width: screenWidth,
                        height: screenWidth * 0.20,
                        child: Html(
                          data: updateInfo.changeLog.isEmpty
                              ? "One Ummah app has received a major update. Update the app now to enjoy new features and an excellent user experience."
                              : updateInfo.changeLog.replaceAll("\\n", "<br>"),
                          style: {
                            "body": Style(
                              textAlign: TextAlign.center,
                              margin: Margins.zero,
                              padding: HtmlPaddings.zero,
                              fontSize: FontSize(thirteenPx),
                              lineHeight: const LineHeight(1.8),
                              color: themeColor.textSecondaryColor,
                            ),
                          },
                        ),
                      ),
                      gapH15,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _openStore,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeColor.primaryColor,
                            foregroundColor: Colors.white,
                            padding: paddingV14,
                            shape: RoundedRectangleBorder(
                              borderRadius: radius8,
                            ),
                          ),
                          child: const Text(
                            'Update',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
