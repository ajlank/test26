import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';
import 'package:url_launcher/url_launcher.dart';

class AnnouncementDialog extends StatelessWidget {
  const AnnouncementDialog({super.key, required this.announcement});

  final HomeAnnouncementEntity announcement;

  static Future<bool?> show({
    required BuildContext context,
    required HomeAnnouncementEntity announcement,
  }) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => AnnouncementDialog(announcement: announcement),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AnnouncementPost post = announcement.post;
    final AnnouncementPaymentMobile paymentMobile = announcement.paymentMobile;
    final AnnouncementPaymentBank paymentBank = announcement.paymentBank;
    final AnnouncementOtherContacts otherContacts = announcement.otherContacts;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return SafeArea(
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twentyFourPx,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(twentyPx),
        ),
        backgroundColor: AppColor.white,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(twentyPx),
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: post.posterUrl.isNotEmpty
                          ? Container(
                              width: screenWidth,
                              height: 400,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(post.posterUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header Image
                                if (post.headerImageUrl.isNotEmpty)
                                  Image.network(
                                    post.headerImageUrl,
                                    width: double.infinity,
                                    height: 160,
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }
                                          return Container(
                                            height: 160,
                                            color: AppColor.primaryColorLight10,
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                color:
                                                    AppColor.homeAppBarBgColor,
                                                strokeWidth: 2,
                                              ),
                                            ),
                                          );
                                        },
                                    errorBuilder:
                                        (
                                          BuildContext context,
                                          Object error,
                                          StackTrace? stackTrace,
                                        ) => const SizedBox.shrink(),
                                  ),

                                // Title with red dot
                                Padding(
                                  padding: EdgeInsets.all(sixteenPx),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          post.title,
                                          style: TextStyle(
                                            fontSize:
                                                context.headlineMediumFontSize,
                                            fontWeight: FontWeight.w700,
                                            color:
                                                AppColor.textPrimaryColorLight,
                                            height: 1.3,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Body text
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: twelvePx,
                                  ),
                                  child: Text(
                                    post.body.replaceAll('\\n', '\n\n'),
                                    style: TextStyle(
                                      fontSize: context.bodyMediumFontSize,
                                      fontWeight: FontWeight.w400,
                                      color: AppColor.textPrimaryColorLight,
                                      height: 1.7,
                                    ),
                                  ),
                                ),

                                gapH16,

                                // Payment Options Section
                                if (_hasMobilePaymentInfo(paymentMobile))
                                  _buildPaymentOptionsSection(
                                    context,
                                    paymentMobile,
                                  ),

                                // Bank Transfer Section
                                if (paymentBank.showBankInfo)
                                  _buildBankTransferSection(
                                    context,
                                    paymentBank,
                                  ),

                                // Contact Us Section
                                if (_hasContactInfo(otherContacts))
                                  _buildContactUsSection(
                                    context,
                                    otherContacts,
                                  ),

                                // Follow Us Section
                                if (_hasSocialMedia(
                                  announcement.socialMedia,
                                  otherContacts,
                                ))
                                  _buildFollowUsSection(
                                    context,
                                    otherContacts,
                                    announcement.socialMedia,
                                  ),

                                // Close Button
                                Padding(
                                  padding: EdgeInsets.all(sixteenPx),
                                  child: Center(
                                    child: TextButton(
                                      onPressed: () =>
                                          Navigator.of(context).pop(true),
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: thirtyTwoPx,
                                          vertical: eightPx,
                                        ),
                                      ),
                                      child: Text(
                                        'Close',
                                        style: TextStyle(
                                          fontSize: context.bodyMediumFontSize,
                                          fontWeight: FontWeight.w500,
                                          color:
                                              AppColor.textSecondaryColorLight,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
              // Close X button on header
              Positioned(
                top: eightPx,
                right: eightPx,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(true),
                  child: Container(
                    padding: EdgeInsets.all(sixPx),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: twentyPx,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _hasMobilePaymentInfo(AnnouncementPaymentMobile mobile) {
    return mobile.bKashPrimary.isNotEmpty ||
        mobile.bKashSecondary.isNotEmpty ||
        mobile.nagadPrimary.isNotEmpty ||
        mobile.nagadSecondary.isNotEmpty ||
        mobile.rocketPrimary.isNotEmpty ||
        mobile.rocketSecondary.isNotEmpty ||
        mobile.uPayPrimary.isNotEmpty ||
        mobile.uPaySecondary.isNotEmpty;
  }

  bool _hasContactInfo(AnnouncementOtherContacts contacts) {
    return contacts.email.isNotEmpty || contacts.facebookPageUrl.isNotEmpty;
  }

  bool _hasSocialMedia(
    AnnouncementSocialMedia social,
    AnnouncementOtherContacts contacts,
  ) {
    return social.messengerButtonUrl.isNotEmpty ||
        social.telegramButtonUrl.isNotEmpty ||
        social.whatsappButtonUrl.isNotEmpty ||
        contacts.facebookPageUrl.isNotEmpty ||
        contacts.facebookGroupUrl.isNotEmpty;
  }

  Widget _buildPaymentOptionsSection(
    BuildContext context,
    AnnouncementPaymentMobile mobile,
  ) {
    final List<Widget> tiles = [];

    // bKash
    if (mobile.bKashPrimary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _BkashIcon(),
          number: mobile.bKashPrimary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.bKashPrimary, 'bKash number'),
        ),
      );
    }
    if (mobile.bKashSecondary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _BkashIcon(),
          number: mobile.bKashSecondary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.bKashSecondary, 'bKash number'),
        ),
      );
    }

    // Nagad
    if (mobile.nagadPrimary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _NagadIcon(),
          number: mobile.nagadPrimary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.nagadPrimary, 'Nagad number'),
        ),
      );
    }
    if (mobile.nagadSecondary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _NagadIcon(),
          number: mobile.nagadSecondary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.nagadSecondary, 'Nagad number'),
        ),
      );
    }

    // Rocket
    if (mobile.rocketPrimary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _RocketIcon(),
          number: mobile.rocketPrimary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.rocketPrimary, 'Rocket number'),
        ),
      );
    }
    if (mobile.rocketSecondary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _RocketIcon(),
          number: mobile.rocketSecondary,
          accountType: 'Personal',
          onCopy: () => _copyToClipboard(
            context,
            mobile.rocketSecondary,
            'Rocket number',
          ),
        ),
      );
    }

    // uPay
    if (mobile.uPayPrimary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _UpayIcon(),
          number: mobile.uPayPrimary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.uPayPrimary, 'uPay number'),
        ),
      );
    }
    if (mobile.uPaySecondary.isNotEmpty) {
      tiles.add(
        _PaymentTile(
          icon: _UpayIcon(),
          number: mobile.uPaySecondary,
          accountType: 'Personal',
          onCopy: () =>
              _copyToClipboard(context, mobile.uPaySecondary, 'uPay number'),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Options',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapH12,
          ...tiles,
        ],
      ),
    );
  }

  Widget _buildBankTransferSection(
    BuildContext context,
    AnnouncementPaymentBank bank,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH16,
          Text(
            'Bank Transfer',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapH12,
          // Bank info card with gray background
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(sixteenPx),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(twelvePx),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'Bank Information',
                    style: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textPrimaryColorLight,
                    ),
                  ),
                ),
                gapH16,
                _BankInfoRow(label: 'Bank Name:', value: bank.bankName),
                gapH8,
                _BankInfoRow(label: 'Account Name:', value: bank.accountName),
                gapH8,
                _BankInfoRow(
                  label: 'Account Number:',
                  value: bank.accountNumber,
                ),
                gapH8,
                _BankInfoRow(label: 'Branch:', value: bank.bankBranch),
                gapH8,
                _BankInfoRow(label: 'Routing:', value: bank.routingNumber),
                gapH12,
                // Copy All button
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => _copyToClipboard(
                      context,
                      'Bank Name: ${bank.bankName}\nAccount Name: ${bank.accountName}\nAccount Number: ${bank.accountNumber}\nBranch: ${bank.bankBranch}\nRouting: ${bank.routingNumber}',
                      'Bank info',
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.copy_outlined,
                          size: sixteenPx,
                          color: AppColor.textSecondaryColorLight,
                        ),
                        gapW4,
                        Text(
                          'Copy All',
                          style: TextStyle(
                            fontSize: context.labelSmallFontSize,
                            fontWeight: FontWeight.w500,
                            color: AppColor.textSecondaryColorLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactUsSection(
    BuildContext context,
    AnnouncementOtherContacts contacts,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH16,
          Text(
            'Contact Us',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapH12,
          // Gmail tile
          if (contacts.email.isNotEmpty)
            _ContactTile(
              icon: _GmailIcon(),
              label: contacts.email,
              onTap: () => _launchUrl('mailto:${contacts.email}'),
            ),
          // Facebook tile
          if (contacts.facebookPageUrl.isNotEmpty)
            _ContactTile(
              icon: _FacebookIcon(),
              label: contacts.facebookPageUrl.length > 30
                  ? '${contacts.facebookPageUrl.substring(0, 30)}...'
                  : contacts.facebookPageUrl,
              onTap: () => _launchUrl(contacts.facebookPageUrl),
            ),
        ],
      ),
    );
  }

  Widget _buildFollowUsSection(
    BuildContext context,
    AnnouncementOtherContacts contacts,
    AnnouncementSocialMedia social,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH16,
          Text(
            'Follow Us',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapH12,
          // Chat with us (Messenger)
          if (social.messengerButtonUrl.isNotEmpty)
            _ActionButton(
              icon: Icons.chat_bubble_outline,
              label: social.messengerButtonTitle.isNotEmpty
                  ? social.messengerButtonTitle
                  : 'Chat with us',
              backgroundColor: AppColor.homeAppBarBgColor,
              textColor: Colors.white,
              onTap: () => _launchUrl(social.messengerButtonUrl),
            ),

          // Facebook
          if (contacts.facebookPageUrl.isNotEmpty)
            _ActionButton(
              icon: Icons.facebook,
              label: 'Facebook',
              backgroundColor: const Color(0xFF1877F2),
              textColor: Colors.white,
              onTap: () => _launchUrl(contacts.facebookPageUrl),
            ),

          // Facebook Group
          if (contacts.facebookGroupUrl.isNotEmpty)
            _ActionButton(
              icon: Icons.group,
              label: 'Join our Facebook Group',
              backgroundColor: const Color(0xFF1877F2),
              textColor: Colors.white,
              onTap: () => _launchUrl(contacts.facebookGroupUrl),
            ),

          // WhatsApp
          if (social.whatsappButtonUrl.isNotEmpty)
            _ActionButton(
              icon: Icons.chat,
              label: social.whatsappButtonTitle.isNotEmpty
                  ? social.whatsappButtonTitle
                  : 'WhatsApp',
              backgroundColor: const Color(0xFF25D366),
              textColor: Colors.white,
              onTap: () => _launchUrl(social.whatsappButtonUrl),
            ),

          // Telegram
          if (social.telegramButtonUrl.isNotEmpty)
            _ActionButton(
              icon: Icons.telegram,
              label: social.telegramButtonTitle.isNotEmpty
                  ? social.telegramButtonTitle
                  : 'Telegram',
              backgroundColor: const Color(0xFF0088CC),
              textColor: Colors.white,
              onTap: () => _launchUrl(social.telegramButtonUrl),
            ),
        ],
      ),
    );
  }

  Future<void> _copyToClipboard(
    BuildContext context,
    String text,
    String label,
  ) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$label copied!'),
          backgroundColor: AppColor.homeAppBarBgColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(eightPx),
          ),
        ),
      );
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

