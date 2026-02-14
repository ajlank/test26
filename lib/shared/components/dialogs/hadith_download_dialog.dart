import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class HadithDownloadDialog extends StatefulWidget {
  final HadithBookEntity book;
  final String languageCode;

  const HadithDownloadDialog({
    super.key,
    required this.book,
    required this.languageCode,
  });

  @override
  State<HadithDownloadDialog> createState() => _HadithDownloadDialogState();

  static Future<bool> show(
    BuildContext context, {
    required HadithBookEntity book,
    required String languageCode,
  }) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) =>
              HadithDownloadDialog(book: book, languageCode: languageCode),
        ) ??
        false;
  }
}

class _HadithDownloadDialogState extends State<HadithDownloadDialog> {
  double _progress = 0;
  bool _isDownloading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _startDownload();
  }

  Future<void> _startDownload() async {
    setState(() {
      _isDownloading = true;
      _error = null;
    });

    try {
      final downloader = locate<HadithDownloadService>();
      await downloader.downloadAndExtractBook(
        bookName: widget.book.bookName,
        languageCode: widget.languageCode,
        onProgress: (progress) {
          setState(() {
            _progress = progress;
          });
        },
      );
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;
    final bookTitle = widget.book.getTitle(widget.languageCode);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: radius12),
      backgroundColor: themeColor.cardBgColor,
      child: Padding(
        padding: padding24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _error != null ? 'Download Failed' : 'Downloading $bookTitle',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: themeColor.textPrimaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            gapH20,
            if (_error != null) ...[
              Text(
                _error!,
                style: context.textTheme.bodySmall?.copyWith(
                  color: themeColor.hadithDaifColor,
                ),
                textAlign: TextAlign.center,
              ),
              gapH24,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(l10n.cancel),
                  ),
                  gapW12,
                  ElevatedButton(
                    onPressed: _startDownload,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeColor.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ] else ...[
              LinearProgressIndicator(
                value: _progress,
                backgroundColor: themeColor.borderColor.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(
                  themeColor.primaryColor,
                ),
              ),
              gapH12,
              Text(
                '${(_progress * 100).toStringAsFixed(1)}%',
                style: context.textTheme.labelMedium?.copyWith(
                  color: themeColor.textSecondaryColor,
                ),
              ),
              if (_isDownloading) ...[
                gapH24,
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.cancel),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
