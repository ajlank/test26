import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_ui_state.dart';
import 'package:one_ummah/shared/components/expandable/expandable_widget/expandable_widget_export.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Font Settings card with font size sliders and font selector
class FontSettingsCard extends StatelessWidget {
  const FontSettingsCard({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  final SettingsPresenter presenter;
  final SettingsUiState uiState;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return ExpandableWidget.list(
      title: l10n.fontSettings,
      headerLeading: SvgImage(
        SvgPath.icFont,
        width: twentyPx,
        height: twentyPx,
        color: themeColor.primaryColor,
      ),
      isExpanded: uiState.isFontExpanded,
      onHeaderTap: presenter.toggleFontExpansion,
      items: const [
        FontPreviewItem(),
        gapH12,
        ArabicFontSizeItem(),
        TranslationFontSizeItem(),
        TafsirFontSizeItem(),
        gapH8,
        ArabicFontItem(),
        gapH16,
      ],
      theme: ExpandableTheme(
        headerPadding: padding16,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twoPx,
        ),
        borderRadius: radius12,
        enableRipple: false,
        trailingIconColor: themeColor.primaryColor,
        collapsedBackgroundColor: themeColor.cardBgColor,
        expandedBackgroundColor: themeColor.cardBgColor,
      ),
    );
  }
}