// Payment Tile with primaryColorLight20 background
class _PaymentTile extends StatelessWidget {
  const _PaymentTile({
    required this.icon,
    required this.number,
    required this.accountType,
    required this.onCopy,
  });

  final Widget icon;
  final String number;
  final String accountType;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: eightPx),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
        decoration: BoxDecoration(
          color: AppColor.primaryColorLight20,
          borderRadius: BorderRadius.circular(twelvePx),
        ),
        child: Row(
          children: [
            icon,
            gapW12,
            Expanded(
              child: Text(
                number,
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textPrimaryColorLight,
                ),
              ),
            ),
            GestureDetector(
              onTap: onCopy,
              child: Icon(
                Icons.copy_outlined,
                size: twentyPx,
                color: AppColor.textSecondaryColorLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Bank info row
class _BankInfoRow extends StatelessWidget {
  const _BankInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimaryColorLight,
          ),
        ),
        gapW4,
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w400,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
        ),
      ],
    );
  }
}

// Contact tile with white background and border
class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: eightPx),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: twelvePx,
            vertical: twelvePx,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(twelvePx),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: Row(
            children: [
              icon,
              gapW12,
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w400,
                    color: AppColor.textPrimaryColorLight,
                  ),
                ),
              ),
              Icon(
                Icons.open_in_new,
                size: twentyPx,
                color: AppColor.homeAppBarBgColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Action button for Follow Us section
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: eightPx),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: fourteenPx),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(twentyFourPx),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: twentyPx, color: textColor),
              gapW8,
              Text(
                label,
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Brand icons
class _BkashIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: thirtyTwoPx,
      height: thirtyTwoPx,
      decoration: BoxDecoration(
        color: const Color(0xFFE2136E),
        borderRadius: BorderRadius.circular(eightPx),
      ),
      child: Center(
        child: Text(
          'b',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyLargeFontSize,
          ),
        ),
      ),
    );
  }
}

