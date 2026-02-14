import 'package:equatable/equatable.dart';

/// Entity representing a dua to display on the home screen
class DailyDuaDisplay extends Equatable {
  final String arabicText;
  final String translation;
  final String reference;
  final String? transliteration;

  const DailyDuaDisplay({
    required this.arabicText,
    required this.translation,
    required this.reference,
    this.transliteration,
  });

  @override
  List<Object?> get props => [
    arabicText,
    translation,
    reference,
    transliteration,
  ];
}
