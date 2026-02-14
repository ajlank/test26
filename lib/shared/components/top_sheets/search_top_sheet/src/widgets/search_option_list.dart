import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// A horizontal list of radio button options.
///
/// Used in the Quran search top sheet for "Search In" and "Search By" sections.
/// Each option displays a radio button followed by a text label.
class SearchOptionList extends StatelessWidget {
  const SearchOptionList({
    super.key,
    required this.items,
    required this.groupValue,
    required this.onChanged,
  });

  /// List of option labels to display.
  final List<String> items;

  /// The currently selected index.
  final int groupValue;

  /// Callback when an option is selected.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;

    return SizedBox(
      height: thirtyEightPx,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: () => onChanged(index),
            borderRadius: radius8,
            child: Padding(
              padding: EdgeInsets.only(right: fifteenPx),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.scale(
                    scale: 1.0,
                    child: RadioGroup<int>(
                      groupValue: groupValue,
                      onChanged: (int? value) {
                        if (value != null) {
                          onChanged(value);
                        }
                      },
                      child: Radio<int>(
                        value: index,
                        activeColor: theme.primaryColor,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: const VisualDensity(
                          horizontal: -fourPx,
                          vertical: -fourPx,
                        ),
                      ),
                    ),
                  ),
                  gapW5,
                  Text(
                    items[index],
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
