import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/pages/dua_details_page.dart';
import 'package:one_ummah/shared/widgets/dua/circle_number_widget.dart';

/// Expandable subcategory item widget
/// Shows subcategory header and expands to show duas or topics
/// Uses AnimationController with SizeTransition for smooth animations
/// (matching the Settings page expandable behavior)
class ExpandableSubCategoryItem extends StatefulWidget {
  const ExpandableSubCategoryItem({
    super.key,
    required this.subCategory,
    required this.isExpanded,
    required this.isLoading,
    required this.duas,
    required this.category,
    required this.onTap,
    this.isTopicMode = false,
    this.contentType = DuaDetailsContentType.dua,
    this.onChildTap,
  });

  final SubcategoryEntity subCategory;
  final bool isExpanded;
  final bool isLoading;
  final List<DuaEntity>? duas;
  final CategoryEntity category;
  final VoidCallback onTap;

  /// When true, shows "Topics" instead of "Duas" (for Ruqyah subcategories)
  final bool isTopicMode;

  /// Content type for navigation (dua or ruqyah)
  final DuaDetailsContentType contentType;

  /// Optional callback when a child item is tapped (overrides default navigation)
  final ValueChanged<DuaEntity>? onChildTap;

  @override
  State<ExpandableSubCategoryItem> createState() =>
      _ExpandableSubCategoryItemState();
}

