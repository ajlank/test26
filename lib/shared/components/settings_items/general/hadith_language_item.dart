import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

/// Reusable Hadith Language selector with accordion style - can be used anywhere
class HadithLanguageItem extends StatefulWidget {
  const HadithLanguageItem({super.key});

  @override
  State<HadithLanguageItem> createState() => _HadithLanguageItemState();
}

class _HadithLanguageItemState extends State<HadithLanguageItem>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _heightFactor;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _heightFactor = _controller.drive(CurveTween(curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  void _onLanguageSelected(String language) {
    final presenter = locate<SettingsPresenter>();
    presenter.changeHadithLanguage(language);
    setState(() {
      _isExpanded = false;
      _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final String selectedLanguage =
            presenter.currentUiState.selectedHadithLanguage;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hadith Language',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            gapH8,
            // Header - shows selected language
            GestureDetector(
              onTap: _toggleExpanded,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: twelvePx,
                  vertical: twelvePx,
                ),
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.08),
                  borderRadius: _isExpanded
                      ? const BorderRadius.vertical(top: Radius.circular(8))
                      : radius8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedLanguage,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: themeColor.textPrimaryColor,
                      ),
                    ),
                    AnimatedRotation(
                      turns: _isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: themeColor.textSecondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Dropdown content - language options
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return ClipRect(
                  child: Align(
                    alignment: Alignment.topCenter,
                    heightFactor: _heightFactor.value,
                    child: child,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.04),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(8),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: SettingsPresenter.availableLanguages.map((lang) {
                    return InkWell(
                      onTap: () => _onLanguageSelected(lang),
                      child: Container(
                        width: double.infinity,
                        padding: paddingH12V12,
                        child: Text(
                          lang,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: themeColor.textPrimaryColor,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
