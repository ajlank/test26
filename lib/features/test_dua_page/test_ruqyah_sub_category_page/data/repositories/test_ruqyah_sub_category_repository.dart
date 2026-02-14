import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class TestRuqyahSubCategoryRepository {
  static const category = CategoryEntity(
    id: 1,
    name: 'Quranic Ruqyah',
    duaCount: 18,
    subcategoryCount: 5,
  );

  static const subCategories = [
    SubcategoryEntity(
      id: 1,
      name: 'Surah Al-Fatiha',
      categoryId: 1,
      duaCount: 3,
    ),
    SubcategoryEntity(id: 2, name: 'Ayatul Kursi', categoryId: 1, duaCount: 0),
    SubcategoryEntity(
      id: 3,
      name: 'Last two verses of Al-Baqarah',
      categoryId: 1,
      duaCount: 4,
    ),
    SubcategoryEntity(
      id: 4,
      name: 'Al-Mu\'awwidhatayn',
      categoryId: 1,
      duaCount: 5,
    ),
    SubcategoryEntity(
      id: 5,
      name: 'Surah Al-Ikhlas',
      categoryId: 1,
      duaCount: 0,
    ),
  ];

  static const topicsMap = {
    1: [
      DuaEntity(
        id: 1,
        name: 'Recitation of Al-Fatiha',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 2,
        name: 'Blowing after recitation',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 3,
        name: 'Placing hand on the sick',
        categoryId: 1,
        subcategoryId: 1,
      ),
    ],
    3: [
      DuaEntity(
        id: 4,
        name: 'Verse 285 of Al-Baqarah',
        categoryId: 1,
        subcategoryId: 3,
      ),
      DuaEntity(
        id: 5,
        name: 'Verse 286 of Al-Baqarah',
        categoryId: 1,
        subcategoryId: 3,
      ),
      DuaEntity(
        id: 6,
        name: 'Evening recitation',
        categoryId: 1,
        subcategoryId: 3,
      ),
      DuaEntity(
        id: 7,
        name: 'Morning recitation',
        categoryId: 1,
        subcategoryId: 3,
      ),
    ],
    4: [
      DuaEntity(id: 8, name: 'Surah Al-Falaq', categoryId: 1, subcategoryId: 4),
      DuaEntity(id: 9, name: 'Surah An-Nas', categoryId: 1, subcategoryId: 4),
      DuaEntity(
        id: 10,
        name: 'Recite 3 times morning',
        categoryId: 1,
        subcategoryId: 4,
      ),
      DuaEntity(
        id: 11,
        name: 'Recite 3 times evening',
        categoryId: 1,
        subcategoryId: 4,
      ),
      DuaEntity(
        id: 12,
        name: 'Blowing into palms',
        categoryId: 1,
        subcategoryId: 4,
      ),
    ],
  };
}
