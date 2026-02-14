import 'package:flutter/material.dart';

enum InspirationCategory {
  all('All'),
  dailyVerse('Daily Verse'),
  gratitude('Gratitude'),
  purpose('Purpose'),
  grief('Grief'),
  patience('Patience'),
  forgiveness('Forgiveness');

  const InspirationCategory(this.label);
  final String label;
}

class InspirationItem {
  final String id;
  final String title;
  final String source;
  final String content;
  final InspirationCategory category;
  final String? imagePath;
  final List<Color> gradientColors;
  final String? sourceType;
  final String? sourceReference;
  final int likes;
  final int shares;
  final int reposts;

  const InspirationItem({
    required this.id,
    required this.title,
    required this.source,
    required this.content,
    required this.category,
    this.imagePath,
    required this.gradientColors,
    this.sourceType,
    this.sourceReference,
    this.likes = 0,
    this.shares = 0,
    this.reposts = 0,
  });
}

class InspirationStory {
  final String id;
  final String title;
  final String? imagePath;
  final List<Color> gradientColors;
  final bool isViewed;

  const InspirationStory({
    required this.id,
    required this.title,
    this.imagePath,
    required this.gradientColors,
    this.isViewed = false,
  });
}
