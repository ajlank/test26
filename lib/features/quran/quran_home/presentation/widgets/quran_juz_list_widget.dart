import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/widgets/expandable_juz_card.dart';

class QuranJuzListWidget extends StatelessWidget {
  const QuranJuzListWidget({
    super.key,
    required this.juzList,
    required this.expandedJuzIds,
    required this.onToggleExpansion,
    this.onReturnFromDetails,
    this.showLastRead = false,
  });

  final List<JuzEntity> juzList;
  final Set<int> expandedJuzIds;
  final void Function(int juzNumber) onToggleExpansion;
  final VoidCallback? onReturnFromDetails;
  final bool showLastRead;

  @override
  Widget build(BuildContext context) {
    if (juzList.isEmpty) {
      return Center(
        child: Text('No juz available', style: context.textTheme.bodyMedium),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('quran_juz_list'),
      padding: EdgeInsets.fromLTRB(
        twelvePx,
        fivePx,
        twelvePx,
        showLastRead ? oneHundredFortyPx : oneHundredPx,
      ),
      itemCount: juzList.length,
      cacheExtent: 300,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      itemBuilder: (context, index) {
        final juz = juzList[index];
        final isExpanded = expandedJuzIds.contains(juz.juzNumber);

        return Padding(
          padding: const EdgeInsets.only(bottom: tenPx),
          child: ExpandableJuzCard(
            juz: juz,
            isExpanded: isExpanded,
            onTap: () => onToggleExpansion(juz.juzNumber),
            onReturnFromDetails: onReturnFromDetails,
          ),
        );
      },
    );
  }
}
