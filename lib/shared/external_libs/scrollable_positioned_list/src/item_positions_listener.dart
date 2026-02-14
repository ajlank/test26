import 'package:flutter/foundation.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/item_positions_notifier.dart';

abstract class ItemPositionsListener {
  factory ItemPositionsListener.create() => ItemPositionsNotifier();

  ValueListenable<Iterable<ItemPosition>> get itemPositions;
}

class ItemPosition {
  const ItemPosition({
    required this.index,
    required this.itemLeadingEdge,
    required this.itemTrailingEdge,
  });

  final int index;

  final double itemLeadingEdge;

  final double itemTrailingEdge;

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) return false;

    final ItemPosition? otherPosition = other as ItemPosition?;
    if (otherPosition == null) return false;
    return otherPosition.index == index &&
        otherPosition.itemLeadingEdge == itemLeadingEdge &&
        otherPosition.itemTrailingEdge == itemTrailingEdge;
  }

  @override
  int get hashCode =>
      31 * (31 * (7 + index.hashCode) + itemLeadingEdge.hashCode) +
      itemTrailingEdge.hashCode;

  @override
  String toString() =>
      'ItemPosition(index: $index, itemLeadingEdge: $itemLeadingEdge, itemTrailingEdge: $itemTrailingEdge)';
}
