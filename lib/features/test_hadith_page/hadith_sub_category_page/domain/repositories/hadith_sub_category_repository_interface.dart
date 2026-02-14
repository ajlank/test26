class TestSubCategoryData {
  final int id;
  final String title;
  final int hadithCount;

  const TestSubCategoryData({
    required this.id,
    required this.title,
    required this.hadithCount,
  });
}

abstract class IHadithSubCategoryRepository {
  List<TestSubCategoryData> getSubCategories();
}
