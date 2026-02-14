import 'package:flutter/material.dart';
import 'selectable_color_item.dart';

class SelectableColorList extends StatelessWidget {
  const SelectableColorList({
    super.key,
    required this.selectedColorNotifier,
    required this.availableColors,
    required this.onColorSelected,
    this.crossAxisCount = 8,
    this.mainAxisSpacing = 5.0,
    this.itemSpacing = 12.0,
  });

  final ValueNotifier<Color> selectedColorNotifier;
  final List<Color> availableColors;
  final Function(Color) onColorSelected;
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double itemSpacing;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      child: ValueListenableBuilder<Color>(
        valueListenable: selectedColorNotifier,
        builder: (context, selectedColor, _) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            addAutomaticKeepAlives: false,
            addRepaintBoundaries: false,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: mainAxisSpacing,
            ),
            itemCount: availableColors.length,
            itemBuilder: (_, index) {
              final Color color = availableColors[index];
              return SelectableColorItem(
                key: ValueKey(color),
                currentColor: color,
                isSelected: selectedColor == color,
                onColorSelected: (selectedColorValue) {
                  selectedColorNotifier.value = selectedColorValue;
                  onColorSelected(selectedColorValue);
                },
                itemSpacing: itemSpacing,
              );
            },
          );
        },
      ),
    );
  }
}
