import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/static/ui_const.dart'
    hide
        tenPx,
        eighteenPx,
        fourteenPx,
        sixteenPx,
        twelvePx,
        eightyPx,
        fourPx,
        twoPx,
        sixPx,
        eightPx;
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class SurahHeaderCard extends StatelessWidget {
  final String suraNumber;
  final String suraName;
  final String nameTranslation;
  final int noOfAyah;
  final String location;
  final String ayahsLabel;

  const SurahHeaderCard({
    super.key,
    required this.suraNumber,
    required this.suraName,
    required this.nameTranslation,
    required this.noOfAyah,
    required this.location,
    this.ayahsLabel = 'Ayahs',
  });

  bool get _isMeccan =>
      location.toLowerCase().contains('mecc') ||
      location.toLowerCase().contains('makk');

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: radius10,
        child: SizedBox(
          width: double.infinity,
          height: 110,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            alignment: Alignment.bottomCenter,
            children: [
              Positioned.fill(child: ColoredBox(color: themeColor.cardBgColor)),
              Positioned(
                bottom: -1,
                left: 0,
                right: 0,
                child: _CachedBackgroundImage(),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: 110,
                child: _CachedLandmarkImage(isMeccan: _isMeccan),
              ),
              Positioned(
                left: sixteenPx,
                top: tenPx,
                bottom: tenPx,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      suraName,
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: headlineMediumFontSize,
                        fontWeight: FontWeight.w700,
                        color: themeColor.textPrimaryColor,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: eightPx),
                    Text(
                      nameTranslation,
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: context.labelALittleSmallFontSize,
                        fontWeight: FontWeight.w500,
                        color: themeColor.textPrimaryColor.withValues(
                          alpha: 0.9,
                        ),
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: sixPx),
                    Text(
                      '$noOfAyah $ayahsLabel  |  $location',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: context.labelALittleSmallFontSize,
                        fontWeight: FontWeight.w500,
                        color: themeColor.textSecondaryColor.withValues(
                          alpha: 0.85,
                        ),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CachedBackgroundImage extends StatelessWidget {
  const _CachedBackgroundImage();

  static const _imageWidget = Image(
    image: AssetImage(ImagePath.lastReadBgImg),
    fit: BoxFit.cover,
    filterQuality: FilterQuality.low,
    isAntiAlias: false,
  );

  @override
  Widget build(BuildContext context) => _imageWidget;
}

class _CachedLandmarkImage extends StatelessWidget {
  final bool isMeccan;

  const _CachedLandmarkImage({required this.isMeccan});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      isMeccan ? SvgPath.icMakkaGreen : SvgPath.icMadinaGreen,
      height: 20.percentWidth,
      fit: BoxFit.contain,
      alignment: Alignment.bottomRight,
    );
  }
}
