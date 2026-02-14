import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/widgets/view_mode_selector.dart';

/// Reusable View Mode selector (Vertical/Horizontal) - can be used anywhere
class ViewModeItem extends StatelessWidget {
  const ViewModeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'View Mode',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            gapH12,
            ViewModeSelector(
              isVerticalMode: presenter.currentUiState.isVerticalViewMode,
              onModeChanged: presenter.toggleViewMode,
            ),
          ],
        );
      },
    );
  }
}
