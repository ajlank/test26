import 'package:flutter/material.dart';

class ColorSelectionState {
  final Color selectedColor;
  final List<Color> availableColors;
  final Function(Color) onColorSelected;

  const ColorSelectionState({
    required this.selectedColor,
    required this.availableColors,
    required this.onColorSelected,
  });
}
