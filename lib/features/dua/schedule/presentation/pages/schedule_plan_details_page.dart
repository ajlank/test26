import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/theme/content_card_theme_provider.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/pages/dua_details_page.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_plan_details_presenter.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_plan_details_ui_state.dart';
import 'package:one_ummah/features/dua/schedule/presentation/widgets/schedule_dua_options_bottom_sheet.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Page to display all duas scheduled in a specific plan
class SchedulePlanDetailsPage extends StatefulWidget {
  final SchedulePlanEntity plan;

  const SchedulePlanDetailsPage({super.key, required this.plan});

  @override
  State<SchedulePlanDetailsPage> createState() =>
      _SchedulePlanDetailsPageState();
}

class _SchedulePlanDetailsPageState extends State<SchedulePlanDetailsPage> {
  late final SchedulePlanDetailsPresenter presenter;
  late final SettingsPresenter _settingsPresenter;
  late final DuaRepository _duaRepository;

  @override
  void initState() {
    super.initState();
    presenter = locate<SchedulePlanDetailsPresenter>();
    _settingsPresenter = locate<SettingsPresenter>();
    _duaRepository = locate<DuaRepository>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      presenter.loadScheduledDuas(
        plan: widget.plan,
        languageCode: context.languageCode,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<SchedulePlanDetailsPresenter>(
      presenter: presenter,
      builder: () {
        final SchedulePlanDetailsUiState state = presenter.currentUiState;

        return PresentableWidgetBuilder<SettingsPresenter>(
          presenter: _settingsPresenter,
          builder: () {
            final selectedFont =
                _settingsPresenter.currentUiState.selectedArabicFont;
            final arabicFontFamily = selectedFont.fontFamily;
            final arabicFontSize = context.arabicAyahFontSize;

            final cardTheme = ContentCardThemeProvider.getContentCardDetailsTheme(
              context,
              arabicFontSize: arabicFontSize,
              arabicFontFamily: arabicFontFamily,
            );

            return Scaffold(
              appBar: CustomAppBar(title: widget.plan.planName),
              body: SafeArea(
                child: _buildBody(context, state, themeColor, cardTheme),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    SchedulePlanDetailsUiState state,
    AppThemeColor themeColor,
    ContentCardTheme cardTheme,
  ) {
    // Loading state
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
    if (state.hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: themeColor.primaryColor.withValues(alpha: 0.3),
            ),
            gapH16,
            Text(
              context.l10n.errorLoadingData,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: themeColor.subTitleColor,
              ),
              textAlign: TextAlign.center,
            ),
            gapH16,
            ElevatedButton(
              onPressed: () => presenter.loadScheduledDuas(
                plan: widget.plan,
                languageCode: context.languageCode,
              ),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      );
    }

    // Empty state
    if (state.scheduledDuas.isEmpty) {
      return Center(
        child: Padding(
          padding: padding20,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 64,
                color: themeColor.primaryColor.withValues(alpha: 0.5),
              ),
              gapH16,
              Text(
                context.l10n.noDuasFound,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: themeColor.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              gapH8,
              Text(
                context.l10n.addDuasFromDuaDetailsPage,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: themeColor.subTitleColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // Dua list
    return ListView.builder(
      padding: EdgeInsets.only(
        left: tenPx,
        right: tenPx,
        top: tenPx,
        bottom: sixtyPx,
      ),
      itemCount: state.scheduledDuas.length,
      itemBuilder: (context, index) {
        final dua = state.scheduledDuas[index];
        return Padding(
          padding: EdgeInsets.only(bottom: sixteenPx),
          child: ContentCard.dua(
            headerTitle: dua.name,
            avatarData: (index + 1).toString(),
            topNote: dua.topNote,
            content: dua.content,
            arabicText: dua.arabicText,
            transliterationText: dua.transliteration,
            translationText: dua.translation,
            referenceText: dua.reference,
            note: dua.note,
            showHeader: true,
            showHeaderTrailing: true,
            showArabicText: true,
            showTransliteration: true,
            showTranslation: true,
            showReference: true,
            showNote: true,
            showActions: false,
            onHeaderTrailingPressed: () => _showOptionsBottomSheet(dua),
            backgroundColor: themeColor.cardBgColor,
            theme: cardTheme,
          ),
        );
      },
    );
  }

  void _showOptionsBottomSheet(DuaEntity dua) {
    ScheduleDuaOptionsBottomSheet.show(
      context: context,
      title: dua.name,
      onGoToDuaTap: () => _navigateToDua(dua),
      onRemoveTap: () => _confirmRemove(dua),
      onCopyTap: () => _copyDua(dua),
      onShareTap: () => _shareDua(dua),
    );
  }

  Future<void> _navigateToDua(DuaEntity dua) async {
    final languageCode = context.l10n.localeName;

    final category = await _duaRepository.getCategoryById(
      dua.categoryId,
      languageCode: languageCode,
    );
    final subcategory = await _duaRepository.getSubcategoryById(
      dua.subcategoryId,
      languageCode: languageCode,
    );

    if (!mounted) return;

    if (category != null && subcategory != null) {
      context.navigatorPush(
        DuaDetailsPage(
          category: category,
          subCategory: subcategory,
          initialDuaId: dua.id,
        ),
      );
    } else {
      showMessage(message: context.l10n.errorLoadingData);
    }
  }

  Future<void> _confirmRemove(DuaEntity dua) async {
    await RemoveDialog.show(
      context: context,
      title: context.l10n.removeFromSchedule,
      description: context.l10n.removeFromScheduleConfirmation,
      onRemove: () async {
        await presenter.removeDuaFromPlan(
          context: context,
          duaId: dua.id,
          plan: widget.plan,
        );
      },
    );
  }

  Future<void> _copyDua(DuaEntity dua) async {
    await DuaSharingService.copyDua(
      duas: [dua],
      scope: FormattedDuaContentScope.fullCopy,
    );
    if (mounted) {
      showMessage(message: context.l10n.duaCopiedToClipboard);
    }
  }

  Future<void> _shareDua(DuaEntity dua) async {
    await DuaSharingService.shareDua(duas: [dua]);
  }
}
