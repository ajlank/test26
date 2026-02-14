// import 'package:flutter/material.dart';
// import 'package:one_ummah/core/utils/extensions/extensions.dart';
// import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';
// import 'hadith_list_page.dart';

// class HadithSectionPage extends StatelessWidget {
//   const HadithSectionPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Custom data for sections as requested
//     final List<_SectionData> dummySections = [
//       _SectionData(
//         id: 1,
//         title: 'How the Divine Inspiration started',
//         hadithCount: 1,
//       ),
//       _SectionData(
//         id: 2,
//         title: 'Inspiration is part of Prophethood',
//         hadithCount: 2,
//       ),
//       _SectionData(id: 3, title: 'Superiority of Revelation', hadithCount: 3),
//       _SectionData(
//         id: 4,
//         title: 'The Prophet\'s (pbuh) state during Revelation',
//         hadithCount: 1,
//       ),
//     ];

//     return HadithItemListPage<_SectionData>(
//       title: 'Shahi Bukhari',
//       subTitle:
//           '${dummySections.length.toString().toLocalizedNumber(context)} Sections',
//       items: dummySections,
//       searchHint: 'Search sections',
//       getId: (item) => item.id.toString(),
//       getTitle: (item) => item.title,
//       getSubtitle: (item) =>
//           '${item.hadithCount.toString().toLocalizedNumber(context)} ${context.l10n.hadithCount}',
//       onItemTap: (context, item) =>
//           context.navigatorPush(HadithListPage(sectionTitle: item.title)),
//     );
//   }
// }

// class _SectionData {
//   final int id;
//   final String title;
//   final int hadithCount;

//   const _SectionData({
//     required this.id,
//     required this.title,
//     required this.hadithCount,
//   });
// }
