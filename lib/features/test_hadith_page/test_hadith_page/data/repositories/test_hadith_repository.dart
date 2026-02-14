import 'package:flutter/material.dart';
import 'package:one_ummah/features/test_hadith_page/test_hadith_page/domain/repositories/test_hadith_repository_interface.dart';

class TestHadithRepository implements ITestHadithRepository {
  @override
  List<TestHadithBookData> getBooks() {
    return const [
      TestHadithBookData(
        id: 1,
        name: 'Sahih Bukhari',
        iconText: 'B',
        subtitle: 'Imam Bukhari',
        hadithCount: 7563,
        colorOverride: Color(0xff70bb65),
      ),
      TestHadithBookData(
        id: 2,
        name: 'Sahih Muslim',
        iconText: 'M',
        subtitle: 'Imam Muslim',
        hadithCount: 7453,
        colorOverride: Color(0xffef8b43),
      ),
      TestHadithBookData(
        id: 3,
        name: 'Sunan Abu Dawud',
        iconText: 'AD',
        subtitle: 'Imam Abu Dawud',
        hadithCount: 5274,
        colorOverride: Color(0xff4db6ac),
      ),
      TestHadithBookData(
        id: 4,
        name: 'Jami At-Tirmidhi',
        iconText: 'TI',
        subtitle: 'Imam Tirmidhi',
        hadithCount: 3956,
        colorOverride: Color(0xfff06292),
      ),
      TestHadithBookData(
        id: 5,
        name: "Sunan An-Nasa'i",
        iconText: 'N',
        subtitle: "Imam Nasa'i",
        hadithCount: 5758,
        colorOverride: Color(0xff4fc3f7),
      ),
      TestHadithBookData(
        id: 6,
        name: 'Sunan Ibn Majah',
        iconText: 'IM',
        subtitle: 'Imam Ibn Majah',
        hadithCount: 4341,
        colorOverride: Color(0xff9ccc65),
      ),
      TestHadithBookData(
        id: 7,
        name: 'Muwatta Malik',
        iconText: 'MU',
        subtitle: 'Imam Malik',
        hadithCount: 1832,
        colorOverride: Color(0xffdce775),
      ),
      TestHadithBookData(
        id: 8,
        name: 'Musnad Ahmad',
        iconText: 'A',
        subtitle: 'Imam Ahmad',
        hadithCount: 27647,
        colorOverride: Color(0xffff8a65),
      ),
      TestHadithBookData(
        id: 9,
        name: 'Riyad As-Salihin',
        iconText: 'R',
        subtitle: 'Imam An-Nawawi',
        hadithCount: 1896,
        colorOverride: Color(0xffe57373),
      ),
    ];
  }

  @override
  List<TestSubjectwiseCategoryData> getSubjectwiseCategories() {
    return const [
      TestSubjectwiseCategoryData(
        id: 1,
        name: 'Iman (Faith)',
        iconText: '1',
        hadithCount: 245,
        chapterCount: 12,
      ),
      TestSubjectwiseCategoryData(
        id: 2,
        name: 'Taharah (Purification)',
        iconText: '2',
        hadithCount: 389,
        chapterCount: 18,
      ),
      TestSubjectwiseCategoryData(
        id: 3,
        name: 'Salat (Prayer)',
        iconText: '3',
        hadithCount: 1120,
        chapterCount: 45,
      ),
      TestSubjectwiseCategoryData(
        id: 4,
        name: 'Zakat (Charity)',
        iconText: '4',
        hadithCount: 276,
        chapterCount: 10,
      ),
      TestSubjectwiseCategoryData(
        id: 5,
        name: 'Sawm (Fasting)',
        iconText: '5',
        hadithCount: 312,
        chapterCount: 14,
      ),
      TestSubjectwiseCategoryData(
        id: 6,
        name: 'Hajj (Pilgrimage)',
        iconText: '6',
        hadithCount: 498,
        chapterCount: 22,
      ),
      TestSubjectwiseCategoryData(
        id: 7,
        name: 'Nikah (Marriage)',
        iconText: '7',
        hadithCount: 187,
        chapterCount: 8,
      ),
      TestSubjectwiseCategoryData(
        id: 8,
        name: 'Business & Trade',
        iconText: '8',
        hadithCount: 356,
        chapterCount: 16,
      ),
      TestSubjectwiseCategoryData(
        id: 9,
        name: 'Adab (Manners)',
        iconText: '9',
        hadithCount: 445,
        chapterCount: 20,
      ),
      TestSubjectwiseCategoryData(
        id: 10,
        name: 'Dua & Dhikr',
        iconText: '10',
        hadithCount: 267,
        chapterCount: 11,
      ),
    ];
  }
}
