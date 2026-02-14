// import 'package:flutter/material.dart';
// import 'package:one_ummah/core/static/svg_path.dart';
// import 'package:one_ummah/core/static/ui_const.dart';
// import 'package:one_ummah/core/utils/adaptive_text_size.dart';
// import 'package:one_ummah/core/utils/extensions/extensions.dart';
// import 'package:one_ummah/features/test_dua_page/test_dua_subcategory_page/presentation/pages/test_dua_sub_category_page.dart';
// import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
// import 'package:one_ummah/shared/components/cards/promo_banner_card/promo_banner_card.dart';
// import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';
// import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';
// import 'package:one_ummah/shared/components/tabs/sticky_tab_bar_delegate.dart';
// import 'package:one_ummah/shared/external_libs/svg_image.dart';

// import 'package:one_ummah/features/test_dua_page/test_ruqyah_sub_category_page.dart';
// import 'package:one_ummah/shared/widgets/dua/quick_action_grid.dart';

// class TestDuaPage extends StatefulWidget {
//   const TestDuaPage({super.key});

//   @override
//   State<TestDuaPage> createState() => _TestDuaPageState();
// }

// class _TestDuaPageState extends State<TestDuaPage>
//     with SingleTickerProviderStateMixin {
//   late final TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final contextColor = context.colors;
//     final theme = Theme.of(context);

//     // Using NestedScrollView to match the scrolling behavior of the actual DuaHomePage
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'Dua & Ruqyah',
//         actions: [
//           SvgImage(SvgPath.icLanguage, color: context.colors.textPrimaryColor),
//         ],
//       ),
//       body: NestedScrollView(
//         headerSliverBuilder: (context, innerBoxIsScrolled) {
//           return [
//             // 1. Header Content (Banner & Grid) in a simple SliverToBoxAdapter
//             SliverToBoxAdapter(
//               child: Column(
//                 children: [
//                   gapH10,
//                   const Padding(
//                     padding: paddingH12,
//                     child: PromoBannerCard(
//                       title: 'Learn Dua & Ruqyah Daily',
//                       titleFontSize: 20,
//                       subtitle:
//                           'Build a daily habit by reading, listening regularly',
//                       leadingIconPath: SvgPath.iconBook,
//                       trailingIconPath: SvgPath.iconDoubleBook,
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: twelvePx,
//                       right: twelvePx,
//                       top: tenPx,
//                       bottom: fivePx,
//                     ),
//                     child: QuickActionGrid(
//                       cards: [
//                         QuickAccessCardData(
//                           iconPath: SvgPath.iconJump2,
//                           title: 'Dua Info',
//                           onTap: () {},
//                         ),
//                         QuickAccessCardData(
//                           iconPath: SvgPath.iconDaily2,
//                           title: 'Schedule',
//                           onTap: () {},
//                         ),
//                         QuickAccessCardData(
//                           iconPath: SvgPath.iconCollection,
//                           title: 'Bookmark',
//                           onTap: () {},
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // 2. Sticky Tab Bar using your requested Delegate
//             SliverPersistentHeader(
//               pinned: true,
//               delegate: StickyTabBarDelegate(
//                 backgroundColor: theme.scaffoldBackgroundColor,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: twelvePx,
//                   vertical: fivePx,
//                 ),
//                 child: CustomTabBar(
//                   tabController: _tabController,
//                   backgroundColor: contextColor.cardBgColor,
//                   border: Border.all(color: contextColor.primaryColor10),
//                   unselectedLabelColor: contextColor.textPrimaryColor,
//                   selectedColor: contextColor.primaryColor10,
//                   labelColor: contextColor.primaryColor,
//                   selectedFontSize: context.titleMediumFontSize,
//                   selectedFontWeight: FontWeight.w600,
//                   unselectedFontSize: context.titleMediumFontSize,
//                   unselectedFontWeight: FontWeight.w500,
//                   tabs: const [
//                     Tab(text: 'Dua'),
//                     Tab(text: 'Ruqyah'),
//                   ],
//                 ),
//               ),
//             ),
//           ];
//         },
//         body: TabBarView(
//           controller: _tabController,
//           physics: const NeverScrollableScrollPhysics(),
//           children: const [
//             // Dua Tab Content
//             _DuaList(),
//             // Ruqyah Tab Content
//             _RuqyahList(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _DuaList extends StatelessWidget {
//   const _DuaList();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final contextColor = context.colors;

//     // Sample data matching the screenshot
//     final duaCategories = [
//       _DuaCategory(
//         icon: '🏆',
//         title: "Dua's Importance",
//         subcategories: '7 Subcategories',
//         duaCount: 21,
//       ),
//       _DuaCategory(
//         icon: '🏠',
//         title: "Dua's Excellence",
//         subcategories: '1 Subcategories',
//         duaCount: 13,
//       ),
//       _DuaCategory(
//         icon: '🌙',
//         title: 'Time of Dua',
//         subcategories: '1 Subcategories',
//         duaCount: 29,
//       ),
//       _DuaCategory(
//         icon: '🤲',
//         title: 'Dua Acceptance',
//         subcategories: '1 Subcategories',
//         duaCount: 14,
//       ),
//       _DuaCategory(
//         icon: '⭐',
//         title: 'Morning & Evening',
//         subcategories: '2 Subcategories',
//         duaCount: 45,
//       ),
//     ];

