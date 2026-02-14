import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'tiktik_task_home_ui_state.dart';

/// Unified Presenter for Tiktik Task feature
/// Handles both Home and Create Task screens
/// UI-only implementation with demo task data
class TiktikTaskHomePresenter extends BasePresenter<TiktikTaskHomeUiState>
    with
        CommonPresenterMixin<TiktikTaskHomeUiState>,
        GetTickerProviderStateMixin {
  /// Home screen controllers
  late TabController tabController;

  /// Create task controllers
  late TextEditingController titleController;
  late TextEditingController detailsController;

  /// Animation timing constants
  static const Duration viewTransitionDuration = Duration(milliseconds: 600);
  static const int staggerDelayMs = 80;

  /// Available task card colors for Create Task
  static const List<Color> availableColors = [
    AppColor.taskCardOrange,
    AppColor.taskCardGreen,
    AppColor.taskCardPurple,
    AppColor.taskCardYellow,
    AppColor.taskCardRed,
    AppColor.taskCardBlue,
  ];

  /// Demo task data for UI demonstration
  final List<Map<String, dynamic>> taskData = [
    {
      'heading': 'This is Heading 1',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before. Jrfwenof ef oefaov awevdncvadj fawej ejfnawef awecf vawej fnawe fawenfwefnawe f wfanwfk awef awenfajwerfera gj jawerv zf g zsdfn sdf sd cqwrdpqwo wdvqeiw rfqw.',
      'isCompleted': true,
      'isStrikethrough': true,
      'cardColor': AppColor.taskCardOrange,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
    {
      'heading': 'This is Heading 2',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before',
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': AppColor.taskCardGreen,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
    {
      'heading': 'This is Heading 3',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before',
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': AppColor.taskCardPurple,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
    {
      'heading': 'This is Heading 4',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before',
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': AppColor.taskCardYellow,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
    {
      'heading': 'This is Heading 5',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before',
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': AppColor.taskCardRed,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
    {
      'heading': 'This is Heading 6',
      'body':
          'Typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before',
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': AppColor.taskCardBlue,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    },
  ];

  @override
  final Obs<TiktikTaskHomeUiState> uiState = Obs<TiktikTaskHomeUiState>(
    TiktikTaskHomeUiState.initial(),
  );

  @override
  TiktikTaskHomeUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();

    /// Home screen initialization
    tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: 0,
      animationDuration: const Duration(milliseconds: 300),
    );

    /// Create task initialization
    titleController = TextEditingController();
    detailsController = TextEditingController();
    titleController.addListener(_onTitleChanged);
    detailsController.addListener(_onDetailsChanged);
  }

  // ════════════════════════════════════════════════════════════════════════════
  // HOME SCREEN METHODS
  // ════════════════════════════════════════════════════════════════════════════

  /// Toggle view mode between grid and list with smooth animation
  void toggleViewMode() {
    if (isClosed) return;

    /// Prevent toggling during animation (debouncing)
    if (currentUiState.isAnimating) return;

    final TaskViewMode newViewMode =
        currentUiState.currentViewMode == TaskViewMode.grid
        ? TaskViewMode.list
        : TaskViewMode.grid;

    /// Phase 1: Mark animation start, increment generation to trigger new cycle
    uiState.value = currentUiState.copyWith(
      isAnimating: true,
      animationGeneration: currentUiState.animationGeneration + 1,
    );

    /// Phase 2: Brief delay, then switch view mode
    Future.delayed(const Duration(milliseconds: 50), () {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(currentViewMode: newViewMode);
    });

    /// Phase 3: After full animation, mark complete
    final int totalAnimationTime =
        viewTransitionDuration.inMilliseconds +
        (taskData.length * staggerDelayMs);

    Future.delayed(Duration(milliseconds: totalAnimationTime), () {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(isAnimating: false);
    });
  }

  /// Toggle task completion status
  void toggleTaskCompletion(int taskIndex) {
    if (isClosed) return;
    if (taskIndex < 0 || taskIndex >= taskData.length) return;

    taskData[taskIndex]['isCompleted'] = !taskData[taskIndex]['isCompleted'];
    taskData[taskIndex]['isStrikethrough'] = taskData[taskIndex]['isCompleted'];

    uiState.refresh();
  }

  /// Get all tasks (not filtered by tab - always returns all 6 tasks)
  List<Map<String, dynamic>> getTasksForTab(int tabIndex) {
    return taskData;
  }

  // ════════════════════════════════════════════════════════════════════════════
  // CREATE TASK METHODS
  // ════════════════════════════════════════════════════════════════════════════

  /// Update task title in state when TextField changes
  void _onTitleChanged() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(taskTitle: titleController.text);
  }

  /// Update task details in state when TextField changes
  void _onDetailsChanged() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      taskDetails: detailsController.text,
    );
  }

  /// Select a task card color
  void selectColor(Color color) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedColor: color);
  }

  /// Create task and add to task list
  void createTask() {
    if (isClosed) return;

    final String title = titleController.text.trim();

    if (title.isEmpty) {
      addUserMessage('Please enter a task title');
      return;
    }

    /// Add new task to taskData list
    taskData.add({
      'heading': title,
      'body': detailsController.text.trim(),
      'isCompleted': false,
      'isStrikethrough': false,
      'cardColor': currentUiState.selectedColor,
      'date': '27 Rajab 1444 AH',
      'time': 'Open 24 Hours',
    });

    addUserMessage('Task created successfully!');

    /// Clear form and navigate back
    _clearCreateTaskForm();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (isClosed) return;
      Get.back();
    });
  }

  /// Clear create task form fields
  void _clearCreateTaskForm() {
    titleController.clear();
    detailsController.clear();
    uiState.value = currentUiState.copyWith(
      taskTitle: '',
      taskDetails: '',
      selectedColor: AppColor.taskCardYellow,
    );
  }

  /// Reset create task form when navigating to create page
  void resetCreateTaskForm() {
    _clearCreateTaskForm();
  }

  @override
  void onClose() {
    tabController.dispose();
    titleController.dispose();
    detailsController.dispose();
    super.onClose();
  }
}
