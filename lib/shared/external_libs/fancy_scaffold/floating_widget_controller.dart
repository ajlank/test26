import 'package:flutter/material.dart';

// Forward declaration to avoid circular dependency
// The actual FancyScaffoldState is defined in fancy_scaffold.dart
class FloatingWidgetController {
  dynamic _scaffoldState;

  // Public method to allow FancyScaffold to attach itself
  // ignore: use_setters_to_change_properties
  void addState(dynamic scaffoldState) {
    _scaffoldState = scaffoldState;
  }

  bool lockNotificationListener = false;

  bool get isAttached => _scaffoldState != null;

  AnimationController get navbarAnimationController =>
      (_scaffoldState as dynamic).navigationBarAnimationController;
  bool get navbarScrolledDown =>
      (_scaffoldState as dynamic).navigationBarScrolledDown;
  set navbarScrolledDown(bool value) {
    (_scaffoldState as dynamic).navigationBarScrolledDown = value;
  }

  void hideAppBar() {
    assert(
      isAttached,
      "FloatingWidgetController must be attached to a FancyScaffold",
    );
    (_scaffoldState as dynamic).hideAppBar();
  }

  void showAppBar() {
    assert(
      isAttached,
      "FloatingWidgetController must be attached to a FancyScaffold",
    );
    (_scaffoldState as dynamic).showAppBar();
  }
}
