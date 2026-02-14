// import 'package:flutter/material.dart';
// import 'package:one_ummah/core/config/app_color.dart';
// import 'package:one_ummah/core/services/content_card_builder.dart';
// import 'package:one_ummah/core/static/svg_path.dart';
// import 'package:one_ummah/core/static/ui_const.dart';
// import 'package:one_ummah/core/utils/extensions/extensions.dart';
// import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
// import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
// import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
// import 'package:one_ummah/shared/components/headers/content_section_header.dart';
// import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
// import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
// import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
// import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
// import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
// import 'package:one_ummah/shared/components/settings_items/theme/view_mode_item.dart';
// import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
// import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
// import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
// import 'package:one_ummah/shared/external_libs/draggable_scrollbar_custom_scroll_view.dart';
// import 'package:one_ummah/shared/external_libs/svg_image.dart';
// import 'package:one_ummah/shared/models/content_card_config.dart';

// /// Hadith List Page - Displays a list of hadiths with custom data
// /// Uses BodyWithSlidingPanel, DynamicSettingsDrawer, and CustomAppBar
// class HadithListPage extends StatefulWidget {
//   const HadithListPage({super.key, required this.sectionTitle});

//   final String sectionTitle;

//   @override
//   State<HadithListPage> createState() => _HadithListPageState();
// }

// class _HadithListPageState extends State<HadithListPage> {
//   bool _isSettingsOpen = false;
//   final ScrollController _scrollController = ScrollController();

//   // Custom sample data for hadiths
//   final List<HadithDetailEntity> _sampleHadiths = [
//     HadithDetailEntity(
//       chapterId: 1,
//       sectionId: 1,
//       hadithId: 1,
//       narrator: "Narrated By 'Alqama bin Waqqas Al-Laithi:",
//       content:
//           'I heard \'Umar bin Al-Khattab on the pulpit saying, "I heard Allah\'s Messenger (pbuh) saying, \'The reward of deeds depends upon the intentions and every person will get the reward according to what he has intended.\'"',
//       arabicText:
//           'حَدَّثَنَا حُمَيْدُ بْنُ مَسْعَدَةَ، حَدَّثَنَا حَمَّادُ بْنُ زَيْدٍ، عَنْ ثَابِتٍ، عَنْ أَنَسٍ، قَالَ قَالَ رَسُولُ اللَّهِ صلى الله عليه وسلم ‏ "‏ إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ ‏"‏ ‏.',
//       bookName: 'Sahih Bukhari',
//       bookNameEn: 'Bukhari',
//       colorCode: '#37B086',
//       grade: const HadithGradeEntity(
//         id: 1,
//         nameBn: 'সহীহ হাদিস',
//         nameEn: 'Sahih Hadith',
//         colorHex: '#37B086',
//       ),
//     ),
//     HadithDetailEntity(
//       chapterId: 1,
//       sectionId: 1,
//       hadithId: 2,
//       narrator: "Narrated By 'Aisha:",
//       content:
//           'Al-Harith bin Hisham asked Allah\'s Messenger (pbuh) "O Allah\'s Messenger (pbuh)! How is the Divine Inspiration revealed to you?" Allah\'s Messenger (pbuh) replied, "Sometimes it is (revealed) like the ringing of a bell, this form of Inspiration is the hardest of all and then this state passes off after I have grasped what is inspired."',
//       arabicText:
//           'حَدَّثَنَا عَبْدُ اللَّهِ بْنُ يُوسُفَ، قَالَ أَخْبَرَنَا مَالِكٌ، عَنْ هِشَامِ بْنِ عُرْوَةَ، عَنْ أَبِيهِ، عَنْ عَائِشَةَ أُمِّ الْمُؤْمِنِينَ، أَنَّ الْحَارِثَ بْنَ هِشَامٍ، سَأَلَ رَسُولُ اللَّهِ صلى الله عليه وسلم فَقَالَ يَا رَسُولُ اللَّهِ كَيْفَ يَأْتِيكَ الْوَحْيُ',
//       bookName: 'Sahih Bukhari',
//       bookNameEn: 'Bukhari',
//       colorCode: '#37B086',
//       grade: const HadithGradeEntity(
//         id: 1,
//         nameBn: 'সহীহ হাদিস',
//         nameEn: 'Sahih Hadith',
//         colorHex: '#37B086',
//       ),
//     ),
//     HadithDetailEntity(
//       chapterId: 1,
//       sectionId: 1,
//       hadithId: 3,
//       narrator: "Narrated By 'Aisha:",
//       content:
//           'The commencement of the Divine Inspiration to Allah\'s Messenger (pbuh) was in the form of good dreams which came true like bright day light, and then the love of seclusion was bestowed upon him. He used to go in seclusion in the cave of Hira where he used to worship(Allah alone) continuously for many days before his desire to see his family.',
//       arabicText:
//           'حَدَّثَنَا يَحْيَى بْنُ بُكَيْرٍ، قَالَ حَدَّثَنَا اللَّيْثُ، عَنْ عُقَيْلٍ، عَنِ ابْنِ شِهَابٍ، عَنْ عُرْوَةَ بْنِ الزُّبَيْرِ، عَنْ عَائِشَةَ أُمِّ الْمُؤْمِنِينَ أَنَّهَا قَالَتْ أَوَّلُ مَا بُدِئَ بِهِ رَسُولُ اللَّهِ صلى الله عليه وسلم مِنَ الْوَحْيِ الرُّؤْيَا الصَّالِحَةُ فِي النَّوْمِ',
//       bookName: 'Sahih Bukhari',
//       bookNameEn: 'Bukhari',
//       colorCode: '#37B086',
//       grade: const HadithGradeEntity(
//         id: 1,
//         nameBn: 'সহীহ হাদিস',
//         nameEn: 'Sahih Hadith',
//         colorHex: '#37B086',
//       ),
//     ),
//   ];

