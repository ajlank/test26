import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/demo/demo_home/presentation/presenter/demo_home_ui_state.dart';

class DemoHomePresenter extends BasePresenter<DemoHomeUiState>
    with CommonPresenterMixin<DemoHomeUiState> {
  @override
  final Obs<DemoHomeUiState> uiState = Obs<DemoHomeUiState>(
    const DemoHomeUiState(),
  );

  @override
  DemoHomeUiState get currentUiState => uiState.value;
}
