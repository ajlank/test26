import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/viewport.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/wrapping.dart';

class UnboundedCustomScrollView extends CustomScrollView {
  const UnboundedCustomScrollView({
    super.key,
    super.scrollDirection,
    super.reverse,
    super.controller,
    super.primary,
    super.physics,
    bool shrinkWrap = false,
    super.center,
    double anchor = 0.0,
    super.cacheExtent,
    super.slivers,
    super.semanticChildCount,
    super.dragStartBehavior,
  }) : _shrinkWrap = shrinkWrap,
       _anchor = anchor,
       super(shrinkWrap: false);
  final bool _shrinkWrap;

  final double _anchor;

  @override
  double get anchor => _anchor;

  @override
  @protected
  Widget buildViewport(
    BuildContext context,
    ViewportOffset offset,
    AxisDirection axisDirection,
    List<Widget> slivers,
  ) {
    if (_shrinkWrap) {
      return CustomShrinkWrappingViewport(
        axisDirection: axisDirection,
        offset: offset,
        slivers: slivers,
        cacheExtent: cacheExtent,
        center: center,
        anchor: anchor,
      );
    }
    return UnboundedViewport(
      axisDirection: axisDirection,
      offset: offset,
      slivers: slivers,
      cacheExtent: cacheExtent,
      center: center,
      anchor: anchor,
    );
  }
}
