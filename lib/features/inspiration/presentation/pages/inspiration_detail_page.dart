import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_item.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class InspirationDetailPage extends StatelessWidget {
  final InspirationItem item;

  const InspirationDetailPage({
    super.key,
    required this.item,
  });

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            width: screenSize.width,
            height: screenSize.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: item.gradientColors,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          // Optional: Image background if available
          if (item.imagePath != null)
            Positioned.fill(
              child: Image.asset(
                item.imagePath!,
                fit: BoxFit.cover,
              ),
            ),
          // Overlay gradient for readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.2),
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.3),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          // Safe area content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: _buildContent(context),
                ),
                _buildBottomActions(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: twelvePx,
      ),
      child: Row(
        children: [
          // App icon and info
          Container(
            width: fortyPx,
            height: fortyPx,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(eightPx),
            ),
            child: Center(
              child: SvgImage(
                SvgPath.icQuran,
                width: twentyFourPx,
                height: twentyFourPx,
              ),
            ),
          ),
          gapW12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.sourceType ?? 'Inspiration',
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppColor.white,
                  ),
                ),
                Text(
                  _getFormattedDate(),
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    color: AppColor.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          // Close button
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: thirtyTwoPx,
              height: thirtyTwoPx,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.white.withValues(alpha: 0.2),
              ),
              child: Icon(
                Icons.close,
                color: AppColor.white,
                size: twentyPx,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: twentyFourPx),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Title label
            Text(
              item.title,
              style: TextStyle(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w400,
                color: AppColor.white.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
            gapH8,
            // Source reference
            Text(
              item.sourceReference ?? item.source,
              style: TextStyle(
                fontSize: context.headlineLargeFontSize,
                fontWeight: FontWeight.w700,
                color: AppColor.white,
              ),
              textAlign: TextAlign.center,
            ),
            gapH24,
            // Content
            Text(
              item.content,
              style: TextStyle(
                fontSize: context.titleLargeFontSize,
                fontWeight: FontWeight.w500,
                color: AppColor.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: fortyEightPx,
        vertical: twentyFourPx,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildActionButton(
            context,
            icon: Icons.favorite_border,
            count: _formatNumber(item.likes),
            onTap: () {
              // TODO: Implement like functionality
            },
          ),
          _buildActionButton(
            context,
            icon: Icons.share_outlined,
            count: _formatNumber(item.shares),
            onTap: () {
              // TODO: Implement share functionality
            },
          ),
          _buildActionButton(
            context,
            icon: Icons.repeat,
            count: _formatNumber(item.reposts),
            onTap: () {
              // TODO: Implement repost functionality
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String count,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppColor.white,
            size: twentyEightPx,
          ),
          gapH4,
          Text(
            count,
            style: TextStyle(
              fontSize: context.labelSmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.white,
            ),
          ),
        ],
      ),
    );
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final day = now.day;
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final month = months[now.month - 1];
    final year = now.year;
    final hour = now.hour;
    final minute = now.minute.toString().padLeft(2, '0');

    return '$day $month $year • $hour:$minute';
  }
}
