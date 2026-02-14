import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_presenter.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_ui_state.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/daily_dua_action_card.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/daily_dua_shimmer.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_content_card.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/bookmark_bottom_sheet.dart';

class DailyDuaBody extends StatelessWidget {
  const DailyDuaBody({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.arabicFontFamily,
  });

  final DailyDuaPresenter presenter;
  final DailyDuaUiState uiState;
  final String arabicFontFamily;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    if (uiState.isLoading) {
      return const DailyDuaShimmer();
    }

    if (uiState.currentDua == null) {
      return Center(
        child: Padding(
          padding: padding16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                uiState.userMessage ?? 'No dua available',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: context.colors.subTitleColor,
                ),
                textAlign: TextAlign.center,
              ),
              gapH16,
              ElevatedButton(
                onPressed: () => presenter.loadRandomDua(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final dua = uiState.currentDua!;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: sixteenPx),
            child: DuaContentCard(
              dua: dua,
              arabicFontFamily: arabicFontFamily,
              onBookmark: () async {
                await BookmarkBottomSheet.show(context: context, duaId: dua.id);
              },
              onSchedule: () {
                // TODO: Implement schedule functionality
              },
              onCopyFull: () => presenter.copyDua(context, dua),
              onCopyTranslation: () {
                // TODO: Implement copy translation functionality
              },
              onCopyArabic: () {
                // TODO: Implement copy arabic functionality
              },
              onShareScreenshot: () {
                // TODO: Implement share screenshot functionality
              },
              onShare: () {
                // TODO: Implement share functionality
              },
              onReport: () {
                // TODO: Implement report functionality
              },
            ),
          ),
        ),
        SafeArea(top: false, child: DailyDuaActionCard(presenter: presenter)),
      ],
    );
  }
}
