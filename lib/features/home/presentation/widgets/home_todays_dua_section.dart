import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeTodaysDuaSection extends StatefulWidget {
  final List<DailyContentEntity> content;
  final bool isLoading;

  const HomeTodaysDuaSection({
    super.key,
    required this.content,
    this.isLoading = false,
  });

  @override
  State<HomeTodaysDuaSection> createState() => _HomeTodaysDuaSectionState();
}

class _HomeTodaysDuaSectionState extends State<HomeTodaysDuaSection> {
  int _currentIndex = 0;
  double _dragX = 0;
  bool _isSwiping = false;

  static const double _cardHeight = 280.0;
  static const double _verticalOffset = 16.0;
  static const double _scaleReduction = 0.035;

  void _onPanUpdate(DragUpdateDetails details) {
    if (_isSwiping || widget.content.isEmpty) return;
    setState(() => _dragX += details.delta.dx);
  }

  void _onPanEnd(DragEndDetails details) {
    if (_isSwiping || widget.content.isEmpty) return;

    final velocity = details.velocity.pixelsPerSecond.dx;
    final shouldSwipe = _dragX.abs() > 60 || velocity.abs() > 800;

    if (shouldSwipe) {
      _performSwipe(_dragX < 0 ? -1 : 1);
    } else {
      setState(() => _dragX = 0);
    }
  }

  void _performSwipe(int direction) {
    setState(() => _isSwiping = true);

    // Animate the card off screen
    final targetX = MediaQuery.of(context).size.width * 1.5 * direction;

    Future.delayed(const Duration(milliseconds: 20), () {
      if (!mounted) return;
      setState(() => _dragX = targetX);
    });

    // After animation, update index
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % widget.content.length;
        _dragX = 0;
        _isSwiping = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return _buildLoadingState();
    }

