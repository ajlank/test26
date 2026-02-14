import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';

class AyahEntity extends Equatable {
  final int id;
  final int surahNumber;
  final int ayahNumber;
  final String arabicText;
  final String? transliteration;
  final String translation;
  final List<TranslationData> additionalTranslations;
  final String? tafsir;
  final int juzNumber;
  final int hizbNumber;
  final int pageNumber;
  final bool isSajdah;
  final bool isBookmarked;
  final bool isPinned;
  final int bookmarkFolderCount;
  final List<WordByWordEntity> wordByWordData;

  const AyahEntity({
    required this.id,
    required this.surahNumber,
    required this.ayahNumber,
    required this.arabicText,
    this.transliteration,
    required this.translation,
    this.additionalTranslations = const [],
    this.tafsir,
    required this.juzNumber,
    required this.hizbNumber,
    required this.pageNumber,
    this.isSajdah = false,
    this.isBookmarked = false,
    this.isPinned = false,
    this.bookmarkFolderCount = 0,
    this.wordByWordData = const [],
  });

  @override
  List<Object?> get props => [
    id,
    surahNumber,
    ayahNumber,
    arabicText,
    transliteration,
    translation,
    additionalTranslations,
    tafsir,
    juzNumber,
    hizbNumber,
    pageNumber,
    isSajdah,
    isBookmarked,
    isPinned,
    bookmarkFolderCount,
    wordByWordData,
  ];

  AyahEntity copyWith({
    int? id,
    int? surahNumber,
    int? ayahNumber,
    String? arabicText,
    String? transliteration,
    String? translation,
    List<TranslationData>? additionalTranslations,
    String? tafsir,
    int? juzNumber,
    int? hizbNumber,
    int? pageNumber,
    bool? isSajdah,
    bool? isBookmarked,
    bool? isPinned,
    int? bookmarkFolderCount,
    List<WordByWordEntity>? wordByWordData,
  }) {
    return AyahEntity(
      id: id ?? this.id,
      surahNumber: surahNumber ?? this.surahNumber,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      translation: translation ?? this.translation,
      additionalTranslations:
          additionalTranslations ?? this.additionalTranslations,
      tafsir: tafsir ?? this.tafsir,
      juzNumber: juzNumber ?? this.juzNumber,
      hizbNumber: hizbNumber ?? this.hizbNumber,
      pageNumber: pageNumber ?? this.pageNumber,
      isSajdah: isSajdah ?? this.isSajdah,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isPinned: isPinned ?? this.isPinned,
      bookmarkFolderCount: bookmarkFolderCount ?? this.bookmarkFolderCount,
      wordByWordData: wordByWordData ?? this.wordByWordData,
    );
  }
}
