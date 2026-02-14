import 'package:flutter/material.dart';

class QuickAccessCardModel {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const QuickAccessCardModel({
    required this.icon,
    required this.title,
    this.onTap,
  });
}
