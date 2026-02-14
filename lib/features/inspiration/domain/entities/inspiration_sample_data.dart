import 'package:flutter/material.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_item.dart';

class InspirationSampleData {
  static const List<List<Color>> gradientPresets = [
    [Color(0xFF1a5276), Color(0xFF2e86ab)],
    [Color(0xFF6b5b95), Color(0xFF88b04b)],
    [Color(0xFF92a8d1), Color(0xFF034f84)],
    [Color(0xFFd5a6bd), Color(0xFF76448a)],
    [Color(0xFF45b7d1), Color(0xFF96ceb4)],
    [Color(0xFFffeaa7), Color(0xFFdfe6e9)],
    [Color(0xFF74b9ff), Color(0xFF0984e3)],
    [Color(0xFF00b894), Color(0xFF00cec9)],
    [Color(0xFFe17055), Color(0xFFd63031)],
    [Color(0xFF636e72), Color(0xFF2d3436)],
  ];

  static final List<InspirationStory> stories = [
    InspirationStory(
      id: '1',
      title: 'Daily',
      gradientColors: gradientPresets[0],
    ),
    InspirationStory(
      id: '2',
      title: 'Mercy',
      gradientColors: gradientPresets[1],
    ),
    InspirationStory(
      id: '3',
      title: 'Hope',
      gradientColors: gradientPresets[2],
    ),
    InspirationStory(
      id: '4',
      title: 'Peace',
      gradientColors: gradientPresets[3],
    ),
    InspirationStory(
      id: '5',
      title: 'Faith',
      gradientColors: gradientPresets[4],
    ),
    InspirationStory(
      id: '6',
      title: 'Love',
      gradientColors: gradientPresets[5],
    ),
  ];

  static final List<InspirationItem> items = [
    InspirationItem(
      id: '1',
      title: 'Upon sighting the crescent',
      source: 'At-Tirmizi 5/504, Ad-Darimi',
      content:
          'Allah is the Most Great. O Allah, bring us the new moon with security and Faith, with safety and Islam, and in harmony with what our Lord loves and what pleases Him.',
      category: InspirationCategory.dailyVerse,
      gradientColors: gradientPresets[0],
      sourceType: 'Hadith',
      likes: 1500,
      shares: 320,
      reposts: 45,
    ),
    InspirationItem(
      id: '2',
      title: 'After rainfall',
      source: 'Al-Bukhari 1/205, Muslim',
      content:
          'It has rained by the bounty of Allah and His mercy.',
      category: InspirationCategory.gratitude,
      gradientColors: gradientPresets[4],
      sourceType: 'Hadith',
      likes: 2200,
      shares: 840,
      reposts: 75,
    ),
    InspirationItem(
      id: '3',
      title: 'Asking for clear skies',
      source: 'Al-Bukhari 1/224, Muslim',
      content:
          'O Allah, let it pass us and not fall upon us, but upon the hills and mountains, and the center of the valleys, and upon the forested lands.',
      category: InspirationCategory.patience,
      gradientColors: gradientPresets[1],
      sourceType: 'Dua',
      likes: 980,
      shares: 150,
      reposts: 22,
    ),
    InspirationItem(
      id: '4',
      title: 'Supplication of the traveler',
      source: 'Ahmad 2/403, Ibn Majah',
      content:
          'I leave you in the care of Allah, as nothing is lost that is in His care.',
      category: InspirationCategory.purpose,
      gradientColors: gradientPresets[5],
      sourceType: 'Dua',
      likes: 3100,
      shares: 920,
      reposts: 180,
    ),
    InspirationItem(
      id: '5',
      title: 'Excellence of spreading salaam',
      source: 'Al-Bukhari, Muslim 1/65',
      content:
          'A man asked the Prophet (ﷺ): Which act in Islam is the best? He (ﷺ) replied: To give food, and to greet everyone, whether you know or you do not know.',
      category: InspirationCategory.gratitude,
      gradientColors: gradientPresets[2],
      sourceType: 'Hadith',
      likes: 4500,
      shares: 1200,
      reposts: 320,
    ),
    InspirationItem(
      id: '6',
      title: 'Upon hearing a rooster',
      source: 'Al-Bukhari, Muslim 4/2092',
      content:
          'When you hear a rooster crowing, ask Allah for His bounty, for it has seen an angel.',
      category: InspirationCategory.dailyVerse,
      gradientColors: gradientPresets[6],
      sourceType: 'Hadith',
      likes: 1800,
      shares: 450,
      reposts: 67,
    ),
    InspirationItem(
      id: '7',
      title: 'Ayah of the Day',
      source: 'An-Nisa 4:28',
      content:
          'And Allah wants to lighten for you [your difficulties]; and mankind was created weak.',
      category: InspirationCategory.dailyVerse,
      gradientColors: gradientPresets[7],
      sourceType: 'Quran',
      sourceReference: 'An-Nisa 4:28',
      likes: 2200,
      shares: 840,
      reposts: 75,
    ),
    InspirationItem(
      id: '8',
      title: 'On patience',
      source: 'Al-Baqarah 2:153',
      content:
          'O you who have believed, seek help through patience and prayer. Indeed, Allah is with the patient.',
      category: InspirationCategory.patience,
      gradientColors: gradientPresets[3],
      sourceType: 'Quran',
      sourceReference: 'Al-Baqarah 2:153',
      likes: 5600,
      shares: 2100,
      reposts: 450,
    ),
  ];
}
