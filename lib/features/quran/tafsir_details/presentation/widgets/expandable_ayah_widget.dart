import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Expandable widget displaying Ayah details (Surah:Ayah number and Arabic text)
class ExpandableAyahWidget extends StatefulWidget {
  const ExpandableAyahWidget({
    super.key,
    required this.ayah,
    required this.isExpanded,
    required this.onToggle,
  });

  final AyahEntity ayah;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  State<ExpandableAyahWidget> createState() => _ExpandableAyahWidgetState();
}

class _ExpandableAyahWidgetState extends State<ExpandableAyahWidget> {
  late final SettingsPresenter _settingsPresenter;

  @override
  void initState() {
    super.initState();
    _settingsPresenter = locate<SettingsPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: _settingsPresenter,
      builder: () {
        final double arabicFontSize =
            _settingsPresenter.currentUiState.arabicFontSize;
        final String arabicFontFamily =
            _settingsPresenter.currentUiState.selectedArabicFont.fontFamily;
        final double translationFontSize =
            _settingsPresenter.currentUiState.translationFontSize;

        return Padding(
          padding: const EdgeInsets.only(
            left: fourteenPx,
            right: fourteenPx,
            top: sixteenPx,
            // bottom: sixteenPx,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: themeColor.cardBgColor,
              borderRadius: radius12,
            ),
            child: Column(
              children: [
                // Custom header
                InkWell(
                  onTap: widget.onToggle,
                  borderRadius: radius12,
                  child: _buildCustomHeader(context, themeColor, textTheme),
                ),

                // Content (animated expansion)
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.fastOutSlowIn,
                  child: widget.isExpanded
                      ? Column(
                          children: [
                            gapH12,
                            Padding(
                              padding: paddingH12,
                              child: _buildAyahContent(
                                context,
                                themeColor,
                                textTheme,
                                arabicFontSize: arabicFontSize,
                                arabicFontFamily: arabicFontFamily,
                                translationFontSize: translationFontSize,
                              ),
                            ),
                            gapH12,
                          ],
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build custom header with Surah icon, Surah:Ayah text, and arrow
  Widget _buildCustomHeader(
    BuildContext context,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: padding16,
      child: Row(
        children: [
          // Surah icon
          SvgImage(
            SvgPath.icSurahIcon,
            width: twentyEightPx,
            height: twentyEightPx,
          ),
          gapW12,

          // Surah:Ayah text and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  QuranUtils.formatSurahAyahLocalized(
                    surahNumber: widget.ayah.surahNumber,
                    ayahNumber: widget.ayah.ayahNumber,
                    context: context,
                  ),
                  style: textTheme.headlineMedium?.copyWith(
                    fontSize: context.titleMediumFontSize,
                    fontWeight: FontWeight.w600,
                    color: themeColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          gapW12,

          // Animated arrow icon
          AnimatedRotation(
            turns: widget.isExpanded ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: Icon(
              Icons.keyboard_arrow_down,
              color: themeColor.textSecondaryColor,
              size: twentyFourPx,
            ),
          ),
        ],
      ),
    );
  }

  /// Build Arabic text content and translation
  Widget _buildAyahContent(
    BuildContext context,
    AppThemeColor themeColor,
    TextTheme textTheme, {
    required double arabicFontSize,
    required String arabicFontFamily,
    required double translationFontSize,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Arabic text
        Text(
          widget.ayah.arabicText,
          textAlign: TextAlign.right,
          style: textTheme.headlineSmall?.copyWith(
            fontFamily: arabicFontFamily,
            fontSize: arabicFontSize,
            height: 2.0,
            color: themeColor.textPrimaryColor,
          ),
        ),
        gapH16,

        // Translation content - use additionalTranslations if available
        if (widget.ayah.additionalTranslations.isNotEmpty)
          ...widget.ayah.additionalTranslations.map(
            (translation) => Padding(
              padding: const EdgeInsets.only(bottom: eightPx),
              child: SelectableText(
                translation.text,
                style: textTheme.bodyMedium?.copyWith(
                  color: themeColor.textPrimaryColor,
                  fontSize: translationFontSize,
                  height: 1.6,
                ),
              ),
            ),
          )
        else if (widget.ayah.translation.isNotEmpty)
          SelectableText(
            widget.ayah.translation,
            style: textTheme.bodyMedium?.copyWith(
              color: themeColor.textPrimaryColor,
              fontSize: translationFontSize,
              height: 1.6,
            ),
          ),
      ],
    );
  }
}
