import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Dropdown component for selecting hadith book
/// Shows selected book or placeholder, opens selection dialog on tap
class HadithBookDropdown extends StatelessWidget {
  const HadithBookDropdown({
    super.key,
    required this.selectedBook,
    this.selectedBookTitle,
    required this.availableBooks,
    required this.bookTitles,
    required this.bookWriters,
    required this.onBookSelected,
    this.fillColor,
    this.borderColor,
  });

  final String? selectedBook;
  final String? selectedBookTitle;
  final List<String> availableBooks;
  final List<String> bookTitles;
  final List<String> bookWriters;
  final Function(String) onBookSelected;
  final Color? fillColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    // Cache theme lookups
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = context.l10n;

    return InkWell(
      onTap: () => _showBookSelectionDialog(context),
      borderRadius: radius12,
      child: Container(
        padding: paddingH14 + paddingV14,
        decoration: BoxDecoration(
          color: fillColor ?? themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(
            color: borderColor ?? themeColor.borderColor,
            width: onePx,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                selectedBookTitle ?? l10n.hadithBookPlaceholder,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: fourteenPx,
                  fontWeight: FontWeight.w500,
                  color: selectedBookTitle != null
                      ? themeColor.textPrimaryColor
                      : themeColor.textSecondaryColor.withValues(alpha: 0.6),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.expand_more,
              color: themeColor.textSecondaryColor,
              size: twentyFourPx,
            ),
          ],
        ),
      ),
    );
  }

  /// Show book selection dialog
  Future<void> _showBookSelectionDialog(BuildContext context) async {
    final AppThemeColor themeColor = context.colors;
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;
    final AppLocalizations l10n = context.l10n;

    final screenHeight = MediaQuery.of(context).size.height;

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: themeColor.backgroundColor,
          insetPadding: paddingH12,
          shape: RoundedRectangleBorder(borderRadius: radius16),
          child: Container(
            padding: padding20,

            constraints: BoxConstraints(maxHeight: screenHeight * 0.8),
            child: Column(
              children: [
                // Dialog title
                Padding(
                  padding: paddingH20,
                  child: Text(
                    l10n.selectHadithBook,
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: sixteenPx,
                      fontWeight: FontWeight.w700,
                      color: themeColor.titleColor,
                    ),
                  ),
                ),

                gapH16,

                // Book list
                Flexible(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: availableBooks.length,
                    itemBuilder: (context, index) {
                      final String bookName = availableBooks[index];
                      final String bookTitle = bookTitles[index];
                      final String writerName = bookWriters[index];

                      return Container(
                        margin: EdgeInsets.symmetric(vertical: fourPx),
                        decoration: BoxDecoration(
                          borderRadius: radius5,
                          color: theme.scaffoldBackgroundColor,
                        ),
                        child: ListTile(
                          visualDensity: VisualDensity.compact,
                          onTap: () {
                            onBookSelected(bookName);
                            Navigator.of(dialogContext).pop();
                          },
                          title: Text(
                            bookTitle,
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: fourteenPx,
                              fontWeight: FontWeight.w600,
                              color: themeColor.textPrimaryColor,
                            ),
                          ),
                          subtitle: Text(
                            writerName,
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: thirteenPx,
                              fontWeight: FontWeight.w400,
                              color: themeColor.textSecondaryColor,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
