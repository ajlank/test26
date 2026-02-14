import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/juz_surah_list.dart';

class ExpandableJuzCard extends StatefulWidget {
  const ExpandableJuzCard({
    super.key,
    required this.juz,
    required this.isExpanded,
    required this.onTap,
    this.onReturnFromDetails,
  });

  final JuzEntity juz;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback? onReturnFromDetails;

  @override
  State<ExpandableJuzCard> createState() => _ExpandableJuzCardState();
}

class _ExpandableJuzCardState extends State<ExpandableJuzCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  /// Animation duration matching dua subcategory and settings page
  static const Duration _animationDuration = Duration(milliseconds: 400);
  static const Curve _animationCurve = Curves.fastOutSlowIn;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded;
    _controller = AnimationController(
      duration: _animationDuration,
      vsync: this,
    );

    // If initially expanded, set controller to end state
    if (_isExpanded) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(ExpandableJuzCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isExpanded != _isExpanded) {
      _isExpanded = widget.isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getLocalizedSubtitle(BuildContext context) {
    if (widget.juz.surahs.isEmpty) return '';
    final firstSurah = QuranUtils.getTranslatedSurahName(
      surahNumber: widget.juz.surahs.first.serial,
      context: context,
    );
    if (widget.juz.surahs.length == 1) return firstSurah;
    final lastSurah = QuranUtils.getTranslatedSurahName(
      surahNumber: widget.juz.surahs.last.serial,
      context: context,
    );
    return '$firstSurah - $lastSurah';
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: widget.onTap,
              borderRadius: radius12,
              child: Padding(
                padding: padding16,
                child: Row(
                  children: [
                    _JuzNumberIcon(juzNumber: widget.juz.juzNumber),
                    gapW10,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.l10n.juz} ${widget.juz.juzNumber.toLocalizedString(context)}',
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: context.bodyMediumFontSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          gapH8,
                          Text(
                            _getLocalizedSubtitle(context),
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: context.bodySmallFontSize,
                              fontWeight: FontWeight.w400,
                              color: themeColor.textSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: AnimatedRotation(
                        turns: widget.isExpanded ? 0.5 : 0,
                        duration: _animationDuration,
                        curve: _animationCurve,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: themeColor.textSecondaryColor,
                          size: twentyFourPx,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Content section with smooth SizeTransition (matching dua subcategory and settings)
            ClipRect(
              child: SizeTransition(
                sizeFactor: CurvedAnimation(
                  parent: _controller,
                  curve: _animationCurve,
                ),
                axisAlignment: -1.0,
                child: JuzSurahList(
                  surahs: widget.juz.surahs,
                  juz: widget.juz,
                  onReturnFromDetails: widget.onReturnFromDetails,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JuzNumberIcon extends StatelessWidget {
  const _JuzNumberIcon({required this.juzNumber});

  final int juzNumber;

  double _getFontSizeRatio() {
    if (juzNumber < 10) return 0.29; // 1 digit
    return 0.26; // 2 digits (max 30 juz)
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: fiftyTwoPx,
      height: fiftyTwoPx,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ColorFiltered(
            colorFilter: const ColorFilter.mode(
              AppColor.quranPrimaryColor,
              BlendMode.srcATop,
            ),
            child: Image.asset(
              ImagePath.icHex,
              width: fortyFivePx,
              height: fortyFivePx,
            ),
          ),
          Text(
            juzNumber.toLocalizedString(context),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontSize: fiftyTwoPx * _getFontSizeRatio(),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
