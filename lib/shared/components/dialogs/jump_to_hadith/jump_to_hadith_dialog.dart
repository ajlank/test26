import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/book_writer_map.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/jump_to_hadith_presenter.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/jump_to_hadith_ui_state.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/src/hadith_book_dropdown.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/src/hadith_number_input_field.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Main dialog for Jump to Hadith feature
/// Allows users to select a hadith book and enter hadith number to navigate directly
class JumpToHadithDialog extends StatefulWidget {
  const JumpToHadithDialog({super.key});

  /// Show dialog with animation
  static Future<void> show(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const JumpToHadithDialog(),
    );
  }

  @override
  State<JumpToHadithDialog> createState() => _JumpToHadithDialogState();
}

class _JumpToHadithDialogState extends State<JumpToHadithDialog> {
  late final JumpToHadithPresenter _presenter = locate<JumpToHadithPresenter>();
  late TextEditingController _hadithNumberController;
  StreamSubscription<JumpToHadithUiState>? _subscription;
  Timer? _throttleTimer;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _hadithNumberController = TextEditingController();
    _subscription = _presenter.uiState.listen((state) {
      if (state.userMessage != null && state.userMessage!.isNotEmpty) {
        _showErrorSnackbar(state.userMessage!);
      }
    });
  }

  @override
  void dispose() {
    _hadithNumberController.dispose();
    _throttleTimer?.cancel();
    _subscription?.cancel();
    super.dispose();
  }

  /// Handle book selection
  Future<void> _onBookSelected(String bookName) async {
    await _presenter.selectBookByBookName(bookName);
  }

  /// Validate hadith number input
  String? _validateHadithNumber(String? value) {
    return _presenter.validateHadithNumber(context, value);
  }

  /// Handle Done button press
  Future<void> _onDonePressed() async {
    final String hadithNumberText = _hadithNumberController.text.trim();

    if (hadithNumberText.isEmpty) {
      _showErrorSnackbar(context.l10n.pleaseEnterHadithNumber);
      return;
    }

    if (!_presenter.isHadithNumberValidated) {
      return;
    }

    if (_throttleTimer?.isActive ?? false) {
      return;
    }
    _throttleTimer = Timer(const Duration(seconds: 1), () {});

    // Save the selected book BEFORE calling getHadithByNumber()
    // because that method clears the selected book on success
    final HadithBookEntity? selectedBook =
        _presenter.currentUiState.selectedBook;

    if (selectedBook == null) {
      _showErrorSnackbar(context.l10n.pleaseSelectBookFirst);
      return;
    }

    final int hadithNumber = int.parse(hadithNumberText);

    final HadithDetailEntity? hadith = await _presenter.getHadithByNumber(
      hadithNumber: hadithNumber,
    );

    if (!mounted) {
      return;
    }

    Navigator.of(context).pop();

    if (hadith == null) {
      return;
    }

    await _navigateToHadith(hadith, selectedBook);
  }

  /// Navigate to hadith list page
  Future<void> _navigateToHadith(
    HadithDetailEntity hadith,
    HadithBookEntity book,
  ) async {
    try {
      final repository = locate<HadithRepository>();

      final HadithChapterEntity? chapter = await repository.getChapterById(
        book.bookName,
        hadith.chapterId,
      );

      if (chapter == null || !mounted) {
        _showErrorSnackbar('Chapter not found');
        return;
      }

      await context.navigatorPush(
        HadithListPage(
          book: book,
          chapter: chapter,
          scrollToHadithId: hadith.hadithId,
        ),
      );
    } catch (e) {
      if (mounted) {
        _showErrorSnackbar('Error navigating to hadith: $e');
      }
    }
  }

  /// Handle Cancel button press
  void _onCancelPressed() {
    Navigator.of(context).pop();
  }

  /// Handle input field tap when disabled
  void _onInputTapWhenDisabled(JumpToHadithUiState uiState) {
    if (!uiState.isHadithInputEnabled) {
      _showErrorSnackbar(context.l10n.pleaseSelectBookFirst);
    }
  }

  /// Show error toast
  void _showErrorSnackbar(String message) {
    if (!mounted) return;
    showMessage(message: message);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = Theme.of(context);

    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    final double dialogHeight = screenHeight * 0.5;

    return PresentableWidgetBuilder<JumpToHadithPresenter>(
      presenter: _presenter,
      builder: () {
        final JumpToHadithUiState uiState = _presenter.currentUiState;

        final String languageCode = context.languageCode;

        final List<String> bookNames = uiState.hadithBooks
            .map((book) => book.bookName)
            .toList();

        final List<String> bookTitles = uiState.hadithBooks
            .map((book) => book.getTitle(languageCode))
            .toList();

        final List<String> bookWriters = uiState.hadithBooks
            .map((book) => getWriterNameByBookId(book.id, languageCode))
            .toList();

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(twentyPx),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: twentyPx),
          backgroundColor: Colors.transparent,
          child: Container(
            height: dialogHeight,
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(twentyPx),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(twentyPx),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SvgPicture.asset(
                      SvgPath.dialogBg,
                      fit: BoxFit.cover,
                      height: screenWidth * 0.8,
                      colorFilter: buildColorFilter(
                        color: context.colors.primaryColor10,
                      ),
                      // colorFilter: ColorFilter.mode(
                      //   AppColor.hardBlue.withValues(alpha: 0.08),
                      //   BlendMode.srcIn,
                      // ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(top: twentyPx),
                      child: SizedBox(
                        width: screenWidth * 0.4,
                        height: screenWidth * 0.25,
                        child: SvgPicture.asset(
                          SvgPath.dialogPlane,
                          fit: BoxFit.cover,
                          // colorFilter: buildColorFilter(
                          //   color: themeColor.primaryColor,
                          // ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: screenHeight * 0.16),
                    padding: EdgeInsets.symmetric(horizontal: fifteenPx),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Center(
                            child: Text(
                              l10n.jumpToHadith,
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                fontSize: screenWidth * 0.05,
                                fontWeight: FontWeight.w600,
                                color: themeColor.titleColor,
                              ),
                            ),
                          ),
                          HadithBookDropdown(
                            selectedBook: uiState.selectedBook?.bookName,
                            selectedBookTitle: uiState.selectedBook?.getTitle(
                              languageCode,
                            ),
                            availableBooks: bookNames,
                            bookTitles: bookTitles,
                            bookWriters: bookWriters,
                            onBookSelected: _onBookSelected,
                            fillColor: themeColor.cardBgColor,
                            borderColor: themeColor.grey300,
                          ),
                          HadithNumberInputField(
                            controller: _hadithNumberController,
                            isEnabled: uiState.isHadithInputEnabled,
                            validator: _validateHadithNumber,
                            onTap: () => _onInputTapWhenDisabled(uiState),
                            fillColor: themeColor.cardBgColor,
                            borderColor: themeColor.grey300,
                          ),
                          TwoWayActionButton(
                            theme: theme,
                            cancelButtonTitle: l10n.cancel,
                            submitButtonTitle: l10n.ok,
                            onCancelButtonTap: _onCancelPressed,
                            onSubmitButtonTap: _onDonePressed,
                            buttonRadius: fivePx,
                            buttonHeight: fortyFourPx,
                            cancelButtonBgColor: Colors.transparent,
                            // cancelButtonTextColor: themeColor.textPrimaryColor,
                            submitButtonBgColor: Colors.transparent,
                            submitButtonTextColor: themeColor.primaryColor,
                            commonFontSize: sixteenPx,
                            commonFontWeight: FontWeight.w600,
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
      },
    );
  }
}
