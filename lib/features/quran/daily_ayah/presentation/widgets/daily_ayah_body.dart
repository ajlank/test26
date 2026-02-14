import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/presenter/daily_ayah_presenter.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/presenter/daily_ayah_ui_state.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/widgets/ayah_content_card.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/widgets/daily_ayah_action_card.dart';

class DailyAyahBody extends StatelessWidget {
  const DailyAyahBody({super.key, required this.presenter});

  final DailyAyahPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final DailyAyahUiState uiState = presenter.currentUiState;

    // Loading state
    if (uiState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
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
                onPressed: presenter.refreshAyah,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // No ayah loaded
    final AyahEntity? ayah = uiState.currentAyah;
    if (ayah == null) {
      return Center(
        child: Padding(
          padding: padding16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'No ayah available',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              gapH16,
              ElevatedButton(
                onPressed: presenter.refreshAyah,
                child: const Text('Load Ayah'),
              ),
            ],
          ),
        ),
      );
    }

    // Content
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: tenPx),
            child: AyahContentCard(ayah: ayah),
          ),
        ),
        SafeArea(top: false, child: DailyAyahActionCard(presenter: presenter)),
      ],
    );
  }
}