class _ExpandableSubCategoryItemState extends State<ExpandableSubCategoryItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  /// Animation duration matching Settings page (400ms with fastOutSlowIn curve)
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
  void didUpdateWidget(ExpandableSubCategoryItem oldWidget) {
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

  /// Calculates the exact height needed for the vertical connector line
  /// to reach from the top position (-18) to the center of the last item
  static double _calculateConnectorHeight(int itemCount) {
    if (itemCount == 0) return 0;

    const double topOffset =
        28.0; // Line starts 18px above content padding (closer to the header circle)
    const double contentPaddingTop = 0.0; // Padding at top of content
    const double itemHeight = _DuaTreeItem.rowHeight; // 55px
    const double itemGap = 0.0; // Gap between items

    // First item center: contentPaddingTop + itemHeight/2
    // Last item center: contentPaddingTop + (itemCount-1) * (itemHeight + itemGap) + itemHeight/2
    final double lastItemCenterFromContentTop =
        contentPaddingTop +
        ((itemCount - 1) * (itemHeight + itemGap)) +
        (itemHeight / 2);

    return topOffset + lastItemCenterFromContentTop;
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final theme = Theme.of(context);
    final locale = AppLocalizations.of(context)!;
    final hasDuas =
        !widget.isLoading && widget.duas != null && widget.duas!.isNotEmpty;
    final dashColor = themeColor.primaryColor.withValues(alpha: 0.2);

    return Container(
      margin: paddingBottom16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        children: [
          // Header section
          InkWell(
            onTap: widget.onTap,
            borderRadius: radius12,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: eighteenPx),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: paddingTop2,
                    child: CircleNumberWidget(
                      number: widget.subCategory.id,
                      isExpanded: widget.isExpanded,
                    ),
                  ),

                  gapW12,

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.subCategory.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: context.titleMediumFontSize,
                            fontWeight: FontWeight.w600,
                            color: themeColor.titleColor,
                          ),
                        ),
                        gapH4,
                        Text(
                          widget.isTopicMode
                              ? '${locale.total} ${widget.subCategory.duaCount} ${locale.topicsCount}'
                              : '${locale.total} ${locale.duasCount(widget.subCategory.duaCount.toString())}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: themeColor.subTitleColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Animated arrow icon (matching Settings page timing)
                  Padding(
                    padding: paddingTop2,
                    child: AnimatedRotation(
                      turns: widget.isExpanded ? 0.5 : 0,
                      duration: _animationDuration,
                      curve: _animationCurve,
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: themeColor.titleColor,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content section with smooth SizeTransition (matching Settings page)
          ClipRect(
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: _controller,
                curve: _animationCurve,
              ),
              axisAlignment: -1.0,
              child: _buildExpandedContent(
                context,
                hasDuas: hasDuas,
                dashColor: dashColor,
                theme: theme,
                themeColor: themeColor,
                locale: locale,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the expanded content with staggered animations for list items
  Widget _buildExpandedContent(
    BuildContext context, {
    required bool hasDuas,
    required Color dashColor,
    required ThemeData theme,
    required dynamic themeColor,
    required AppLocalizations locale,
  }) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            if (hasDuas)
              Positioned(
                left: 25,
                top: -28,
                child: _VerticalDashedConnector(
                  color: dashColor,
                  height: _calculateConnectorHeight(widget.duas!.length),
                  thickness: 1.5,
                  dash: 6,
                  gap: 6,
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hasDuas)
                    _AnimatedDuaTreeList(
                      duas: widget.duas!,
                      dashColor: dashColor,
                      category: widget.category,
                      subCategory: widget.subCategory,
                      controller: _controller,
                      onTap: (dua) {
                        if (widget.onChildTap != null) {
                          widget.onChildTap!(dua);
                          return;
                        }
                        FocusManager.instance.primaryFocus?.unfocus();
                        final int detailsSubCategoryId = widget.subCategory.id;
                        final int initialDuaId = dua.id;

                        context.navigatorPush(
                          DuaDetailsPage(
                            category: widget.category,
                            subCategory: widget.subCategory,
                            initialDuaId: initialDuaId,
                            dataSubCategoryId: detailsSubCategoryId,
                            contentType: widget.contentType,
                          ),
                        );
                      },
                    ),

                  if (!widget.isLoading &&
                      (widget.duas == null || widget.duas!.isEmpty))
                    Padding(
                      padding: paddingV24,
                      child: Text(
                        locale.noDuasFound,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: themeColor.subTitleColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Animated dua tree list with staggered fade/slide animations
/// Matches the Settings page expandable behavior
class _AnimatedDuaTreeList extends StatelessWidget {
  const _AnimatedDuaTreeList({
    required this.duas,
    required this.onTap,
    required this.dashColor,
    required this.category,
    required this.subCategory,
    required this.controller,
  });

  final List<DuaEntity> duas;
  final ValueChanged<DuaEntity> onTap;
  final Color dashColor;
  final CategoryEntity category;
  final SubcategoryEntity subCategory;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final itemCount = duas.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(itemCount, (index) {
        // Calculate staggered intervals for each item
        final startInterval = index / (itemCount + 1);
        final endInterval = (index + 1) / (itemCount + 1);

        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final itemAnimation = CurvedAnimation(
              parent: controller,
              curve: Interval(
                startInterval,
                endInterval.clamp(0.0, 1.0),
                curve: Curves.easeOutCubic,
              ),
            );

            return FadeTransition(
              opacity: itemAnimation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -0.3),
                  end: Offset.zero,
                ).animate(itemAnimation),
                child: child,
              ),
            );
          },
          child: _DuaTreeItem(
            dua: duas[index],
            displayNumber: index + 1,
            dashColor: dashColor,
            isLast: index == duas.length - 1,
            onTap: () => onTap(duas[index]),
          ),
        );
      }),
    );
  }
}

class _DuaTreeItem extends StatelessWidget {
  const _DuaTreeItem({
    required this.dua,
    required this.displayNumber,
    required this.dashColor,
    required this.isLast,
    required this.onTap,
  });

  final DuaEntity dua;
  final int displayNumber;
  final Color dashColor;
  final bool isLast;
  final VoidCallback onTap;

  static const double rowHeight = 55;
  // Vertical line is at x=25 in parent Stack, which is 25-16=9 in this widget
  static const double _verticalLineX = 9;
  // Circle starts at 3 + 20 + 6 = 29
  static const double _circleX = 29;
  static const double _horizontalDashWidth = 8;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final theme = Theme.of(context);
    const double connectorThickness = 1.5;

    return Container(
      height: rowHeight,
      margin: EdgeInsets.only(bottom: isLast ? 0 : 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            // Center dash between vertical line (x=9) and circle (x=29)
            left:
                _verticalLineX +
                ((_circleX - _verticalLineX) - _horizontalDashWidth) / 2,
            top: (rowHeight / 2) - (connectorThickness / 2),
            child: _HorizontalDashedConnector(
              color: dashColor,
              width: _horizontalDashWidth,
              thickness: connectorThickness,
            ),
          ),
          Positioned(
            left: _circleX,
            right: 0,
            top: 0,
            bottom: 0,
            child: InkWell(
              onTap: onTap,
              borderRadius: radius12,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleNumberWidget(number: displayNumber, isExpanded: false),
                  gapW15,
                  Expanded(
                    child: Text(
                      dua.name,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.titleMediumFontSize,
                        color: themeColor.textPrimaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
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

class _VerticalDashedConnector extends StatelessWidget {
  const _VerticalDashedConnector({
    required this.color,
    required this.height,
    required this.thickness,
    required this.dash,
    required this.gap,
  });

  final Color color;
  final double height;
  final double thickness;
  final double dash;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: thickness,
      height: height,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: color,
          dashWidth: dash,
          dashGap: gap,
          thickness: thickness,
          isVertical: true,
        ),
      ),
    );
  }
}

class _HorizontalDashedConnector extends StatelessWidget {
  const _HorizontalDashedConnector({
    required this.color,
    required this.width,
    required this.thickness,
  });

  final Color color;
  final double width;
  final double thickness;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: thickness,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: color,
          dashWidth: width,
          dashGap: 0,
          thickness: thickness,
          isVertical: false,
        ),
      ),
    );
  }
}

/// CustomPainter for drawing dashed lines (vertical or horizontal)
/// More performant than LayoutBuilder-based approach
class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashGap;
  final double thickness;
  final bool isVertical;

  _DashedLinePainter({
    required this.color,
    required this.dashWidth,
    required this.dashGap,
    required this.thickness,
    this.isVertical = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    double startPos = 0;
    final maxPos = isVertical ? size.height : size.width;
    final unit = dashWidth + dashGap;

    while (startPos < maxPos) {
      final endPos = (startPos + dashWidth).clamp(0.0, maxPos);

      if (isVertical) {
        canvas.drawLine(
          Offset(thickness / 2, startPos),
          Offset(thickness / 2, endPos),
          paint,
        );
      } else {
        canvas.drawLine(
          Offset(startPos, thickness / 2),
          Offset(endPos, thickness / 2),
          paint,
        );
      }

      startPos += unit;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap ||
        oldDelegate.thickness != thickness ||
        oldDelegate.isVertical != isVertical;
  }
}
