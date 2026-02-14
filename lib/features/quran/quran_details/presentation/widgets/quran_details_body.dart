import 'package:flutter/material.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_swipeable_body.dart';

class QuranDetailsBody extends StatelessWidget {
  final QuranDetailsPresenter presenter;
  final QuranDetailsUiState uiState;

  const QuranDetailsBody({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  @override
  Widget build(BuildContext context) {
    return QuranSwipeableBody(presenter: presenter, uiState: uiState);
  }
}
