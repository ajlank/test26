import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_details_ui_state.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_ui_state.dart';

class NoteFaqDetailsPresenter extends BasePresenter<NoteFaqDetailsUiState>
    with CommonPresenterMixin<NoteFaqDetailsUiState> {
  NoteFaqDetailsPresenter({required this.faqItem});

  final NoteFaqItemModel faqItem;

  final ScrollController scrollController = ScrollController();

  @override
  final Obs<NoteFaqDetailsUiState> uiState = Obs<NoteFaqDetailsUiState>(
    NoteFaqDetailsUiState.initial(),
  );

  @override
  NoteFaqDetailsUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    _loadDemoContent();
  }

  void _loadDemoContent() {
    uiState.value = uiState.value.copyWith(
      questionHtml: _demoQuestionHtml,
      answerHtml: _demoAnswerHtml,
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  static const String _demoQuestionHtml = '''
<h3>What is the ruling on delaying Salah?</h3>
<p>A question regarding the permissibility and rulings related to delaying the obligatory prayers beyond their prescribed times, and whether there are any valid excuses for doing so in Islamic jurisprudence.</p>
''';

  static const String _demoAnswerHtml = '''
<h3>Answer</h3>
<p>Delaying Salah beyond its prescribed time without a valid excuse is considered a major sin in Islam. Allah says in the Quran:</p>

<p><strong>"Indeed, prayer has been decreed upon the believers a decree of specified times."</strong> (Surah An-Nisa 4:103)</p>

<h4>Valid Excuses for Delay</h4>
<ul>
<li>Sleeping or forgetfulness (unintentional)</li>
<li>Traveling (can combine prayers)</li>
<li>Severe illness that prevents prayer</li>
<li>Emergency situations threatening life</li>
</ul>

<h4>Making Up Missed Prayers</h4>
<p>If one misses a prayer, they must make it up as soon as they remember. The Prophet (peace be upon him) said:</p>

<p><em>"Whoever forgets a prayer or sleeps through it, the expiation for it is to pray it when he remembers it."</em> (Sahih Muslim)</p>

<p>It is essential for every Muslim to strive to pray on time and not delay prayers without a legitimate reason.</p>
''';
}
