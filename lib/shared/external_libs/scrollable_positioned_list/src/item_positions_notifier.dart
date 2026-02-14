import 'package:flutter/foundation.dart';

import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/item_positions_listener.dart';

class ItemPositionsNotifier implements ItemPositionsListener {
  @override
  final ValueNotifier<Iterable<ItemPosition>> itemPositions = ValueNotifier([]);
}
