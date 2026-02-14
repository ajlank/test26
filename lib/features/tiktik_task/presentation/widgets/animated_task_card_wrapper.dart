import 'package:flutter/material.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_ui_state.dart';
import 'package:one_ummah/features/tiktik_task/presentation/widgets/custom_task_card_widget.dart';

/// Wrapper that adds smooth animation to CustomTaskCard layout changes
class AnimatedTaskCardWrapper extends StatelessWidget {
  final Map<String, dynamic> task;
  final TaskViewMode viewMode;
  final VoidCallback? onToggle;

  const AnimatedTaskCardWrapper({
    super.key,
    required this.task,
    required this.viewMode,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      child: CustomTaskCard(
        headingText: task['heading'],
        bodyText: task['body'],
        isCompleted: task['isCompleted'],
        isStrikethrough: task['isStrikethrough'],
        cardColor: task['cardColor'],
        dateText: task['date'],
        timeText: task['time'],
        onToggle: onToggle,
        viewMode: viewMode,
      ),
    );
  }
}