    if (widget.content.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: paddingH12,
          child: Row(
            children: [
              SvgImage(
                SvgPath.icFeaturesGrid,
                width: twentyPx,
                height: twentyPx,
              ),
              gapW8,
              Text(
                context.l10n.todaysInspiration,
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textPrimaryColorLight,
                ),
              ),
            ],
          ),
        ),
        gapH16,
        Padding(
          padding: paddingH12,
          child: SizedBox(
            height: _cardHeight + (_verticalOffset * 2) + 20,
            child: _buildCardStack(),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: paddingH12,
          child: Row(
            children: [
              SvgImage(
                SvgPath.icFeaturesGrid,
                width: twentyPx,
                height: twentyPx,
              ),
              gapW8,
              Text(
                context.l10n.todaysInspiration,
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textPrimaryColorLight,
                ),
              ),
            ],
          ),
        ),
        gapH16,
        Padding(
          padding: paddingH12,
          child: Container(
            height: _cardHeight,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(sixteenPx),
            ),
            child: const Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }

  Widget _buildCardStack() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Back card (depth 2)
        if (widget.content.length > 2) _buildBackCard(),
        // Middle card (depth 1)
        if (widget.content.length > 1) _buildMiddleCard(),
        // Front card (depth 0) - with gesture
        _buildFrontCard(),
      ],
    );
  }

  Widget _buildBackCard() {
    final cardIndex = (_currentIndex + 2) % widget.content.length;
    final cardData = widget.content[cardIndex];

    // Calculate progress based on front card drag (0 to 1)
    final dragProgress =
        (_dragX.abs() / (MediaQuery.of(context).size.width * 0.5)).clamp(
          0.0,
          1.0,
        );

    // Back card moves from depth 2 -> depth 1 as front card is dragged
    final scale =
        (1.0 - _scaleReduction * 2) + (_scaleReduction * dragProgress);
    final translateY = (_verticalOffset * 2) - (_verticalOffset * dragProgress);
    final opacity = 0.8 + (0.1 * dragProgress);

    return Positioned(
      left: 0,
      right: 0,
      top: translateY,
      child: Transform.scale(
        scale: scale,
        alignment: Alignment.topCenter,
        child: Opacity(
          opacity: opacity,
          child: IgnorePointer(
            child: _ContentCardContent(
              key: ValueKey('back_${cardData.id}'),
              data: cardData,
              height: _cardHeight,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMiddleCard() {
    final cardIndex = (_currentIndex + 1) % widget.content.length;
    final cardData = widget.content[cardIndex];

    // Calculate progress based on front card drag
    final dragProgress =
        (_dragX.abs() / (MediaQuery.of(context).size.width * 0.5)).clamp(
          0.0,
          1.0,
        );

    // Middle card moves from depth 1 -> depth 0 as front card is dragged
    final scale = (1.0 - _scaleReduction) + (_scaleReduction * dragProgress);
    final translateY = _verticalOffset - (_verticalOffset * dragProgress);
    final opacity = 0.9 + (0.1 * dragProgress);

    return Positioned(
      left: 0,
      right: 0,
      top: translateY,
      child: Transform.scale(
        scale: scale,
        alignment: Alignment.topCenter,
        child: Opacity(
          opacity: opacity,
          child: IgnorePointer(
            child: _ContentCardContent(
              key: ValueKey('middle_${cardData.id}'),
              data: cardData,
              height: _cardHeight,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFrontCard() {
    final cardData = widget.content[_currentIndex];
    final screenWidth = MediaQuery.of(context).size.width;

    // Rotation based on drag
    final rotation = (_dragX / screenWidth) * 0.15;

    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: GestureDetector(
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: AnimatedContainer(
          duration: _isSwiping
              ? const Duration(milliseconds: 280)
              : Duration.zero,
          curve: Curves.easeOut,
          transform: Matrix4.identity()
            ..translateByDouble(_dragX, 0.0, 0.0, 1.0)
            ..rotateZ(rotation),
          transformAlignment: Alignment.center,
          child: _ContentCardContent(
            key: ValueKey('front_${cardData.id}'),
            data: cardData,
            height: _cardHeight,
          ),
        ),
      ),
    );
  }
}

class _ContentCardContent extends StatelessWidget {
  const _ContentCardContent({
    super.key,
    required this.data,
    required this.height,
  });

  final DailyContentEntity data;
  final double height;

  String _getTypeIcon() {
    switch (data.type) {
      case DailyContentType.dua:
        return SvgPath.icDua;
      case DailyContentType.hadith:
        return SvgPath.icHadith;
      case DailyContentType.ayah:
        return SvgPath.icQuran;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(sixteenPx),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(sixteenPx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgImage(
                _getTypeIcon(),
                width: twentyPx,
                height: twentyPx,
                color: AppColor.primaryColorLight100,
              ),
              gapW8,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textPrimaryColorLight,
                      ),
                    ),
                    gapH4,
                    Text(
                      data.reference,
                      style: TextStyle(
                        fontSize: context.labelSmallFontSize,
                        fontWeight: FontWeight.w400,
                        color: AppColor.textSecondaryColorLight,
                      ),
                    ),
                  ],
                ),
              ),
              gapW10,
              GestureDetector(
                onTap: () {},
                child: SvgImage(
                  SvgPath.icCopyDocument,
                  width: twentyTwoPx,
                  height: twentyTwoPx,
                ),
              ),
              gapW16,
              GestureDetector(
                onTap: () {},
                child: SvgImage(
                  SvgPath.icShareArrow,
                  width: twentyTwoPx,
                  height: twentyTwoPx,
                ),
              ),
            ],
          ),
          gapH16,
          Expanded(
            child: Container(
              padding: EdgeInsets.all(sixteenPx),
              decoration: BoxDecoration(
                color: AppColor.primaryColorLight10,
                borderRadius: BorderRadius.circular(twelvePx),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Text(
                      data.arabicText,
                      style: TextStyle(
                        fontSize: context.bodyLargeFontSize + 3,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primaryColorLight100,
                        height: 1.8,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    data.translationText,
                    style: TextStyle(
                      fontSize: context.bodySmallFontSize,
                      fontWeight: FontWeight.w400,
                      color: AppColor.textSecondaryColorLight,
                      height: 1.5,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
