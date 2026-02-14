import 'package:flutter/material.dart';

/// Generic sliding panel widget that animates main content and settings panel
///
/// Main content slides left while settings panel slides in from right.
/// This is a reusable component that can be used across different pages.
///
/// Example usage:
/// ```dart
/// BodyWithSlidingPanel(
///   isOpen: uiState.isSettingsOpen,
///   onClose: presenter.toggleSettings,
///   body: MyBodyWidget(),
///   panel: DynamicSettingsDrawer(...),
/// )
/// ```
class BodyWithSlidingPanel extends StatelessWidget {
  const BodyWithSlidingPanel({
    super.key,
    required this.isOpen,
    required this.onClose,
    required this.body,
    required this.panel,
    this.panelWidthFactor = 0.85,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
  });

  /// Whether the settings panel is open
  final bool isOpen;

  /// Callback when panel should close (tap on body when open)
  final VoidCallback onClose;

  /// Main body content widget
  final Widget body;

  /// Settings panel widget (typically [DynamicSettingsDrawer])
  final Widget panel;

  /// Panel width as a factor of screen width (0.0 to 1.0)
  /// Default is 0.85 (85% of screen width)
  final double panelWidthFactor;

  /// Duration of slide animation
  final Duration animationDuration;

  /// Curve for slide animation
  final Curve animationCurve;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double screenWidth = MediaQuery.of(context).size.width;
    final double panelWidth = screenWidth * panelWidthFactor;

    return Stack(
      children: [
        // Main content - always wrap with GestureDetector and AbsorbPointer
        // to keep widget tree stable and preserve scroll position
        AnimatedPositioned(
          duration: animationDuration,
          curve: animationCurve,
          top: 0,
          bottom: 0,
          left: isOpen ? -panelWidth : 0,
          width: screenWidth,
          child: GestureDetector(
            onTap: isOpen ? onClose : null,
            behavior: isOpen ? HitTestBehavior.opaque : HitTestBehavior.deferToChild,
            child: AbsorbPointer(absorbing: isOpen, child: body),
          ),
        ),

        // Settings panel
        AnimatedPositioned(
          duration: animationDuration,
          curve: animationCurve,
          top: 0,
          bottom: 0,
          right: isOpen ? 0 : -panelWidth,
          width: panelWidth,
          child: Material(
            elevation: 0,
            color: theme.scaffoldBackgroundColor,
            child: panel,
          ),
        ),
      ],
    );
  }
}
