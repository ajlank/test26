import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomStatusBarColor extends StatelessWidget {
  final Widget child;
  final Color statusBarColor;
  final Color navigationBarColor;
  final Brightness? statusBarIconColor;
  final Brightness? navigationBarIconColor;

  const CustomStatusBarColor({
    super.key,
    required this.child,
    required this.statusBarColor,
    required this.navigationBarColor,
    this.statusBarIconColor,
    this.navigationBarIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle(
      statusBarColor: statusBarColor,
      statusBarIconBrightness: statusBarIconColor,
      // Always use white for system navigation bar
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    );

    // Set the style once during build
    SystemChrome.setSystemUIOverlayStyle(overlayStyle);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Material(type: MaterialType.transparency, child: child),
    );
  }
}
