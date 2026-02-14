import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// A wrapper widget that creates an expanded column with a search field and list builder.
class ExpandedColumn extends StatelessWidget {
  const ExpandedColumn({
    super.key,
    required this.flex,
    this.searchTextField,
    this.listViewBuilder,
  });

  /// The flex value for the Expanded widget
  final int flex;

  /// Optional search text field at the top
  final Widget? searchTextField;

  /// Builder function that returns the list widget
  final Widget Function()? listViewBuilder;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Column(
        crossAxisAlignment: flex == 1
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          if (searchTextField != null)
            SizedBox(height: fortyFivePx, child: searchTextField),
          gapH15,
          Flexible(child: listViewBuilder?.call() ?? const SizedBox.shrink()),
        ],
      ),
    );
  }
}
