import 'package:equatable/equatable.dart';

/// Entity representing a Hadith Book (e.g., Sahih Bukhari, Sahih Muslim)
class HadithBookEntity extends Equatable {
  final int id;
  final String titleBn;
  final String titleEn;
  final String titleAr;
  final int numberOfHadisBn;
  final int numberOfHadisEn;
  final int numberOfChapters;
  final String abvrCode;
  final String bookName;
  final String? bookDescrBn;
  final String? bookDescrEn;
  final String? colorCode;
  final int? writerId;
  final String? writerName;
  final bool isDownloaded;

  const HadithBookEntity({
    required this.id,
    required this.titleBn,
    required this.titleEn,
    required this.titleAr,
    required this.numberOfHadisBn,
    required this.numberOfHadisEn,
    this.numberOfChapters = 0,
    required this.abvrCode,
    required this.bookName,
    this.bookDescrBn,
    this.bookDescrEn,
    this.colorCode,
    this.writerId,
    this.writerName,
    this.isDownloaded = false,
  });

  /// Get title based on language code
  String getTitle(String languageCode) {
    switch (languageCode) {
      case 'bn':
        return titleBn;
      case 'ar':
        return titleAr;
      default:
        return titleEn;
    }
  }

  /// Get number of hadis based on language code
  int getNumberOfHadis(String languageCode) {
    return languageCode == 'bn' ? numberOfHadisBn : numberOfHadisEn;
  }

  /// Get book description based on language code
  String? getBookDescr(String languageCode) {
    return languageCode == 'bn' ? bookDescrBn : bookDescrEn;
  }

  /// Get database file name for this book
  String getDatabaseFileName({String languageCode = 'bn'}) {
    final prefix = languageCode == 'bn'
        ? 'bn'
        : (languageCode == 'id' ? 'indo' : languageCode);
    return '${prefix}_$bookName.sqlite';
  }

  HadithBookEntity copyWith({
    int? id,
    String? titleBn,
    String? titleEn,
    String? titleAr,
    int? numberOfHadisBn,
    int? numberOfHadisEn,
    int? numberOfChapters,
    String? abvrCode,
    String? bookName,
    String? bookDescrBn,
    String? bookDescrEn,
    String? colorCode,
    int? writerId,
    String? writerName,
    bool? isDownloaded,
  }) {
    return HadithBookEntity(
      id: id ?? this.id,
      titleBn: titleBn ?? this.titleBn,
      titleEn: titleEn ?? this.titleEn,
      titleAr: titleAr ?? this.titleAr,
      numberOfHadisBn: numberOfHadisBn ?? this.numberOfHadisBn,
      numberOfHadisEn: numberOfHadisEn ?? this.numberOfHadisEn,
      numberOfChapters: numberOfChapters ?? this.numberOfChapters,
      abvrCode: abvrCode ?? this.abvrCode,
      bookName: bookName ?? this.bookName,
      bookDescrBn: bookDescrBn ?? this.bookDescrBn,
      bookDescrEn: bookDescrEn ?? this.bookDescrEn,
      colorCode: colorCode ?? this.colorCode,
      writerId: writerId ?? this.writerId,
      writerName: writerName ?? this.writerName,
      isDownloaded: isDownloaded ?? this.isDownloaded,
    );
  }

  @override
  List<Object?> get props => [
    id,
    titleBn,
    titleEn,
    titleAr,
    numberOfHadisBn,
    numberOfHadisEn,
    numberOfChapters,
    abvrCode,
    bookName,
    bookDescrBn,
    bookDescrEn,
    colorCode,
    writerId,
    writerName,
    isDownloaded,
  ];
}
