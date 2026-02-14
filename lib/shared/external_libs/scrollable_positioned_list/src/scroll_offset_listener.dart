import 'dart:async';

import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/scroll_offset_notifier.dart';

abstract class ScrollOffsetListener {
  factory ScrollOffsetListener.create({
    bool recordProgrammaticScrolls = true,
  }) => ScrollOffsetNotifier(
    recordProgrammaticScrolls: recordProgrammaticScrolls,
  );

  Stream<double> get changes;
}
