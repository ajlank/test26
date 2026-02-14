import 'package:one_ummah/features/test_hadith_page/hadith_sub_category_page/domain/repositories/hadith_sub_category_repository_interface.dart';

class HadithSubCategoryRepository implements IHadithSubCategoryRepository {
  @override
  List<TestSubCategoryData> getSubCategories() {
    return const [
      TestSubCategoryData(id: 1, title: 'Articles of Faith', hadithCount: 45),
      TestSubCategoryData(id: 2, title: 'Meaning of Iman', hadithCount: 32),
      TestSubCategoryData(id: 3, title: 'Signs of a Believer', hadithCount: 28),
      TestSubCategoryData(id: 4, title: 'Excellence of Faith', hadithCount: 56),
      TestSubCategoryData(id: 5, title: 'Sweetness of Faith', hadithCount: 15),
    ];
  }
}
