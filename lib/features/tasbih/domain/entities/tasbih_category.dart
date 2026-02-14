import 'package:flutter/material.dart';

/// Represents a Tasbih category with its properties
class TasbihCategory {
  final String id;
  final String arabicText;
  final String titleKey;
  final String meaningKey;
  final Color color;
  final int defaultTarget;

  const TasbihCategory({
    required this.id,
    required this.arabicText,
    required this.titleKey,
    required this.meaningKey,
    required this.color,
    this.defaultTarget = 33,
  });
}
