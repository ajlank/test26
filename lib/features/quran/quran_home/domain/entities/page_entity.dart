import 'package:equatable/equatable.dart';

class PageEntity extends Equatable {
  final int pageNumber;
  final int startSurahNo;
  final int endSurahNo;
  final int startAyatNo;
  final int endAyatNo;
  final String arabicInitial;
  final String startSurahName;

  const PageEntity({
    required this.pageNumber,
    required this.startSurahNo,
    required this.endSurahNo,
    required this.startAyatNo,
    required this.endAyatNo,
    required this.arabicInitial,
    required this.startSurahName,
  });

  @override
  List<Object?> get props => [
    pageNumber,
    startSurahNo,
    endSurahNo,
    startAyatNo,
    endAyatNo,
    arabicInitial,
    startSurahName,
  ];
}
