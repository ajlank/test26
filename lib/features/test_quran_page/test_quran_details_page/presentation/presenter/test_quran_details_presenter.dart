import 'package:flutter/material.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';

class TestQuranDetailsPresenter extends ChangeNotifier {
  final List<AyahEntity> ayahs = const [
    AyahEntity(
      id: 1,
      surahNumber: 1,
      ayahNumber: 1,
      arabicText: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
      translation:
          'In the name of Allah, the Entirely Merciful, the Especially Merciful.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 2,
      surahNumber: 1,
      ayahNumber: 2,
      arabicText: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَـٰلَمِينَ',
      translation: 'All praise is due to Allah, Lord of the worlds.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 3,
      surahNumber: 1,
      ayahNumber: 3,
      arabicText: 'ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
      translation: 'The Entirely Merciful, the Especially Merciful.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 4,
      surahNumber: 1,
      ayahNumber: 4,
      arabicText: 'مَـٰلِكِ يَوْمِ ٱلدِّينِ',
      translation: 'Sovereign of the Day of Recompense.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 5,
      surahNumber: 1,
      ayahNumber: 5,
      arabicText: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
      translation: 'It is You we worship and You we ask for help.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 6,
      surahNumber: 1,
      ayahNumber: 6,
      arabicText: 'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ',
      translation: 'Guide us to the straight path.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
    AyahEntity(
      id: 7,
      surahNumber: 1,
      ayahNumber: 7,
      arabicText:
          'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ',
      translation:
          'The path of those upon whom You have bestowed favor, not of those who have earned [Your] anger or of those who are astray.',
      juzNumber: 1,
      hizbNumber: 1,
      pageNumber: 1,
    ),
  ];
}
