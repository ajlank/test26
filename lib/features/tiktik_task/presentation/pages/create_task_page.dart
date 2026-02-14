import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_presenter.dart';

import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/features/tiktik_task/presentation/widgets/custom_bottom_bar.dart';

class CreateTaskPage extends StatelessWidget {
  const CreateTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    /// Get existing presenter from parent (TiktikTaskHomePage)
    final TiktikTaskHomePresenter presenter =
        Get.find<TiktikTaskHomePresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    /// Reset form when page opens
    presenter.resetCreateTaskForm();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Create Task', centerTitle: true),
      body: Padding(
        padding: padding16,
        child: Container(
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: radius16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: sixteenPx,
                  right: sixteenPx,
                  top: sixteenPx,
                ),
                child: TextField(
                  controller: presenter.titleController,
                  decoration: InputDecoration(
                    hintText: 'Title is here',
                    hintStyle: textTheme.bodyLarge?.copyWith(
                      fontSize: eighteenPx,
                      fontWeight: FontWeight.w500,
                      color: themeColor.textSecondaryColor,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: textTheme.headlineSmall?.copyWith(
                    fontSize: twentyFourPx,
                    fontWeight: FontWeight.w700,
                    color: themeColor.titleColor,
                  ),
                ),
              ),
              gapH8,
              Divider(
                color: themeColor.textSecondaryColor.withValues(alpha: 0.2),
                thickness: onePx,
              ),
              gapH8,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: sixteenPx,
                    bottom: sixteenPx,
                    right: sixteenPx,
                  ),
                  child: TextField(
                    controller: presenter.detailsController,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText: 'Task Details',
                      hintStyle: textTheme.bodyMedium?.copyWith(
                        fontSize: fourteenPx,
                        color: themeColor.textSecondaryColor,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: sixteenPx,
                      color: themeColor.textPrimaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(presenter: presenter),
    );
  }
}
