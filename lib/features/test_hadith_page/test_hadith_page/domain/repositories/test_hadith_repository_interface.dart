import 'package:flutter/material.dart';

class TestHadithBookData {
  final int id;
  final String name;
  final String iconText;
  final String subtitle;
  final int hadithCount;
  final Color? colorOverride;

  const TestHadithBookData({
    required this.id,
    required this.name,
    required this.iconText,
    required this.subtitle,
    required this.hadithCount,
    this.colorOverride,
  });
}

class TestSubjectwiseCategoryData {
  final int id;
  final String name;
  final String iconText;
  final int hadithCount;
  final int chapterCount;

  const TestSubjectwiseCategoryData({
    required this.id,
    required this.name,
    required this.iconText,
    required this.hadithCount,
    required this.chapterCount,
  });
}

abstract class ITestHadithRepository {
  List<TestHadithBookData> getBooks();
  List<TestSubjectwiseCategoryData> getSubjectwiseCategories();
}
