import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Book selection page for hadith search.
///
/// Displays a list of available hadith books with checkboxes for multi-select.
/// Returns selected book IDs when navigating back.
class HadithBookSelectionPage extends StatefulWidget {
  const HadithBookSelectionPage({
    super.key,
    required this.books,
    this.selectedBookIds = const {},
    this.languageCode = 'bn',
  });

  /// List of available hadith books
  final List<HadithBookEntity> books;

  /// Initially selected book IDs
  final Set<int> selectedBookIds;

  /// Language code for displaying book titles
  final String languageCode;

  @override
  State<HadithBookSelectionPage> createState() =>
      _HadithBookSelectionPageState();
}

class _HadithBookSelectionPageState extends State<HadithBookSelectionPage> {
  /// Currently selected book IDs (local state)
  late Set<int> _selectedBookIds;

  @override
  void initState() {
    super.initState();
    _selectedBookIds = Set<int>.from(widget.selectedBookIds);
  }

  void _toggleBook(int bookId) {
    setState(() {
      if (_selectedBookIds.contains(bookId)) {
        _selectedBookIds.remove(bookId);
      } else {
        _selectedBookIds.add(bookId);
      }
    });
  }

  void _selectAll() {
    setState(() {
      _selectedBookIds = widget.books.map((b) => b.id).toSet();
    });
  }

  void _deselectAll() {
    setState(() {
      _selectedBookIds = {};
    });
  }

  bool get _allSelected =>
      widget.books.isNotEmpty && _selectedBookIds.length == widget.books.length;

  void _onDone() {
    Navigator.pop(context, _selectedBookIds);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: context.l10n.selectBooks,
        centerTitle: false,
        isRoot: false,
        actions: [
          // Select All toggle button
          IconButton(
            onPressed: _allSelected ? _deselectAll : _selectAll,
            icon: Icon(
              _allSelected ? Icons.deselect : Icons.select_all,
              color: themeColor.primaryColor,
            ),
            tooltip: _allSelected ? 'Clear Selection' : context.l10n.selectAll,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: paddingH12,
              itemCount: widget.books.length,
              separatorBuilder: (context, index) => gapH12,
              itemBuilder: (context, index) {
                final HadithBookEntity book = widget.books[index];
                final bool isSelected = _selectedBookIds.contains(book.id);

                return _BookCard(
                  book: book,
                  isSelected: isSelected,
                  languageCode: widget.languageCode,
                  onTap: () => _toggleBook(book.id),
                );
              },
            ),
          ),
          // Done button at bottom
          SafeArea(
            top: false,
            child: Padding(
              padding: padding16,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onDone,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor.primaryColor,
                    foregroundColor: themeColor.buttonTextColor,
                    padding: const EdgeInsets.symmetric(vertical: twelvePx),
                    shape: RoundedRectangleBorder(borderRadius: radius8),
                  ),
                  child: Text(
                    context.l10n.done,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: context.titleMediumFontSize,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Individual book card widget with checkbox.
class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.book,
    required this.isSelected,
    required this.languageCode,
    required this.onTap,
  });

  final HadithBookEntity book;
  final bool isSelected;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twelvePx,
        ),
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(
            color: isSelected
                ? themeColor.primaryColor
                : themeColor.borderColor.withValues(alpha: 0.1),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // Checkbox
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected
                    ? themeColor.primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(sixPx),
                border: Border.all(
                  color: isSelected
                      ? themeColor.primaryColor
                      : themeColor.borderColor,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: sixteenPx,
                      color: themeColor.buttonTextColor,
                    )
                  : null,
            ),
            gapW12,
            // Book info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.getTitle(languageCode),
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapH4,
                  Text(
                    context.l10n.totalHadithCount(
                      book.getNumberOfHadis(languageCode).toLocalizedString(context),
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
