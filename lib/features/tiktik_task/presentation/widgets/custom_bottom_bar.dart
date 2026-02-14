import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_presenter.dart';

class CustomBottomBar extends StatelessWidget {
  final TiktikTaskHomePresenter presenter;

  const CustomBottomBar({super.key, required this.presenter});

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: twelvePx,
      ),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(sixteenPx),
          topRight: Radius.circular(sixteenPx),
        ),
        boxShadow: [
          BoxShadow(
            color: themeColor.cardShadowColor.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            _buildIcon(context, Icons.text_fields_outlined),
            gapW16,
            _buildIcon(context, Icons.format_list_bulleted),
            gapW16,
            // Color selection circle - reactive to selected color
            Obx(() {
              return Container(
                width: twentyFourPx,
                height: twentyFourPx,
                decoration: BoxDecoration(
                  color: presenter.currentUiState.selectedColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: themeColor.borderColor, width: 1),
                ),
              );
            }),
            gapW16,
            _buildIcon(context, Icons.settings_outlined),
            const Spacer(),
            ElevatedButton(
              onPressed: presenter.createTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor.primaryColor,
                foregroundColor: themeColor.buttonTextColor,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: twentyFourPx,
                  vertical: twelvePx,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(eightPx),
                ),
              ),
              child: Text(
                'Create Task',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context, IconData icon) {
    final AppThemeColor themeColor = context.colors;
    return Icon(icon, color: themeColor.textSecondaryColor, size: twentyFourPx);
  }
}
