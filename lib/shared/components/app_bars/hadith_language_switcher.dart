import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HadithLanguageSwitcher extends StatelessWidget {
  const HadithLanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final String selectedLanguage =
            presenter.currentUiState.selectedHadithLanguage;

        return IconButton(
          icon: SvgImage(
            SvgPath.icLanguage,
            color: themeColor.textPrimaryColor,
          ),
          tooltip: 'Hadith Language: $selectedLanguage',
          onPressed: () {
            _showLanguageDialog(context, presenter, selectedLanguage);
          },
        );
      },
    );
  }

  void _showLanguageDialog(
    BuildContext context,
    SettingsPresenter presenter,
    String currentLanguage,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Hadith Language'),
          content: RadioGroup<String>(
            groupValue: currentLanguage,
            onChanged: (value) {
              if (value != null) {
                presenter.changeHadithLanguage(value);
                Navigator.pop(context);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: SettingsPresenter.availableLanguages.map((lang) {
                return RadioListTile<String>(
                  title: Text(lang),
                  value: lang,
                  activeColor: context.colors.primaryColor,
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
