// import 'package:flutter/material.dart';
// import 'package:one_ummah/core/utils/extensions/extensions.dart';
// import 'package:one_ummah/features/test_hadith_page/hadith_list_page/presentation/pages/hadith_list_page.dart';
// import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';

// class HadithSubCategoryPage extends StatelessWidget {
//   final String categoryName;

//   const HadithSubCategoryPage({super.key, required this.categoryName});

//   @override
//   Widget build(BuildContext context) {
//     // Custom data for sub-categories
//     final List<_SubCategoryData> dummySubCategories = [
//       _SubCategoryData(id: 1, title: 'Articles of Faith', hadithCount: 45),
//       _SubCategoryData(id: 2, title: 'Meaning of Iman', hadithCount: 32),
//       _SubCategoryData(id: 3, title: 'Signs of a Believer', hadithCount: 28),
//       _SubCategoryData(id: 4, title: 'Excellence of Faith', hadithCount: 56),
//       _SubCategoryData(id: 5, title: 'Sweetness of Faith', hadithCount: 15),
//     ];

//     return HadithItemListPage<_SubCategoryData>(
//       title: categoryName,
//       subTitle:
//           '${dummySubCategories.length.toString().toLocalizedNumber(context)} ${context.l10n.subcat}',
//       items: dummySubCategories,
//       searchHint: 'Search sub-categories',
//       getId: (item) => item.id.toString(),
//       getTitle: (item) => item.title,
//       getSubtitle: (item) =>
//           '${item.hadithCount.toString().toLocalizedNumber(context)} ${context.l10n.hadithCount}',
//       onItemTap: (context, item) {
//         // Navigate to HadithListPage upon tapping
//         context.navigatorPush(HadithListPage(sectionTitle: item.title));
//       },
//     );
//   }
// }

// class _SubCategoryData {
//   final int id;
//   final String title;
//   final int hadithCount;

//   const _SubCategoryData({
//     required this.id,
//     required this.title,
//     required this.hadithCount,
//   });
// }
