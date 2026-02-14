import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background approximates what’s visible behind the card
      backgroundColor: AppColors.screenBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Card width is capped so it looks like the screenshot on large
          // screens while remaining responsive on small screens.
          const double maxCardWidth = 420.0;
          final double cardWidth = constraints.maxWidth > maxCardWidth
              ? maxCardWidth
              : constraints.maxWidth - 32;

          return Center(
            child: Align(
              alignment: const Alignment(
                0,
                -0.5,
              ), // pushed a bit towards the top
              child: SizedBox(
                width: cardWidth,
                child: const NotificationBannerCard(),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// COLOR CONSTANTS --------------------------------------------------------
class AppColors {
  // NOTE: These values are carefully approximated from the screenshot.
  // If you need pixel-perfect matching, tweak them with a color picker.

  /// Overall screen background (slightly darker to mimic the dimmed backdrop)
  static const Color screenBackground = Color(0xFFE3E4E7);

  /// Card background
  static const Color cardBackground = Color(0xFFF4F4F5);

  /// Top header strip background (soft green)
  static const Color headerBackground = Color(0xFFE4F6EC);

  /// Title & close icon green
  static const Color headerGreen = Color(0xFF018B55);

  /// Red circular alert indicator
  static const Color alertRed = Color(0xFFFF3B30);

  /// Body text color (dark gray)
  static const Color bodyText = Color(0xFF333333);

  /// Link text color
  static const Color linkGreen = Color(0xFF0FA362);

  /// Card shadow color
  static const Color shadowColor = Color(0x33000000); // 20% black
}

/// TYPOGRAPHY CONSTANTS ---------------------------------------------------
class AppTextStyles {
  /// Header/title text: "আর্থিক সহায়তার আহবান"
  static const TextStyle headerTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.headerGreen,
    height: 1.3,
  );

  /// Body text lines
  static const TextStyle bodyText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.bodyText,
    height: 1.45,
  );

  /// "আরও দেখুন" link
  static const TextStyle linkText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.linkGreen,
    height: 1.45,
  );
}

/// SIZE / SPACING CONSTANTS -----------------------------------------------
class AppDimens {
  static const double cardRadius = 12.0;
  static const double headerHorizontalPadding = 12.0;
  static const double headerVerticalPadding = 8.0;

  static const double bodyHorizontalPadding = 16.0;
  static const double bodyTopPadding = 12.0;
  static const double bodyBottomPadding = 14.0;

  static const double alertIconSize = 12.0;
  static const double alertCircleSize = 18.0;
  static const double headerIconSpacing = 8.0;
  static const double closeIconSize = 16.0;

  static const double bodyLineSpacing = 4.0;
}

/// MAIN CARD WIDGET -------------------------------------------------------
class NotificationBannerCard extends StatelessWidget {
  const NotificationBannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimens.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_NotificationHeader(), _NotificationBody()],
      ),
    );
  }
}

/// HEADER: red alert icon + title + close icon ----------------------------
class _NotificationHeader extends StatelessWidget {
  const _NotificationHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.headerBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimens.cardRadius),
          topRight: Radius.circular(AppDimens.cardRadius),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.headerHorizontalPadding,
        vertical: AppDimens.headerVerticalPadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Red circular alert icon
          Container(
            width: AppDimens.alertCircleSize,
            height: AppDimens.alertCircleSize,
            decoration: const BoxDecoration(
              color: AppColors.alertRed,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.notifications_none,
              size: AppDimens.alertIconSize,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: AppDimens.headerIconSpacing),

          // Title text
          const Expanded(
            child: Text(
              'আর্থিক সহায়তার আহবান',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.headerTitle,
            ),
          ),

          const SizedBox(width: AppDimens.headerIconSpacing),

          // Close "X" icon
          const Icon(
            Icons.close,
            size: AppDimens.closeIconSize,
            color: AppColors.headerGreen,
          ),
        ],
      ),
    );
  }
}

/// BODY: three lines of Bengali text, last line with green link -----------
class _NotificationBody extends StatelessWidget {
  const _NotificationBody();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.bodyHorizontalPadding,
        AppDimens.bodyTopPadding,
        AppDimens.bodyHorizontalPadding,
        AppDimens.bodyBottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'আসসালামু আলাইকুম, সম্মানিত ভাই/বোন,',
            style: AppTextStyles.bodyText,
          ),
          SizedBox(height: AppDimens.bodyLineSpacing),
          Text(
            'দেশের চলমান পরিস্থিতির কারণে আর্থিক সংকটে রয়েছেন',
            style: AppTextStyles.bodyText,
          ),
          SizedBox(height: AppDimens.bodyLineSpacing),
          _LastLineText(),
        ],
      ),
    );
  }
}

/// Last line as RichText so "আরও দেখুন" can be green ----------------------
class _LastLineText extends StatelessWidget {
  const _LastLineText();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: AppTextStyles.bodyText,
        children: [
          TextSpan(text: 'IRD’র সদস্য দী... '),
          TextSpan(text: 'আরও দেখুন', style: AppTextStyles.linkText),
        ],
      ),
    );
  }
}
