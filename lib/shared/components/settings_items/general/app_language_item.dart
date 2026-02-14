import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart'
    show FontSizeExtension;
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Reusable App Language selector with accordion style - can be used anywhere
class AppLanguageItem extends StatelessWidget {
  const AppLanguageItem({super.key});

  void _onLanguageSelected(String language) {
    // Update SettingsPresenter (also collapses dropdown)
    final presenter = locate<SettingsPresenter>();
    presenter.changeLanguage(language);

    // Update LanguageService to change app locale
    final languageService = locate<LanguageService>();
    final languageCode = language == 'Bengali' ? 'bn' : 'en';
    languageService.changeLanguage(languageCode);
  }

  /// Get localized display name for language
  String _getLocalizedLanguageName(String language, AppLocalizations l10n) {
    return language == 'Bengali' ? l10n.bengali : l10n.english;
  }

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final String selectedLanguage =
            presenter.currentUiState.selectedLanguage;
        final bool isExpanded = presenter.currentUiState.isAppLanguageExpanded;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.appLanguage,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: context.bodyMediumFontSize,
              ),
            ),
            gapH20,
            // Header - shows selected language
            GestureDetector(
              onTap: presenter.toggleAppLanguageExpansion,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: twelvePx,
                  vertical: twelvePx,
                ),
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.08),
                  borderRadius: isExpanded
                      ? const BorderRadius.vertical(top: Radius.circular(8))
                      : radius8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getLocalizedLanguageName(selectedLanguage, l10n),
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: context.bodyMediumFontSize,
                      ),
                    ),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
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
            ClipRect(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: isExpanded
                    ? Container(
                        decoration: BoxDecoration(
                          color: themeColor.primaryColor.withValues(
                            alpha: 0.04,
                          ),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(8),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: SettingsPresenter.availableLanguages.map((
                            lang,
                          ) {
                            return InkWell(
                              onTap: () => _onLanguageSelected(lang),
                              child: Container(
                                width: double.infinity,
                                padding: paddingH12V12,
                                child: Text(
                                  _getLocalizedLanguageName(lang, l10n),
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: themeColor.textPrimaryColor,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ),
          ],
        );
      },
    );
  }
}
