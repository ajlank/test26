import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class TestDuaDetailsRepository {
  static List<DuaEntity> getSampleDuas() {
    return [
      DuaEntity(
        id: 1,
        name: 'Morning Dua',
        arabicText: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ',
        translation:
            'We have entered the morning and the dominion belongs to Allah',
        transliteration: 'Asbahna wa asbahal-mulku lillah',
        reference: 'Muslim 2723',
        content: null,
        topNote: null,
        note: 'Recite this dua every morning',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 2,
        name: 'Evening Dua',
        arabicText: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ',
        translation:
            'We have entered the evening and the dominion belongs to Allah',
        transliteration: 'Amsayna wa amsal-mulku lillah',
        reference: 'Muslim 2723',
        content: null,
        topNote: null,
        note: 'Recite this dua every evening',
        categoryId: 1,
        subcategoryId: 1,
      ),
      DuaEntity(
        id: 3,
        name: 'Before Sleep Dua',
        arabicText: 'بِاسْمِكَ رَبِّي وَضَعْتُ جَنْبِي وَبِكَ أَرْفَعُهُ',
        translation: 'In Your name my Lord, I lie down and in Your name I rise',
        transliteration: 'Bismika rabbi wadaʿtu janbi wa bika arfaʿuh',
        reference: 'Bukhari 6320',
        content: null,
        topNote: 'Say this before going to bed',
        note: null,
        categoryId: 1,
        subcategoryId: 2,
      ),
    ];
  }
}
