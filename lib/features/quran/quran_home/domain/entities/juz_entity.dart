import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class JuzEntity extends Equatable {
  final int juzNumber;
  final List<int> surahNumbers;
  final String firstAyahArabic;
  final List<SurahEntity> surahs;
  final String subtitle;

  const JuzEntity({
    required this.juzNumber,
    required this.surahNumbers,
    this.firstAyahArabic = '',
    this.surahs = const [],
    this.subtitle = '',
  });

  @override
  List<Object?> get props => [juzNumber, surahNumbers, firstAyahArabic];
}
