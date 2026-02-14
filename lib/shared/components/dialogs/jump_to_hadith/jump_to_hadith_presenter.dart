import 'package:flutter/widgets.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'jump_to_hadith_ui_state.dart';

class JumpToHadithPresenter extends BasePresenter<JumpToHadithUiState>
    with CommonPresenterMixin<JumpToHadithUiState> {
  @override
  final Obs<JumpToHadithUiState> uiState = Obs(JumpToHadithUiState.empty());

  @override
  JumpToHadithUiState get currentUiState => uiState.value;

  String _getCurrentLanguageCode() {
    try {
      final languageService = locate<LanguageService>();
      return languageService.locale.languageCode;
    } catch (_) {
      return 'en';
    }
  }

  Future<void> _fetchHadithBooks() async {
    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getCurrentLanguageCode();
      final books = await repository.getAllBooks(languageCode: languageCode);

      uiState.value = currentUiState.copyWith(hadithBooks: books);
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        userMessage: 'Failed to load books: $e',
      );
    }
  }

  String get selectedBookName => currentUiState.selectedBook?.bookName ?? '';

  Future<HadithDetailEntity?> getHadithByNumber({
    required int hadithNumber,
  }) async {
    HadithDetailEntity? foundHadith;
    final HadithBookEntity? selectedBook = currentUiState.selectedBook;

    if (selectedBook == null) {
      uiState.value = currentUiState.copyWith(
        userMessage: 'Please select a book first',
      );
      return null;
    }

    try {
      final repository = locate<HadithRepository>();
      foundHadith = await repository.getHadithByNumber(
        selectedBook.bookName,
        hadithNumber,
      );

      if (foundHadith == null) {
        uiState.value = currentUiState.copyWith(
          userMessage: 'Hadith not found',
        );
      } else {
        _clearData();
      }
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        userMessage: 'Error finding hadith: $e',
      );
    }

    return foundHadith;
  }

  Future<void> _clearData() async {
    uiState.value = currentUiState.copyWith(
      clearSelectedBook: true,
      isHadithInputEnabled: false,
    );
  }

  Future<void> selectBookByBookName(String bookName) async {
    try {
      final JumpToHadithUiState latestUiState = currentUiState;
      final List<HadithBookEntity> hadithBooks = latestUiState.hadithBooks;

      if (hadithBooks.isEmpty) {
        return;
      }

      final List<HadithBookEntity> matchedBooks = hadithBooks
          .where((b) => b.bookName == bookName)
          .toList();

      if (matchedBooks.isEmpty) {
        return;
      }

      final HadithBookEntity book = matchedBooks.first;
      uiState.value = latestUiState.copyWith(
        selectedBook: book,
        isHadithInputEnabled: true,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        userMessage: 'Error selecting book: $e',
      );
    }
  }

  bool _isHadithNumberValidated = false;
  bool get isHadithNumberValidated => _isHadithNumberValidated;

  String? validateHadithNumber(BuildContext context, String? hadithNumber) {
    if (hadithNumber == null || hadithNumber.isEmpty) {
      _isHadithNumberValidated = false;
      return 'Please enter hadith number';
    }

    final int? number = int.tryParse(hadithNumber);
    if (number == null || number < 1) {
      _isHadithNumberValidated = false;
      return 'Invalid hadith number';
    }

    final HadithBookEntity? selectedBook = currentUiState.selectedBook;

    if (selectedBook != null) {
      final languageCode = _getCurrentLanguageCode();
      final maxHadithCount = selectedBook.getNumberOfHadis(languageCode);

      if (number > maxHadithCount) {
        _isHadithNumberValidated = false;
        return 'Hadith number exceeds max count ($maxHadithCount)';
      }
    }

    _isHadithNumberValidated = true;
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    _fetchHadithBooks();
  }

  @override
  Future<void> addUserMessage(String message) async {
    uiState.value = currentUiState.copyWith(
      userMessage: message,
      isLoading: false,
    );
    await Future<void>.delayed(const Duration(milliseconds: 112));
    uiState.value = currentUiState.copyWith(userMessage: '', isLoading: false);
  }
}