//   void _toggleSettings() {
//     setState(() {
//       _isSettingsOpen = !_isSettingsOpen;
//     });
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final statusBarHeight = MediaQuery.of(context).viewPadding.top;

//     return Scaffold(
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: Stack(
//         children: [
//           // Main content with sliding panel for settings
//           Positioned.fill(
//             child: BodyWithSlidingPanel(
//               isOpen: _isSettingsOpen,
//               onClose: _toggleSettings,
//               body: _hadithListBody(context),
//               panel: DynamicSettingsDrawer(
//                 topPadding: 64.0 + tenPx + statusBarHeight,
//                 sections: [
//                   SettingsSection(
//                     title: context.l10n.generalSettings,
//                     icon: SvgPath.icSetting2,
//                     items: const [ShowArabicItem(), ShowTranslationItem()],
//                   ),
//                   SettingsSection(
//                     title: context.l10n.fontSettings,
//                     icon: SvgPath.icFont,
//                     items: const [
//                       ArabicFontSizeItem(),
//                       TranslationFontSizeItem(),
//                       ArabicFontItem(),
//                     ],
//                   ),
//                   SettingsSection(
//                     title: context.l10n.themeSettings,
//                     icon: SvgPath.icAppearance,
//                     items: const [ViewModeItem()],
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Custom AppBar at the top
//           Positioned(
//             top: zeroPx,
//             left: zeroPx,
//             right: zeroPx,
//             child: CustomAppBar(
//               title: 'Sahih Bukhari',
//               subTitle: widget.sectionTitle,
//               centerTitle: true,
//               actions: [
//                 Padding(
//                   padding: const EdgeInsets.only(right: eightPx),
//                   child: IconButton(
//                     icon: SvgImage(
//                       SvgPath.icSettingsDeactive,
//                       color: AppColor.black,
//                     ),
//                     tooltip: 'Settings',
//                     onPressed: _toggleSettings,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Builds the body of the hadith list
//   Widget _hadithListBody(BuildContext context) {
//     final statusBarHeight = MediaQuery.of(context).viewPadding.top;
//     final appBarHeight = 64.0 + statusBarHeight;

//     final scrollView = CustomScrollView(
//       controller: _scrollController,
//       slivers: [
//         // Top spacing to account for the transparent AppBar
//         SliverToBoxAdapter(child: SizedBox(height: appBarHeight + tenPx)),

//         // Content items
//         SliverList(
//           delegate: SliverChildBuilderDelegate((context, index) {
//             final hadith = _sampleHadiths[index];
//             final bool isLast = index == _sampleHadiths.length - 1;

//             return Padding(
//               padding: EdgeInsets.only(bottom: isLast ? zeroPx : tenPx),
//               child: ContentCardBuilder.buildHadithDetailCard(
//                 context: context,
//                 hadith: hadith,
//                 config: ContentCardConfig(
//                   itemId: hadith.hadithId,
//                   showArabic: true,
//                   showTranslation: true,
//                   showNarrator: true,
//                   showTashkeel: true,
//                   arabicFontSize: 24.0,
//                   translationFontSize: 16.0,
//                 ),
//                 actions: ContentCardActions.empty(),
//                 showActions: false,
//               ),
//             );
//           }, childCount: _sampleHadiths.length),
//         ),

//         // Bottom spacing for better visual experience
//         const SliverToBoxAdapter(child: SizedBox(height: fortyPx)),
//       ],
//     );

//     // Using DraggableScrollbar for smooth navigation in long lists
//     return DraggableScrollbarCustomScrollView.arrows(
//       controller: _scrollController,
//       backgroundColor: context.colors.primaryColor,
//       topOffset: appBarHeight + tenPx,
//       child: scrollView,
//     );
//   }
// }
