import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/widgets/arabic_font_selection_bottom_sheet.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Reusable Arabic Font selector - can be used anywhere
class ArabicFontItem extends StatelessWidget {
  const ArabicFontItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final ArabicFonts selectedFont =
            presenter.currentUiState.selectedArabicFont;

        return SelectionBox(
          title: l10n.arabicFont,
          value: selectedFont.displayName,
          onTap: () =>
              _showFontSelectionBottomSheet(context, presenter, selectedFont),
        );
      },
    );
  }

  /// Show font selection bottom sheet
  void _showFontSelectionBottomSheet(
    BuildContext context,
    SettingsPresenter presenter,
    ArabicFonts currentFont,
  ) {
    ArabicFontSelectionBottomSheet.show(
      context: context,
      selectedFont: currentFont,
    ).then((ArabicFonts? selectedValue) {
      if (selectedValue != null && selectedValue != currentFont) {
        presenter.changeArabicFont(selectedValue);
      }
    });
  }
}
