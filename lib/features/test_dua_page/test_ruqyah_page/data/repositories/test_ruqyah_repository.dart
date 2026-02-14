class TestRuqyahCategory {
  final String icon;
  final String title;
  final String subcategories;
  final int duaCount;

  TestRuqyahCategory({
    required this.icon,
    required this.title,
    required this.subcategories,
    required this.duaCount,
  });
}

class TestRuqyahRepository {
  static List<TestRuqyahCategory> getRuqyahCategories() {
    return [
      TestRuqyahCategory(
        icon: '📖',
        title: 'Quranic Ruqyah',
        subcategories: '5 Subcategories',
        duaCount: 18,
      ),
      TestRuqyahCategory(
        icon: '🛡️',
        title: 'Protection Ruqyah',
        subcategories: '3 Subcategories',
        duaCount: 12,
      ),
      TestRuqyahCategory(
        icon: '💊',
        title: 'Healing Ruqyah',
        subcategories: '4 Subcategories',
        duaCount: 15,
      ),
      TestRuqyahCategory(
        icon: '🌟',
        title: 'General Ruqyah',
        subcategories: '2 Subcategories',
        duaCount: 10,
      ),
    ];
  }
}
