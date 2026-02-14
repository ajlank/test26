import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/quran_surah_card_widget.dart';

class JuzSurahList extends StatelessWidget {
  const JuzSurahList({
    super.key,
    required this.surahs,
    required this.juz,
    this.onReturnFromDetails,
  });

  final List<SurahEntity> surahs;
  final JuzEntity juz;
  final VoidCallback? onReturnFromDetails;

  @override
  Widget build(BuildContext context) {
    if (surahs.isEmpty) {
      return Padding(
        padding: padding16,
        child: Text(
          'No Surahs found for this Juz',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: fourteenPx,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < surahs.length; i++)
          QuranSurahCardWidget(
            key: ValueKey(surahs[i].serial),
            surah: surahs[i],
            showBackground: false,
            compact: true,
            margin: EdgeInsets.zero,
            onTap: () => context
                .navigatorPush(
                  QuranDetailsPage(
                    juz: juz,
                    initialSurahNumber: surahs[i].serial,
                  ),
                )
                .then((_) => onReturnFromDetails?.call()),
          ),
        gapH8,
      ],
    );
  }
}
