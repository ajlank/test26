import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';
import 'masayel_details_ui_state.dart';

/// Presenter for Masayel Details screen
/// Manages state and business logic for the Masayel detail page
class MasayelDetailsPresenter extends BasePresenter<MasayelDetailsUiState>
    with CommonPresenterMixin<MasayelDetailsUiState> {
  // 1. Controllers/Dependencies
  final ScrollController scrollController = ScrollController();
  final MasayelEntity masayel;

  MasayelDetailsPresenter({required this.masayel});

  // Demo data for question and answer HTML
  static const String _demoQuestionHtml = '''
<div style="padding: 12px;">
  <h3 style="color: #1a237e; margin-bottom: 8px;">প্রশ্ন: ২৮৭৩০</h3>
  <p style="line-height: 1.6; color: #212121;">
    আসসালামুআলাইকুম।ওয়া রহ মাতুল্লাহি ওয়া বারাকাতুহু, নামাজের সময়ে কোন আসবাব এমন আছে কি যে এসব অতলাত পাবয়া দায় কল মানুষ আসবাব এমন আছে কি যে এমব আসবাব থেকে আমরা অমন করতে পারি।
  </p>
</div>
''';

  static const String _demoAnswerHtml = '''
<div style="padding: 12px;">
  <h4 style="color: #2e7d32; margin-bottom: 12px; font-weight: 600;">উত্তরঃ</h4>

  <p style="line-height: 1.7; color: #212121; margin-bottom: 12px;">
    নামাজের মোখলিমুল কল আমলে বিশেষ করে বারা বনলে নামাজের শেষ তে থেকে দিন কাল হয়।
  </p>

  <p style="line-height: 1.7; color: #212121; margin-bottom: 12px;">
    যেমন বলা ভুলে নামে না পল্লে আমে যে এ অপরাদের জন্য নিয়মই জন্য নেবার জল কাল সাহিন উক্ত করা।
  </p>

  <p style="line-height: 1.7; color: #212121; margin-bottom: 12px;">
    এছাড়া বেশকড় ত্রি বিমানেই কমা এত কমলা হযে কে পা বৃষে সংবৃদ্ধি করে বংকামলে প্রধত্র হ্রাসের পূরণ কামকামীতের যে হারভীমুক্তি করে অশক্কে সঙ্গীতি করমেন অমক অক্কে পৈ দিয়ে দিদে কন্তু বিশেষী পশ্বের দেবে বিশী, কন রতার নিবেশ মারলের আত্মামের ভালন একে ভঙ্গত ক্ত করে বৃষ হবে এক প্রোবর এতেক অন কবলমে।
  </p>

  <p style="line-height: 1.7; color: #1565c0; margin-bottom: 16px; font-style: italic;">
    শোমিই দিনিময়াতঃ অট্টি ইয়ানাত, মোমিনি মামিলিয়ামা জাওয়াবিয়ায়া, মোরিমি ও রেলিমিয়া, জামিয়া মাওয়ালামিয়া আরাকবীয়া মোরাইলসদিতিয়ায়ে
  </p>

  <div style="padding: 12px 0; margin-top: 16px;">
    <p style="margin: 0; color: #1565c0; font-weight: 500; font-size: 13px;">
      <strong>উভব নিয়েবচলিন:</strong> পত্রিকায় ইসলামিকা ম্যাগাজিন ১/০১৫, وَاللَّهُ تَعَالَىٰ أَعْلَمُ بِالصَّوَابِ
    </p>
  </div>
</div>
''';

  // 2. UI State (Obs wrapper)
  @override
  final Obs<MasayelDetailsUiState> uiState = Obs<MasayelDetailsUiState>(
    MasayelDetailsUiState.initial(),
  );

  // 3. Current State Getter
  @override
  MasayelDetailsUiState get currentUiState => uiState.value;

  // 4. Lifecycle - onInit
  @override
  void onInit() {
    super.onInit();
    _loadMasayelData();
  }

  // 5. Private Methods
  /// Load masayel data with demo HTML content
  void _loadMasayelData() {
    if (isClosed) return;

    uiState.value = currentUiState.copyWith(
      currentMasayel: masayel,
      isBookmarked: masayel.isBookmarked,
      questionHtml: _demoQuestionHtml,
      answerHtml: _demoAnswerHtml,
      fontSize: 16.0,
    );
  }

  // 6. Public Methods

  /// Toggle bookmark status
  /// TODO: Enable this functionality when bookmark feature is implemented
  void toggleBookmark() {
    if (isClosed) return;

    final bool newBookmarkState = !currentUiState.isBookmarked;
    uiState.value = currentUiState.copyWith(isBookmarked: newBookmarkState);

    // Show feedback to user
    final String message = newBookmarkState
        ? 'Masayel bookmarked'
        : 'Bookmark removed';
    addUserMessage(message);
  }

  /// Adjust font size
  void adjustFontSize(double delta) {
    if (isClosed) return;

    final double currentSize = currentUiState.fontSize;
    final double newSize = (currentSize + delta).clamp(12.0, 24.0);

    if (newSize != currentSize) {
      uiState.value = currentUiState.copyWith(fontSize: newSize);
    }
  }

  /// Increase font size
  void increaseFontSize() {
    adjustFontSize(2.0);
  }

  /// Decrease font size
  void decreaseFontSize() {
    adjustFontSize(-2.0);
  }

  /// Copy answer content to clipboard
  Future<void> copyAnswerToClipboard() async {
    if (isClosed) return;

    final String answerText = _stripHtmlTags(currentUiState.answerHtml);
    await Clipboard.setData(ClipboardData(text: answerText));
    await addUserMessage('Answer copied to clipboard');
  }

  /// Copy question content to clipboard
  Future<void> copyQuestionToClipboard() async {
    if (isClosed) return;

    final String questionText = _stripHtmlTags(currentUiState.questionHtml);
    await Clipboard.setData(ClipboardData(text: questionText));
    await addUserMessage('Question copied to clipboard');
  }

  /// Share masayel content
  void shareContent() {
    if (isClosed) return;

    // TODO: Implement share functionality
    addUserMessage('Share functionality coming soon');
  }

  /// Strip HTML tags from content
  String _stripHtmlTags(String htmlText) {
    return htmlText.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }

  // 7. Lifecycle - onClose
  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
