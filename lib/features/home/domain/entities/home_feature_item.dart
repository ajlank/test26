import 'package:equatable/equatable.dart';

/// Types of features available on the home screen
enum HomeFeatureType {
  quran,
  hadith,
  dua,
  qiblah,
  salahTime,
  tracker,
  namesOfAllah,
  zakat,
  sihr,
  hajj,
  halal,
  mosque,
  siyam,
}

/// Entity representing a feature item on the home screen
class HomeFeatureItem extends Equatable {
  final HomeFeatureType type;
  final String title;
  final String iconPath;

  const HomeFeatureItem({
    required this.type,
    required this.title,
    required this.iconPath,
  });

  @override
  List<Object> get props => [type, title, iconPath];
}
