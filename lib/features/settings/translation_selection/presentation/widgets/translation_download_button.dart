import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/download_button/download_button.dart';

/// Download button widget for translation items with multiple states
/// Uses the shared DownloadButton component internally
class TranslationDownloadButton extends StatelessWidget {
  const TranslationDownloadButton({
    super.key,
    required this.isDownloaded,
    required this.isDownloading,
    required this.isDefault,
    required this.downloadProgress,
    required this.onDownload,
    required this.onCancel,
    this.size = 40.0,
    this.iconSize = 20.0,
  });

  final bool isDownloaded;
  final bool isDownloading;
  final bool isDefault;
  final double downloadProgress;
  final VoidCallback onDownload;
  final VoidCallback onCancel;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    // Determine current state
    final DownloadButtonState state = _getState();

    // For downloaded state, we don't show delete button
    // (selection is handled by checkbox)
    if (state == DownloadButtonState.downloaded) {
      return SizedBox(width: size, height: size);
    }

    return DownloadButton(
      state: state,
      onTap: onDownload,
      onCancel: onCancel,
      // downloadProgress is already 0-1, convert to 0-100 for DownloadButton
      downloadProgress: downloadProgress * 100,
      config: DownloadButtonConfig(
        size: size,
        iconSize: iconSize,
        downloadIconColor: themeColor.textSecondaryColor,
        progressColor: themeColor.primaryColor,
        showDeleteWhenDownloaded: false,
      ),
    );
  }

  DownloadButtonState _getState() {
    if (isDownloading) {
      return DownloadButtonState.downloading;
    }
    if (isDownloaded) {
      return DownloadButtonState.downloaded;
    }
    return DownloadButtonState.notDownloaded;
  }
}
