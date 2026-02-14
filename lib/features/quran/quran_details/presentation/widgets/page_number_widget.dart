import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/image_path.dart';

/// Widget to display Bismillah before Quran verses
///
/// Shows the Bismillah SVG image with primary color
/// Note: Visibility is handled at the list building level
class PageNumberWidget extends StatelessWidget {
  /// The page number to display
  final int pageNumber;

  /// The surah number (kept for compatibility)
  final int? surahNumber;

  const PageNumberWidget({
    super.key,
    required this.pageNumber,
    this.surahNumber,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = isDarkMode
        ? AppColor.primaryColorDark100
        : AppColor.primaryColorLight100;

    return Center(
      child: SvgPicture.asset(
        ImagePath.imgBismillah,
        colorFilter: ColorFilter.mode(primaryColor, BlendMode.srcIn),
        fit: BoxFit.contain,
      ),
    );
  }
}
