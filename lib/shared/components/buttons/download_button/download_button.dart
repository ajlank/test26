import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// State enum for download button
enum DownloadButtonState { notDownloaded, downloading, queued, downloaded }

/// Configuration for download button appearance
class DownloadButtonConfig {
  final double size;
  final double iconSize;
  final Color? downloadIconColor;
  final Color? progressColor;
  final Color? deleteIconColor;
  final bool showDeleteWhenDownloaded;
  final bool isBundled;

  const DownloadButtonConfig({
    this.size = 40.0,
    this.iconSize = 20.0,
    this.downloadIconColor,
    this.progressColor,
    this.deleteIconColor,
    this.showDeleteWhenDownloaded = true,
    this.isBundled = false,
  });
}

/// Reusable download button widget with multiple states
/// Supports: not downloaded, downloading (with progress), queued, and downloaded states
class DownloadButton extends StatelessWidget {
  const DownloadButton({
    super.key,
    required this.state,
    required this.onTap,
    this.onCancel,
    this.downloadProgress = 0,
    this.queuePosition = 0,
    this.config = const DownloadButtonConfig(),
  });

  /// Current state of the download button
  final DownloadButtonState state;

  /// Callback when button is tapped (download or delete based on state)
  final VoidCallback onTap;

  /// Callback when cancel is tapped during downloading/queued state
  final VoidCallback? onCancel;

  /// Download progress (0-100) for downloading state
  final double downloadProgress;

  /// Queue position for queued state
  final int queuePosition;

  /// Configuration for button appearance
  final DownloadButtonConfig config;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    switch (state) {
      case DownloadButtonState.downloaded:
        return _buildDownloadedState(themeColor);
      case DownloadButtonState.downloading:
        return _buildDownloadingIndicator(themeColor);
      case DownloadButtonState.queued:
        return _buildQueuedIndicator(themeColor, context);
      case DownloadButtonState.notDownloaded:
        return _buildDownloadButton(themeColor);
    }
  }

  /// Build download button for not downloaded state
  Widget _buildDownloadButton(AppThemeColor themeColor) {
    final color = config.downloadIconColor ?? themeColor.primaryColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(config.size / 2),
      child: SizedBox(
        width: config.size,
        height: config.size,
        child: Center(
          child: SvgImage(
            SvgPath.icDownload,
            width: config.iconSize,
            height: config.iconSize,
            color: color,
          ),
        ),
      ),
    );
  }

  /// Build progress indicator for downloading state
  Widget _buildDownloadingIndicator(AppThemeColor themeColor) {
    final progressColor = config.progressColor ?? themeColor.primaryColor;
    // Convert from 0-100 to 0-1 for CircularProgressIndicator
    final progressValue = downloadProgress / 100;

    return InkWell(
      onTap: onCancel ?? onTap,
      borderRadius: BorderRadius.circular(config.size / 2),
      child: SizedBox(
        width: config.size,
        height: config.size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Circular progress indicator
            SizedBox(
              width: config.size - 6,
              height: config.size - 6,
              child: CircularProgressIndicator(
                value: progressValue,
                strokeWidth: 4.0,
                backgroundColor: themeColor.borderColor.withValues(alpha: 0.3),
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              ),
            ),
            // Cancel icon in center
            SvgImage(
              SvgPath.icClose,
              width: config.iconSize,
              height: config.iconSize,
              color: progressColor,
            ),
          ],
        ),
      ),
    );
  }

  /// Build queued indicator with position badge
  Widget _buildQueuedIndicator(AppThemeColor themeColor, BuildContext context) {
    final color = config.progressColor ?? themeColor.primaryColor;

    return InkWell(
      onTap: onCancel ?? onTap,
      borderRadius: BorderRadius.circular(config.size / 2),
      child: SizedBox(
        width: config.size,
        height: config.size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Clock icon
            SvgImage(
              SvgPath.icClock2,
              width: config.iconSize,
              height: config.iconSize,
              color: color,
            ),
            // Queue position badge
            if (queuePosition > 0)
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  width: fourteenPx,
                  height: fourteenPx,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                  child: Center(
                    child: Text(
                      '$queuePosition',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontSize: ninePx,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Build state for downloaded items
  Widget _buildDownloadedState(AppThemeColor themeColor) {
    // If bundled or should not show delete, return empty space
    if (config.isBundled || !config.showDeleteWhenDownloaded) {
      return SizedBox(width: config.size, height: config.size);
    }

    // Show delete button
    final deleteColor = config.deleteIconColor ?? themeColor.hadithDaifColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(config.size / 2),
      child: SizedBox(
        width: config.size,
        height: config.size,
        child: Center(
          child: SvgImage(
            SvgPath.icTrash,
            width: config.iconSize,
            height: config.iconSize,
            color: deleteColor,
          ),
        ),
      ),
    );
  }
}
