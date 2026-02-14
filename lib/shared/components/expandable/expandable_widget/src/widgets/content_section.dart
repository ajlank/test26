import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import '../models/expandable_config.dart';
import '../models/expandable_theme.dart';
import '../enums/content_type.dart';

class ContentSection extends StatefulWidget {
  final ExpandableConfig config;
  final ExpandableTheme theme;

  const ContentSection({super.key, required this.config, required this.theme});

  @override
  State<ContentSection> createState() => _ContentSectionState();
}

class _ContentSectionState extends State<ContentSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.config.isExpanded;
    _controller = AnimationController(
      duration: widget.theme.animationDuration,
      vsync: this,
    );

    if (_isExpanded) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(ContentSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.config.isExpanded != _isExpanded) {
      _isExpanded = widget.config.isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }

    if (widget.theme.animationDuration != oldWidget.theme.animationDuration) {
      _controller.duration = widget.theme.animationDuration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SizeTransition(
            sizeFactor: CurvedAnimation(
              parent: _controller,
              curve: widget.theme.animationCurve,
            ),
            axisAlignment: -1.0,
            child: child,
          );
        },
        child: Padding(
          padding: widget.theme.contentPadding,
          child: _buildContent(context),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (widget.config.isLoading) {
      return widget.config.loadingWidget ?? _buildDefaultLoadingWidget(context);
    }

    switch (widget.config.contentType) {
      case ContentType.list:
        if (widget.config.listItems?.isNotEmpty == true) {
          return _buildStaggeredList(widget.config.listItems!);
        }
        return widget.config.emptyWidget ?? _buildDefaultEmptyWidget(context);

      case ContentType.custom:
        return _buildStaggeredCustomContent(
          widget.config.customContent ?? const SizedBox.shrink(),
        );

      case ContentType.loading:
        return widget.config.loadingWidget ??
            _buildDefaultLoadingWidget(context);

      case ContentType.empty:
        return widget.config.emptyWidget ?? _buildDefaultEmptyWidget(context);
    }
  }

  Widget _buildStaggeredList(List<Widget> items) {
    final itemCount = items.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(itemCount, (index) {
        final startInterval = index / (itemCount + 1);
        final endInterval = (index + 1) / (itemCount + 1);

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final itemAnimation = CurvedAnimation(
              parent: _controller,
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
          child: items[index],
        );
      }),
    );
  }

  Widget _buildStaggeredCustomContent(Widget content) {
    // For accordion behavior, use synchronized fade throughout the full duration
    // This ensures collapse and expand animations look smooth together
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final fadeAnimation = CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        );

        return FadeTransition(opacity: fadeAnimation, child: child);
      },
      child: content,
    );
  }

  Widget _buildDefaultLoadingWidget(BuildContext context) {
    return Skeletonizer(
      child: Column(
        children: List.generate(
          3,
          (index) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).extension<AppThemeColor>()!.iconShadeColor,
                    shape: BoxShape.circle,
                  ),
                ),
                gapW12,
                Expanded(
                  child: Container(
                    height: 16,
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).extension<AppThemeColor>()!.iconShadeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultEmptyWidget(BuildContext context) {
    final themeColor = Theme.of(context).extension<AppThemeColor>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        widget.config.emptyMessage ?? context.l10n.noItemsFound,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: themeColor.textSecondaryColor),
      ),
    );
  }
}
