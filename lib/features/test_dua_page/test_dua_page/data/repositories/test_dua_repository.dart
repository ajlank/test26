import 'package:one_ummah/features/test_dua_page/test_dua_page/domain/entities/test_dua_category.dart';

class TestDuaRepository {
  static List<TestDuaCategory> getDuaCategories() {
    return [
      TestDuaCategory(
        icon: '🏆',
        title: "Dua's Importance",
        subcategories: '7 Subcategories',
        duaCount: 21,
      ),
      TestDuaCategory(
        icon: '🏠',
        title: "Dua's Excellence",
        subcategories: '1 Subcategories',
        duaCount: 13,
      ),
      TestDuaCategory(
        icon: '🌙',
        title: 'Time of Dua',
        subcategories: '1 Subcategories',
        duaCount: 29,
      ),
      TestDuaCategory(
        icon: '🤲',
        title: 'Dua Acceptance',
        subcategories: '1 Subcategories',
        duaCount: 14,
      ),
      TestDuaCategory(
        icon: '⭐',
        title: 'Morning & Evening',
        subcategories: '2 Subcategories',
        duaCount: 45,
      ),
    ];
  }
}