//     return CustomScrollView(
//       slivers: [
//         SliverPadding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: twelvePx,
//             vertical: fifteenPx,
//           ),
//           sliver: SliverList(
//             delegate: SliverChildBuilderDelegate((context, index) {
//               if (index.isOdd) return gapH10;
//               final actualIndex = index ~/ 2;
//               final category = duaCategories[actualIndex];
//               return ContentListTile(
//                 padding: padding12,
//                 borderRadius: 12,
//                 enableRipple: true,
//                 onTap: () {
//                   context.navigatorPush(
//                     TestDuaSubCategoryPage(title: category.title),
//                   );
//                 },

//                 // Leading Section: Emoji Icon
//                 leading: Container(
//                   width: fortyFivePx,
//                   height: fortyFivePx,
//                   decoration: BoxDecoration(
//                     color: contextColor.primaryColor10,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Center(
//                     child: Text(
//                       category.icon,
//                       style: TextStyle(fontSize: twentyFourPx),
//                     ),
//                   ),
//                 ),
//                 leadingGap: twelvePx,

//                 // Title and Subtitle
//                 title: category.title,
//                 subtitle: category.subcategories,
//                 titleStyle: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                   fontSize: context.titleMediumFontSize,
//                 ),
//                 subtitleStyle: theme.textTheme.bodySmall?.copyWith(
//                   color: contextColor.textSecondaryColor,
//                 ),

//                 // Trailing Section: Dua Count
//                 trailing: '${category.duaCount}',
//                 trailingLabel: 'Duas',
//                 trailingStyle: theme.textTheme.titleLarge?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   fontSize: twentyPx,
//                   color: contextColor.textPrimaryColor,
//                 ),
//                 trailingLabelStyle: theme.textTheme.bodySmall?.copyWith(
//                   color: contextColor.textSecondaryColor,
//                   fontSize: twelvePx,
//                 ),
//               );
//             }, childCount: duaCategories.length * 2 - 1),
//           ),
//         ),
//         const SliverToBoxAdapter(child: gapH100),
//       ],
//     );
//   }
// }

// class _DuaCategory {
//   final String icon;
//   final String title;
//   final String subcategories;
//   final int duaCount;

//   _DuaCategory({
//     required this.icon,
//     required this.title,
//     required this.subcategories,
//     required this.duaCount,
//   });
// }

// class _RuqyahList extends StatelessWidget {
//   const _RuqyahList();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final contextColor = context.colors;

//     // Sample data for Ruqyah categories
//     final ruqyahCategories = [
//       _DuaCategory(
//         icon: '📖',
//         title: 'Quranic Ruqyah',
//         subcategories: '5 Subcategories',
//         duaCount: 18,
//       ),
//       _DuaCategory(
//         icon: '🛡️',
//         title: 'Protection Ruqyah',
//         subcategories: '3 Subcategories',
//         duaCount: 12,
//       ),
//       _DuaCategory(
//         icon: '💊',
//         title: 'Healing Ruqyah',
//         subcategories: '4 Subcategories',
//         duaCount: 15,
//       ),
//       _DuaCategory(
//         icon: '🌟',
//         title: 'General Ruqyah',
//         subcategories: '2 Subcategories',
//         duaCount: 10,
//       ),
//     ];

//     return CustomScrollView(
//       slivers: [
//         SliverPadding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: twelvePx,
//             vertical: fifteenPx,
//           ),
//           sliver: SliverList(
//             delegate: SliverChildBuilderDelegate((context, index) {
//               if (index.isOdd) return gapH10;
//               final actualIndex = index ~/ 2;
//               final category = ruqyahCategories[actualIndex];
//               return ContentListTile(
//                 padding: padding12,
//                 borderRadius: 12,
//                 enableRipple: true,
//                 onTap: () {
//                   context.navigatorPush(
//                     TestRuqyahSubCategoryPage(title: category.title),
//                   );
//                 },

//                 // Leading Section: Emoji Icon
//                 leading: Container(
//                   width: fortyFivePx,
//                   height: fortyFivePx,
//                   decoration: BoxDecoration(
//                     color: contextColor.primaryColor10,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Center(
//                     child: Text(
//                       category.icon,
//                       style: context.textTheme.bodySmall?.copyWith(
//                         fontSize: twentyFourPx,
//                       ),
//                     ),
//                   ),
//                 ),
//                 leadingGap: twelvePx,

//                 // Title and Subtitle
//                 title: category.title,
//                 subtitle: category.subcategories,
//                 titleStyle: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w600,
//                   fontSize: context.titleMediumFontSize,
//                 ),
//                 subtitleStyle: theme.textTheme.bodySmall?.copyWith(
//                   color: contextColor.textSecondaryColor,
//                 ),

//                 // Trailing Section: Dua Count
//                 trailing: '${category.duaCount}',
//                 trailingLabel: 'Duas',
//                 trailingStyle: theme.textTheme.titleLarge?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   fontSize: twentyPx,
//                   color: contextColor.textPrimaryColor,
//                 ),
//                 trailingLabelStyle: theme.textTheme.bodySmall?.copyWith(
//                   color: contextColor.textSecondaryColor,
//                   fontSize: twelvePx,
//                 ),
//               );
//             }, childCount: ruqyahCategories.length * 2 - 1),
//           ),
//         ),
//         const SliverToBoxAdapter(child: gapH100),
//       ],
//     );
//   }
// }
