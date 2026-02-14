import 'package:equatable/equatable.dart';

class HizbEntity extends Equatable {
  final String hizbQuarter;
  final int startSurahId;
  final int endSurahId;
  final int startAyahId;
  final int endAyahId;
  final String arabicInitial;
  final String startSurahName;
  final String endSurahName;

  const HizbEntity({
    required this.hizbQuarter,
    required this.startSurahId,
    required this.endSurahId,
    required this.startAyahId,
    required this.endAyahId,
    required this.arabicInitial,
    required this.startSurahName,
    required this.endSurahName,
  });

  String get rangeDisplay =>
      '$startSurahId:$startAyahId - $endSurahId:$endAyahId';

  @override
  List<Object?> get props => [
    hizbQuarter,
    startSurahId,
    endSurahId,
    startAyahId,
    endAyahId,
    arabicInitial,
    startSurahName,
    endSurahName,
  ];
}
