import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/presenter/daily_hadith_presenter.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/presenter/daily_hadith_ui_state.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/widgets/hadith_content_card.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/widgets/daily_hadith_action_card.dart';

class DailyHadithBody extends StatelessWidget {
  const DailyHadithBody({super.key, required this.presenter});

  final DailyHadithPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final DailyHadithUiState uiState = presenter.currentUiState;

    if (uiState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (uiState.userMessage != null && uiState.userMessage!.isNotEmpty) {
      return Center(
        child: Padding(
          padding: padding16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                uiState.userMessage!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
                textAlign: TextAlign.center,
              ),
              gapH16,
              ElevatedButton(
                onPressed: presenter.refreshHadith,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final HadithDetailEntity? hadith = uiState.currentHadith;
    if (hadith == null) {
      return Center(
        child: Padding(
          padding: padding16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'No hadith available',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              gapH16,
              ElevatedButton(
                onPressed: presenter.refreshHadith,
                child: const Text('Load Hadith'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
            child: HadithContentCard(hadith: hadith),
          ),
        ),
        SafeArea(
          top: false,
          child: DailyHadithActionCard(presenter: presenter),
        ),
      ],
    );
  }
}
