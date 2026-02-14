import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/settings/tajweed_rules/data/tajweed_data.dart';
import 'package:one_ummah/features/settings/tajweed_rules/presentation/widgets/tajweed_markup_helper.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

String _addExtraSpacing(String text) {
  return text.replaceAll('] ', ']  ').replaceAll(') ', ')  ');
}

/// Card widget displaying a single Tajweed color rule
class TajweedRuleCard extends StatefulWidget {
  const TajweedRuleCard({super.key, required this.rule});

  final TajweedRule rule;

  @override
  State<TajweedRuleCard> createState() => _TajweedRuleCardState();
}

class _TajweedRuleCardState extends State<TajweedRuleCard> {
  late final AudioPresenter _audioPresenter;
  bool _isLocalLoading = false;
  bool _isPlayAction = true;

  @override
  void initState() {
    super.initState();
    _audioPresenter = locate<AudioPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final Color ruleColor = widget.rule.colorValue;
    final l10n = context.l10n;

    return PresentableWidgetBuilder<AudioPresenter>(
      presenter: _audioPresenter,
      builder: () {
        final bool isPlaying = _audioPresenter.currentUiState.isPlaying &&
            _audioPresenter.currentUiState.currentSurahId ==
                widget.rule.surahNumber &&
            _audioPresenter.currentUiState.currentAyahIndex ==
                widget.rule.ayahNumber;

        // Clear loading state when appropriate
        if (_isLocalLoading) {
          if (_isPlayAction && isPlaying) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _isLocalLoading = false;
                });
              }
            });
          } else if (!_isPlayAction &&
              !_audioPresenter.currentUiState.isPlaying &&
              !_audioPresenter.currentUiState.isLoading) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _isLocalLoading = false;
                });
              }
            });
          }
        }

        return Container(
          margin: const EdgeInsets.only(bottom: fifteenPx),
          padding: padding15,
          decoration: BoxDecoration(
            color: ruleColor.withValues(alpha: 0.05),
            borderRadius: radius12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Color indicator + Rule name + Play button
              Row(
                children: [
                  Container(
                    width: twentyPx,
                    height: twentyPx,
                    decoration: BoxDecoration(
                      color: ruleColor,
                      borderRadius: radius6,
                    ),
                  ),
                  gapW10,
                  Expanded(
                    child: Text(
                      widget.rule.key.name(l10n),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  OnTapWidget(
                    onTap: () async {
                      setState(() {
                        _isLocalLoading = true;
                        _isPlayAction = !isPlaying;
                      });

                      if (isPlaying) {
                        await _audioPresenter.pauseAudio();
                      } else {
                        await _audioPresenter.playSurahAudio(
                          widget.rule.surahNumber,
                        );
                      }
                    },
                    borderRadius: twentyPx,
                    child: _isLocalLoading
                        ? SizedBox(
                            width: twentyTwoPx,
                            height: twentyTwoPx,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: theme.primaryColor,
                            ),
                          )
                        : SvgImage(
                            isPlaying ? SvgPath.icPause : SvgPath.icPlay,
                            width: twentyTwoPx,
                            height: twentyTwoPx,
                            color: theme.primaryColor,
                          ),
                  ),
                ],
              ),

              gapH12,

              // Description
              Text(
                widget.rule.key.description(l10n),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: themeColor.textSecondaryColor,
                  height: 1.5,
                ),
              ),

              gapH12,

              // Example container
              Container(
                padding: padding10,
                width: double.infinity,
                alignment: Alignment.centerRight,
                decoration: BoxDecoration(
                  color: ruleColor.withValues(alpha: 0.1),
                  borderRadius: radius12,
                ),
                child: RichText(
                  textDirection: TextDirection.rtl,
                  text: TextSpan(
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: twentyTwoPx,
                      fontFamily: 'AmiriQuran',
                      height: 2,
                      letterSpacing: 0,
                      color: themeColor.textPrimaryColor,
                    ),
                    children: [
                      TajweedMarkupHelper.processMarkup(
                        text: _addExtraSpacing(widget.rule.examples),
                        colorMap: TajweedData.colors,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
