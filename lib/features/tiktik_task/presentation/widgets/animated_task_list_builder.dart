import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_presenter.dart';

import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_ui_state.dart';

import 'package:one_ummah/shared/external_libs/animate_do/animated_list_item.dart';
import 'animated_task_card_wrapper.dart';

/// Animated wrapper for task list that smoothly transitions between grid and list view
class AnimatedTaskListBuilder extends StatelessWidget {
  final TiktikTaskHomePresenter presenter;
  final int tabIndex;
  final TaskViewMode viewMode;
  final int animationGeneration;

  const AnimatedTaskListBuilder({
    super.key,
    required this.presenter,
    required this.tabIndex,
    required this.viewMode,
    required this.animationGeneration,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tasks = presenter.getTasksForTab(tabIndex);

    return AnimatedSwitcher(
      duration: TiktikTaskHomePresenter.viewTransitionDuration,
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: (Widget child, Animation<double> animation) {
        /// Crossfade with subtle scale for depth
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOut),
            ),
            child: child,
          ),
        );
      },
      layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
        /// Stack allows smooth crossfade
        return Stack(
          alignment: Alignment.topCenter,
          children: <Widget>[
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      child: viewMode == TaskViewMode.list
          ? BuildListView(
              key: ValueKey<String>('list_$animationGeneration'),
              tasks: tasks,
              presenter: presenter,
              animationGeneration: animationGeneration,
            )
          : BuildGridView(
              key: ValueKey<String>('grid_$animationGeneration'),
              tasks: tasks,
              presenter: presenter,
              animationGeneration: animationGeneration,
            ),
    );
  }
}

/// List view builder with staggered animation
class BuildListView extends StatelessWidget {
  final List<Map<String, dynamic>> tasks;
  final TiktikTaskHomePresenter presenter;
  final int animationGeneration;

  const BuildListView({
    super.key,
    required this.tasks,
    required this.presenter,
    required this.animationGeneration,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: eightPx),
      itemCount: tasks.length,
      itemBuilder: (BuildContext context, int index) {
        return AnimatedListItem(
          index: index,
          duration: TiktikTaskHomePresenter.viewTransitionDuration,
          delayMultiplier: TiktikTaskHomePresenter.staggerDelayMs,
          verticalOffset: twentyPx,
          child: AnimatedTaskCardWrapper(
            task: tasks[index],
            viewMode: TaskViewMode.list,
            onToggle: () {
              final int actualIndex = presenter.taskData.indexOf(tasks[index]);
              presenter.toggleTaskCompletion(actualIndex);
            },
          ),
        );
      },
    );
  }
}

/// Grid view builder with staggered animation
class BuildGridView extends StatelessWidget {
  final List<Map<String, dynamic>> tasks;
  final TiktikTaskHomePresenter presenter;
  final int animationGeneration;

  const BuildGridView({
    super.key,
    required this.tasks,
    required this.presenter,
    required this.animationGeneration,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: eightPx),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.88,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
      ),
      itemCount: tasks.length,
      itemBuilder: (BuildContext context, int index) {
        return AnimatedListItem(
          index: index,
          duration: TiktikTaskHomePresenter.viewTransitionDuration,
          delayMultiplier: TiktikTaskHomePresenter.staggerDelayMs,
          verticalOffset: twentyPx,
          child: AnimatedTaskCardWrapper(
            task: tasks[index],
            viewMode: TaskViewMode.grid,
            onToggle: () {
              final int actualIndex = presenter.taskData.indexOf(tasks[index]);
              presenter.toggleTaskCompletion(actualIndex);
            },
          ),
        );
      },
    );
  }
}
