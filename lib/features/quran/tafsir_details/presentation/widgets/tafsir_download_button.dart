import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/shared/components/buttons/download_button/download_button.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Download button widget for tafsir items with multiple states
/// Uses the shared DownloadButton component internally
class TafsirDownloadButton extends StatelessWidget {
  const TafsirDownloadButton({
    super.key,
    required this.source,
    required this.onTap,
    this.onCancel,
    this.size = 32.0,
    this.iconSize = 16.0,
  });

  final TafsirSourceModel source;
  final VoidCallback onTap;
  final VoidCallback? onCancel;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    // Determine current state
    final DownloadButtonState state = _getState();

    return DownloadButton(
      state: state,
      onTap: onTap,
      onCancel: onCancel,
      downloadProgress: source.downloadProgress.toDouble(),
      queuePosition: source.queuePosition,
      config: DownloadButtonConfig(
        size: size,
        iconSize: iconSize,
        downloadIconColor: themeColor.primaryColor,
        progressColor: themeColor.primaryColor,
        deleteIconColor: themeColor.hadithDaifColor,
        showDeleteWhenDownloaded: !source.isBundled,
        isBundled: source.isBundled,
      ),
    );
  }

  DownloadButtonState _getState() {
    if (source.isDownloaded) {
      return DownloadButtonState.downloaded;
    }
    if (source.isDownloading) {
      return DownloadButtonState.downloading;
    }
    if (source.isQueued) {
      return DownloadButtonState.queued;
    }
    return DownloadButtonState.notDownloaded;
  }
}

/// Compact download button for use in language section headers
class LanguageDownloadAllButton extends StatelessWidget {
  const LanguageDownloadAllButton({
    super.key,
    required this.languageName,
    required this.totalSize,
    required this.onTap,
    this.onCancel,
    this.isDownloading = false,
    this.progress = 0,
  });

  final String languageName;
  final String totalSize;
  final VoidCallback onTap;
  final VoidCallback? onCancel;
  final bool isDownloading;
  final int progress;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    if (isDownloading) {
      return InkWell(
        onTap: onCancel,
        borderRadius: radius8,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: fourPx,
            vertical: fourPx,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: twentyPx,
                    height: twentyPx,
                    child: CircularProgressIndicator(
                      value: progress / 100,
                      strokeWidth: 2,
                      backgroundColor: themeColor.borderColor.withValues(
                        alpha: 0.3,
                      ),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        themeColor.primaryColor,
                      ),
                    ),
                  ),
                  SvgImage(
                    SvgPath.icX,
                    width: tenPx,
                    height: tenPx,
                    color: themeColor.primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: radius8,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: sixPx,
        ),
        decoration: BoxDecoration(
          color: themeColor.primaryColor.withValues(alpha: 0.1),
          borderRadius: radius8,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgImage(
              SvgPath.icDownload,
              width: fourteenPx,
              height: fourteenPx,
              color: themeColor.primaryColor,
            ),
            gapW4,
            Text(
              totalSize,
              style: context.textTheme.labelSmall?.copyWith(
                color: themeColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
