import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_positioned_list/draggable_scrollbar_positioned_list.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class DuaPositionedScrollBar extends StatelessWidget {
  const DuaPositionedScrollBar({
    super.key,
    required this.listView,
    required this.controller,
    required this.showScrollBar,
    this.onDragging,
    this.useSmoothScrolling = false,
  });

  final ScrollablePositionedList listView;
  final ItemScrollController controller;
  final bool showScrollBar;
  final void Function({required bool dragging})? onDragging;
  final bool useSmoothScrolling;

  @override
  Widget build(BuildContext context) {
    if (!showScrollBar) return listView;

    return DraggableScrollbarPositionedList.chevrons(
      key: const Key('DuaPositionedScrollBar'),
      backgroundColor: context.isDarkMode
          ? context.colors.primaryColor1
          : Theme.of(context).primaryColor,
      padding: const EdgeInsets.only(right: 2),
      onDragging: onDragging,
      controller: controller,
      useSmoothScrolling: useSmoothScrolling,
      child: listView,
    );
  }
}
