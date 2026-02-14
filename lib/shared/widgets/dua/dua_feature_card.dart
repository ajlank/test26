// import 'package:flutter/material.dart';
// import 'package:one_ummah/core/utils/extensions/extensions.dart';

// class DuaFeatureCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final VoidCallback? onTap;

//   const DuaFeatureCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: context.colors.cardBgColor,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: context.colors.primaryColor.withValues(alpha: 0.2),
//             width: 1,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: context.colors.cardShadowColor,
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: context.colors.primaryColor.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Icon(icon, color: context.colors.primaryColor, size: 28),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: context.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: context.colors.titleColor,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     subtitle,
//                     style: context.textTheme.bodyMedium?.copyWith(
//                       color: context.colors.textSecondaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(
//               Icons.arrow_forward_ios_rounded,
//               size: 18,
//               color: context.colors.textSecondaryColor,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
