import 'package:equatable/equatable.dart';

/// Entity representing the last read position in the Quran
class LastReadEntity extends Equatable {
  final int surahNumber;
  final int ayahNumber;
  final String surahName;
  final String surahArabic;

  const LastReadEntity({
    required this.surahNumber,
    required this.ayahNumber,
    required this.surahName,
    required this.surahArabic,
  });

  factory LastReadEntity.fromJson(Map<String, dynamic> json) {
    return LastReadEntity(
      surahNumber: json['surahNumber'] as int,
      ayahNumber: json['ayahNumber'] as int,
      surahName: json['surahName'] as String,
      surahArabic: json['surahArabic'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'surahNumber': surahNumber,
      'ayahNumber': ayahNumber,
      'surahName': surahName,
      'surahArabic': surahArabic,
    };
  }

  @override
  List<Object?> get props => [surahNumber, ayahNumber, surahName, surahArabic];
}
