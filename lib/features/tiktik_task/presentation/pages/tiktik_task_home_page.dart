import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/floating_button/custom_floating_button/custom_floating_button_widget.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
import 'package:one_ummah/core/static/svg_path.dart';

import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_ui_state.dart';
import 'package:one_ummah/features/tiktik_task/presentation/widgets/animated_task_list_builder.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/features/tiktik_task/presentation/pages/create_task_page.dart';

class TiktikTaskHomePage extends StatelessWidget {
  const TiktikTaskHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TiktikTaskHomePresenter presenter = Get.put(
      TiktikTaskHomePresenter(),
    );
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.tiktikTask, centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twentyPx,
        ),
        child: Column(
          children: [
            CustomTabBar(
              tabController: presenter.tabController,
              backgroundColor: themeColor.cardBgColor,
              borderRadius: sixPx,
              indicatorBorderRadius: sixPx,
              indicatorPadding: const EdgeInsets.all(sixPx),
              tabs: [
                Tab(text: l10n.all),
                Tab(text: l10n.family),
                Tab(text: l10n.work),
                Tab(text: l10n.personal),
              ],
            ),
            gapH12,
            Padding(
              padding: const EdgeInsets.only(left: tenPx),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.yourTask,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: sixteenPx,
                      fontWeight: FontWeight.w600,
                      color: themeColor.textPrimaryColor,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        l10n.view,
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: fourteenPx,
                          color: themeColor.textSecondaryColor,
                        ),
                      ),
                      const SizedBox(width: eightPx),
                      Obx(() {
                        final TaskViewMode currentViewMode =
                            presenter.currentUiState.currentViewMode;
                        return IconButton(
                          onPressed: presenter.toggleViewMode,
                          icon: SvgImage(
                            currentViewMode == TaskViewMode.grid
                                ? SvgPath.icGridView
                                : SvgPath.icListView,
                            // color: themeColor.primaryColor,
                            width: twentyFourPx,
                            height: twentyFourPx,
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: TaskListBuilder(
                presenter: presenter,
                tabIndex:
                    0, // tabIndex no longer matters since getTasksForTab() always returns all tasks
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: twelvePx, right: tenPx),
        child: CustomFloatingButton(
          onPressed: () {
            context.navigatorPush(CreateTaskPage());
          },
          borderRadius: fiftyPx,
          // isShadow: false,
        ),
      ),
    );
  }
}

class TaskListBuilder extends StatelessWidget {
  final TiktikTaskHomePresenter presenter;
  final int tabIndex;

  const TaskListBuilder({
    super.key,
    required this.presenter,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final TaskViewMode currentViewMode =
          presenter.currentUiState.currentViewMode;
      final int animationGeneration =
          presenter.currentUiState.animationGeneration;
      final List<Map<String, dynamic>> tasks = presenter.getTasksForTab(
        tabIndex,
      );

      if (tasks.isEmpty) {
        return Center(
          child: Text(
            context.l10n.noTasksAvailable,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: fourteenPx,
              color: context.colors.textSecondaryColor,
            ),
          ),
        );
      }

      return AnimatedTaskListBuilder(
        presenter: presenter,
        tabIndex: tabIndex,
        viewMode: currentViewMode,
        animationGeneration: animationGeneration,
      );
    });
  }
}
