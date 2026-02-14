import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class TestDuaSubCategoryRepository {
  static const category = CategoryEntity(
    id: 1,
    name: "Dua's Importance",
    duaCount: 21,
    subcategoryCount: 7,
  );

  static const subCategories = [
    SubcategoryEntity(
      id: 1,
      name: 'Dua & its virtues',
      categoryId: 1,
      duaCount: 5,
    ),
    SubcategoryEntity(
      id: 2,
      name: 'Conditions of Dua',
      categoryId: 1,
      duaCount: 3,
    ),
    SubcategoryEntity(
      id: 3,
      name: 'Etiquette of Dua',
      categoryId: 1,
      duaCount: 4,
    ),
    SubcategoryEntity(
      id: 4,
      name: 'Times when Dua is accepted',
      categoryId: 1,
      duaCount: 6,
    ),
    SubcategoryEntity(
      id: 5,
      name: 'Dua from Quran',
      categoryId: 1,
      duaCount: 3,
    ),
  ];

  static const duasMap = {
    1: [
      DuaEntity(
        id: 1,
        name: 'Virtue of making Dua',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(id: 2, name: 'Dua is worship', categoryId: 1, subcategoryId: 1),
      DuaEntity(
        id: 3,
        name: 'Allah loves those who ask',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 4,
        name: 'Dua changes destiny',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 5,
        name: 'Dua of the oppressed',
        categoryId: 1,
        subcategoryId: 1,
      ),
    ],
    2: [
      DuaEntity(
        id: 6,
        name: 'Sincerity in Dua',
        categoryId: 1,
        subcategoryId: 2,
      ),
      DuaEntity(
        id: 7,
        name: 'Having certainty',
        categoryId: 1,
        subcategoryId: 2,
      ),
      DuaEntity(
        id: 8,
        name: 'Being persistent',
        categoryId: 1,
        subcategoryId: 2,
      ),
    ],
    3: [
      DuaEntity(
        id: 9,
        name: 'Praising Allah first',
        categoryId: 1,
        subcategoryId: 3,
      ),
      DuaEntity(
        id: 10,
        name: 'Sending Salawat',
        categoryId: 1,
        subcategoryId: 3,
      ),
      DuaEntity(id: 11, name: 'Raising hands', categoryId: 1, subcategoryId: 3),
      DuaEntity(
        id: 12,
        name: 'Facing the Qiblah',
        categoryId: 1,
        subcategoryId: 3,
      ),
    ],
    4: [
      DuaEntity(
        id: 13,
        name: 'Last third of the night',
        categoryId: 1,
        subcategoryId: 4,
      ),
      DuaEntity(
        id: 14,
        name: 'Between Adhan and Iqamah',
        categoryId: 1,
        subcategoryId: 4,
      ),
      DuaEntity(id: 15, name: 'During Sujood', categoryId: 1, subcategoryId: 4),
      DuaEntity(
        id: 16,
        name: 'On the day of Arafah',
        categoryId: 1,
        subcategoryId: 4,
      ),
      DuaEntity(id: 17, name: 'While fasting', categoryId: 1, subcategoryId: 4),
      DuaEntity(
        id: 18,
        name: 'While it rains',
        categoryId: 1,
        subcategoryId: 4,
      ),
    ],
    5: [
      DuaEntity(id: 19, name: 'Rabbana Atina', categoryId: 1, subcategoryId: 5),
      DuaEntity(
        id: 20,
        name: 'Rabbi Zidni Ilma',
        categoryId: 1,
        subcategoryId: 5,
      ),
      DuaEntity(id: 21, name: 'Rabbi Habli', categoryId: 1, subcategoryId: 5),
    ],
  };
}
