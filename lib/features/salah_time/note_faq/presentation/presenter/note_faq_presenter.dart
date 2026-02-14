import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/salah_time/note_faq/presentation/presenter/note_faq_ui_state.dart';

class NoteFaqPresenter extends BasePresenter<NoteFaqUiState>
    with CommonPresenterMixin<NoteFaqUiState> {
  @override
  final Obs<NoteFaqUiState> uiState = Obs<NoteFaqUiState>(
    NoteFaqUiState.initial(),
  );

  @override
  NoteFaqUiState get currentUiState => uiState.value;

  /// Demo FAQ items for salah time notes
  List<NoteFaqItemModel> get faqItems => const [
    NoteFaqItemModel(id: 1, title: 'What is the Fajr prayer time?'),
    NoteFaqItemModel(id: 2, title: 'When does Dhuhr time begin?'),
    NoteFaqItemModel(id: 3, title: 'How is Asr time calculated?'),
    NoteFaqItemModel(id: 4, title: 'What is the Maghrib prayer time?'),
    NoteFaqItemModel(id: 5, title: 'When does Isha time start?'),
    NoteFaqItemModel(id: 6, title: 'What are prohibited prayer times?'),
    NoteFaqItemModel(id: 7, title: 'How to calculate Qibla direction?'),
    NoteFaqItemModel(id: 8, title: 'What is Tahajjud time?'),
  ];
}