class _NagadIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: thirtyTwoPx,
      height: thirtyTwoPx,
      decoration: BoxDecoration(
        color: const Color(0xFFFF6A00),
        borderRadius: BorderRadius.circular(eightPx),
      ),
      child: Center(
        child: Text(
          'N',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyLargeFontSize,
          ),
        ),
      ),
    );
  }
}

class _RocketIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: thirtyTwoPx,
      height: thirtyTwoPx,
      decoration: BoxDecoration(
        color: const Color(0xFF8B2FB8),
        borderRadius: BorderRadius.circular(eightPx),
      ),
      child: Center(
        child: Text(
          'R',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyLargeFontSize,
          ),
        ),
      ),
    );
  }
}

class _UpayIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: thirtyTwoPx,
      height: thirtyTwoPx,
      decoration: BoxDecoration(
        color: const Color(0xFF00A884),
        borderRadius: BorderRadius.circular(eightPx),
      ),
      child: Center(
        child: Text(
          'u',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyLargeFontSize,
          ),
        ),
      ),
    );
  }
}

class _GmailIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: twentyFourPx,
      height: twentyFourPx,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(fourPx),
      ),
      child: Center(
        child: Text(
          'M',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyMediumFontSize,
          ),
        ),
      ),
    );
  }
}

class _FacebookIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: twentyFourPx,
      height: twentyFourPx,
      decoration: BoxDecoration(
        color: const Color(0xFF1877F2),
        borderRadius: BorderRadius.circular(fourPx),
      ),
      child: Center(
        child: Text(
          'f',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: context.bodyLargeFontSize,
          ),
        ),
      ),
    );
  }
}
