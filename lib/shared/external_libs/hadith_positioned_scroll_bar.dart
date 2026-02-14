import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_positioned_list/draggable_scrollbar_positioned_list.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class HadithPositionedScrollBar extends StatelessWidget {
  const HadithPositionedScrollBar({
    super.key,
    required this.listView,
    required this.controller,
    required this.showScrollBar,
    this.onDragging,
    this.scrollAlignment = 0.0,
  });

  final ScrollablePositionedList listView;
  final ItemScrollController controller;
  final bool showScrollBar;
  final void Function({required bool dragging})? onDragging;

  /// Alignment offset from top of viewport when scrolling by dragging.
  /// 0.0 = top of viewport, 0.12 = 12% from top, etc.
  final double scrollAlignment;

  @override
  Widget build(BuildContext context) {
    if (!showScrollBar) return listView;

    return DraggableScrollbarPositionedList.chevrons(
      key: const Key('HadithPositionedScrollBar'),
      backgroundColor: context.isDarkMode
          ? context.colors.primaryColor1
          : Theme.of(context).primaryColor,
      padding: const EdgeInsets.only(right: 8),
      onDragging: onDragging,
      controller: controller,
      scrollAlignment: scrollAlignment,
      child: listView,
    );
  }
}
