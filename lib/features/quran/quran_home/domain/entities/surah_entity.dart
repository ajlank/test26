import 'package:equatable/equatable.dart';

/// Entity representing a Surah (Chapter) of the Quran
class SurahEntity extends Equatable {
  final int serial;
  final String name;
  final String nameEn;
  final String nameBn;
  final String meaning;
  final String meaningBn;
  final int totalAyah;
  final String type;

  const SurahEntity({
    required this.serial,
    required this.name,
    required this.nameEn,
    required this.nameBn,
    required this.meaning,
    required this.meaningBn,
    required this.totalAyah,
    required this.type,
  });

  @override
  List<Object?> get props => [
    serial,
    name,
    nameEn,
    nameBn,
    meaning,
    meaningBn,
    totalAyah,
    type,
  ];
}
