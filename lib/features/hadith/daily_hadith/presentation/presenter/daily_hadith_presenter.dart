import 'package:flutter/services.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'daily_hadith_ui_state.dart';

class DailyHadithPresenter extends BasePresenter<DailyHadithUiState>
    with CommonPresenterMixin<DailyHadithUiState> {
  final DailyHadithRepository _repository;

  DailyHadithPresenter({DailyHadithRepository? repository})
    : _repository = repository ?? locate<DailyHadithRepository>();

  @override
  final Obs<DailyHadithUiState> uiState = Obs(DailyHadithUiState.initial());

  @override
  DailyHadithUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    fetchDailyHadith();
  }

  Future<void> fetchDailyHadith() async {
    await toggleLoading(loading: true);

    final HadithDetailEntity? hadith = await _repository.getRandomHadith();

    if (hadith != null) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        currentHadith: hadith,
      );
    } else {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load daily hadith. Please try again.',
      );
    }
  }

  Future<void> refreshHadith() async {
    await fetchDailyHadith();
  }

  Future<String> copyHadithToClipboard() async {
    final HadithDetailEntity? hadith = currentUiState.currentHadith;
    if (hadith == null) return '';

    final StringBuffer buffer = StringBuffer();

    if (hadith.hasArabicText) {
      buffer.writeln(hadith.arabicText);
      buffer.writeln();
    }

    if (hadith.hasContent) {
      buffer.writeln(hadith.content);
      buffer.writeln();
    }

    buffer.writeln('- ${hadith.reference}');

    final String shareText = buffer.toString();
    await Clipboard.setData(ClipboardData(text: shareText));

    return shareText;
  }

  Future<DailyHadithNavigationData?> getNavigationData() async {
    final HadithDetailEntity? hadith = currentUiState.currentHadith;
    if (hadith == null) return null;

    return _repository.getNavigationData(
      categoryId: hadith.chapterId,
      subcategoryId: hadith.sectionId,
      hadithId: hadith.hadithId,
    );
  }
}
