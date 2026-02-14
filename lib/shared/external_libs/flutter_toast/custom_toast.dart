import 'package:flutter/material.dart';
import 'package:one_ummah/shared/components/toasts/flutter_toast/toast_utility.dart';

// Re-export showCopySuccessMessage for convenient access
export 'package:one_ummah/core/utility/navigation_helpers.dart'
    show showCopySuccessMessage;

class CustomToast extends StatefulWidget {
  final String message;
  final Duration duration;

  final double xOffset;
  final double yOffset;

  const CustomToast({
    super.key,
    required this.message,
    this.duration = const Duration(seconds: 2),
    this.xOffset = 0.0,
    this.yOffset = 50.0,
  });

  @override
  CustomToastState createState() => CustomToastState();
}

class CustomToastState extends State<CustomToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      ),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          ),
        );

    _animationController.forward();

    Future.delayed(widget.duration, () {
      if (mounted) {
        _animationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Positioned(
      left: widget.xOffset,
      bottom: widget.yOffset,
      right: widget.xOffset,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    widget.message,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showMessage({String? message}) async {
  if (message == null || message.isEmpty) {
    return;
  }

  ToastUtility.showCustomToast(message: message, yOffset: 100.0);
}
