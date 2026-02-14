import 'package:equatable/equatable.dart';

/// Type of daily content (Dua, Hadith, or Ayah)
enum DailyContentType { dua, hadith, ayah }

/// Entity representing daily content to display on the home screen
/// Can be a Dua, Hadith, or Ayah (Quran verse)
class DailyContentEntity extends Equatable {
  final String id;
  final DailyContentType type;
  final String title;
  final String reference;
  final String arabicText;
  final String translationText;
  final String? transliteration;

  const DailyContentEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.reference,
    required this.arabicText,
    required this.translationText,
    this.transliteration,
  });

  @override
  List<Object?> get props => [
        id,
        type,
        title,
        reference,
        arabicText,
        translationText,
        transliteration,
      ];
}
