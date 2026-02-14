class TestSectionData {
  final int id;
  final String title;
  final int hadithCount;

  const TestSectionData({
    required this.id,
    required this.title,
    required this.hadithCount,
  });
}

abstract class IHadithSectionRepository {
  List<TestSectionData> getSections();
}
