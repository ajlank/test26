class TestChapterData {
  final int id;
  final String title;
  final String hadithRange;

  const TestChapterData({
    required this.id,
    required this.title,
    required this.hadithRange,
  });
}

abstract class IHadithChapterRepository {
  List<TestChapterData> getChapters();
}
