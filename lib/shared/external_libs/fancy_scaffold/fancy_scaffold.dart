import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/fancy_scaffold/floating_widget_controller.dart';

class FancyScaffold extends StatefulWidget {
  final Widget body;
  final Widget? appBar;
  final Widget? bottomNavigationBar;
  final bool? resizeToAvoidBottomInset;
  final Color? backgroundColor;
  final FloatingWidgetController? floatingWidgetController;
  final double? bottomNavigationBarHeight;
  final bool forceVisible;

  const FancyScaffold({
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.resizeToAvoidBottomInset,
    this.backgroundColor,
    this.floatingWidgetController,
    this.bottomNavigationBarHeight,
    this.forceVisible = false,
    super.key,
  });

  @override
  FancyScaffoldState createState() => FancyScaffoldState();
}

class FancyScaffoldState extends State<FancyScaffold>
    with TickerProviderStateMixin {
  late final navigationBarAnimationController = AnimationController(
    duration: const Duration(milliseconds: 250),
    vsync: this,
    value: 1,
  );

  bool navigationBarScrolledDown = false;
  double pixelsScrolled = 0;

  @override
  void initState() {
    super.initState();
  }

  void hideAppBar() {
    if (navigationBarAnimationController.value != 0) {
      navigationBarAnimationController.animateTo(0);
    }
  }

  void showAppBar() {
    if (navigationBarAnimationController.value != 1) {
      navigationBarAnimationController.animateTo(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    widget.floatingWidgetController?.addState(this);
    // Use viewPadding instead of padding for consistent behavior across all devices
    // viewPadding always reflects actual device safe areas regardless of ancestor widgets
    final double systemTopPadding = MediaQuery.of(context).viewPadding.top;
    final double systemBottomPadding = MediaQuery.of(
      context,
    ).viewPadding.bottom;
    // Ensure minimum bottom padding for devices with small/no safe area
    final double effectiveBottomPadding = math.max(
      systemBottomPadding,
      eightPx,
    );
    final double appBarHeight = widget.appBar != null ? kToolbarHeight : 0;

    // Determine status bar style based on cardColor brightness
    final cardColor = context.colors.cardColor;
    final overlayBrightness = ThemeData.estimateBrightnessForColor(cardColor);
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarColor: cardColor,
      statusBarIconBrightness: overlayBrightness == Brightness.dark
          ? Brightness.light
          : Brightness.dark,
      statusBarBrightness: overlayBrightness,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: AnimatedBuilder(
        animation: navigationBarAnimationController,
        builder: (context, child) {
          return Stack(
          children: [
            Positioned.fill(
              child: Column(
                children: [
                  Container(
                    // Use cardColor to match the system status bar color
                    color: context.colors.cardColor,
                    height:
                        systemTopPadding +
                        appBarHeight * navigationBarAnimationController.value,
                  ),
                  Expanded(child: child!),
                ],
              ),
            ),
            if (widget.appBar != null)
              Positioned(
                // Fixed formula: when hidden (value=0), app bar moves to -kToolbarHeight (fully off-screen)
                // when visible (value=1), app bar is at systemTopPadding (below status bar)
                // This ensures complete hiding regardless of device safe area configuration
                top:
                    systemTopPadding * navigationBarAnimationController.value -
                    kToolbarHeight *
                        (1 - navigationBarAnimationController.value),
                left: 0,
                right: 0,
                child: widget.appBar!,
              ),
            if (widget.bottomNavigationBar != null)
              Positioned(
                // Fixed: include effectiveBottomPadding in translation to ensure
                // the entire widget (including safe area) hides completely
                bottom:
                    -((widget.bottomNavigationBarHeight ?? 80) +
                        effectiveBottomPadding) *
                    (1 - navigationBarAnimationController.value),
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  color: context.colors.cardBgColor,
                  height:
                      (widget.bottomNavigationBarHeight ?? 73) +
                      effectiveBottomPadding,
                  child: Column(
                    children: [
                      Expanded(
                        child: Material(
                          color: Colors.transparent,
                          child: SingleChildScrollView(
                            physics: const NeverScrollableScrollPhysics(),
                            child: widget.bottomNavigationBar,
                          ),
                        ),
                      ),
                      Container(
                        height: effectiveBottomPadding,
                        color: context.colors.cardBgColor,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
      child: Material(
        color:
            widget.backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
        child: Listener(
          onPointerUp: _handlePointerUp,
          child: NotificationListener<ScrollUpdateNotification>(
            onNotification: _handleScrollNotification,
            child: widget.body,
          ),
        ),
      ),
      ),
    );
  }

  void _handlePointerUp(_) {
    pixelsScrolled = 0;
    if (navigationBarAnimationController.value > 0.5) {
      navigationBarAnimationController.animateTo(1);
      navigationBarScrolledDown = false;
    } else {
      navigationBarAnimationController.animateTo(0);
      navigationBarScrolledDown = false;
    }
  }

  bool _handleScrollNotification(ScrollUpdateNotification details) {
    if (widget.floatingWidgetController?.lockNotificationListener ?? false) {
      return false;
    }
    if (details.metrics.axis == Axis.horizontal) {
      return false;
    }

    // Check if bars should be forced visible
    if (widget.forceVisible) {
      return false;
    }

    pixelsScrolled =
        (pixelsScrolled + (details.scrollDelta ?? 0).abs()).clamp(0, 100) / 100;
    if ((details.scrollDelta ?? 0) > 0.0 &&
        details.metrics.axis == Axis.vertical) {
      navigationBarAnimationController.value -= pixelsScrolled;
    } else {
      navigationBarAnimationController.value += pixelsScrolled;
    }
    return false;
  }

  @override
  void dispose() {
    navigationBarAnimationController.dispose();
    super.dispose();
  }
}
