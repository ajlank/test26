import 'dart:ui';

import 'package:equatable/equatable.dart';

class HomeAnnouncementEntity extends Equatable {
  const HomeAnnouncementEntity({
    required this.id,
    required this.publish,
    required this.post,
    required this.socialMedia,
    required this.paymentBank,
    required this.paymentMobile,
    required this.additionalButton,
    required this.otherContacts,
  });

  factory HomeAnnouncementEntity.empty() => HomeAnnouncementEntity(
    id: -1,
    publish: false,
    post: AnnouncementPost.empty(),
    socialMedia: AnnouncementSocialMedia.empty(),
    paymentBank: AnnouncementPaymentBank.empty(),
    paymentMobile: AnnouncementPaymentMobile.empty(),
    additionalButton: AnnouncementAdditionalButton.empty(),
    otherContacts: AnnouncementOtherContacts.empty(),
  );

  final int id;
  final bool publish;
  final AnnouncementPost post;
  final AnnouncementSocialMedia socialMedia;
  final AnnouncementPaymentBank paymentBank;
  final AnnouncementPaymentMobile paymentMobile;
  final AnnouncementAdditionalButton additionalButton;
  final AnnouncementOtherContacts otherContacts;

  bool get isEmpty => id < 0 || !publish;
  bool get isNotEmpty => !isEmpty;

  @override
  List<Object?> get props => [
    id,
    publish,
    post,
    socialMedia,
    paymentBank,
    paymentMobile,
    additionalButton,
    otherContacts,
  ];
}

class AnnouncementPost extends Equatable {
  const AnnouncementPost({
    required this.title,
    required this.subtitle,
    required this.body,
    required this.headerImageUrl,
    required this.posterUrl,
  });

  factory AnnouncementPost.empty() => const AnnouncementPost(
    title: '',
    subtitle: '',
    body: '',
    headerImageUrl: '',
    posterUrl: '',
  );

  final String title;
  final String subtitle;
  final String body;
  final String headerImageUrl;
  final String posterUrl;

  @override
  List<Object?> get props => [title, subtitle, body, headerImageUrl, posterUrl];
}

class AnnouncementSocialMedia extends Equatable {
  const AnnouncementSocialMedia({
    required this.facebookButtonTitle,
    required this.facebookButtonUrl,
    required this.messengerButtonTitle,
    required this.messengerButtonUrl,
    required this.telegramButtonTitle,
    required this.telegramButtonUrl,
    required this.whatsappButtonTitle,
    required this.whatsappButtonUrl,
  });

  factory AnnouncementSocialMedia.empty() => const AnnouncementSocialMedia(
    facebookButtonTitle: '',
    facebookButtonUrl: '',
    messengerButtonTitle: '',
    messengerButtonUrl: '',
    telegramButtonTitle: '',
    telegramButtonUrl: '',
    whatsappButtonTitle: '',
    whatsappButtonUrl: '',
  );

  final String facebookButtonTitle;
  final String facebookButtonUrl;
  final String messengerButtonTitle;
  final String messengerButtonUrl;
  final String telegramButtonTitle;
  final String telegramButtonUrl;
  final String whatsappButtonTitle;
  final String whatsappButtonUrl;

  @override
  List<Object?> get props => [
    facebookButtonTitle,
    facebookButtonUrl,
    messengerButtonTitle,
    messengerButtonUrl,
    telegramButtonTitle,
    telegramButtonUrl,
    whatsappButtonTitle,
    whatsappButtonUrl,
  ];
}

class AnnouncementPaymentBank extends Equatable {
  const AnnouncementPaymentBank({
    required this.accountName,
    required this.accountNumber,
    required this.showBankInfo,
    required this.bankName,
    required this.bankBranch,
    required this.routingNumber,
    required this.swiftCode,
  });

  factory AnnouncementPaymentBank.empty() => const AnnouncementPaymentBank(
    accountName: '',
    accountNumber: '',
    showBankInfo: false,
    bankName: '',
    bankBranch: '',
    routingNumber: '',
    swiftCode: '',
  );

  final String accountName;
  final String accountNumber;
  final bool showBankInfo;
  final String bankName;
  final String bankBranch;
  final String routingNumber;
  final String swiftCode;

  @override
  List<Object?> get props => [
    accountName,
    accountNumber,
    showBankInfo,
    bankName,
    bankBranch,
    routingNumber,
    swiftCode,
  ];
}

class AnnouncementPaymentMobile extends Equatable {
  const AnnouncementPaymentMobile({
    required this.bKashPrimary,
    required this.bKashSecondary,
    required this.nagadPrimary,
    required this.nagadSecondary,
    required this.rocketPrimary,
    required this.rocketSecondary,
    required this.uPayPrimary,
    required this.uPaySecondary,
  });

  factory AnnouncementPaymentMobile.empty() => const AnnouncementPaymentMobile(
    bKashPrimary: '',
    bKashSecondary: '',
    nagadPrimary: '',
    nagadSecondary: '',
    rocketPrimary: '',
    rocketSecondary: '',
    uPayPrimary: '',
    uPaySecondary: '',
  );

  final String bKashPrimary;
  final String bKashSecondary;
  final String nagadPrimary;
  final String nagadSecondary;
  final String rocketPrimary;
  final String rocketSecondary;
  final String uPayPrimary;
  final String uPaySecondary;

  @override
  List<Object?> get props => [
    bKashPrimary,
    bKashSecondary,
    nagadPrimary,
    nagadSecondary,
    rocketPrimary,
    rocketSecondary,
    uPayPrimary,
    uPaySecondary,
  ];
}

class AnnouncementAdditionalButton extends Equatable {
  const AnnouncementAdditionalButton({
    required this.showButton,
    required this.buttonColor,
    required this.buttonIconUrl,
    required this.buttonUrl,
    required this.buttonText,
  });

  factory AnnouncementAdditionalButton.empty() =>
      const AnnouncementAdditionalButton(
        showButton: false,
        buttonColor: Color(0xFF000000),
        buttonIconUrl: '',
        buttonUrl: '',
        buttonText: '',
      );

  final bool showButton;
  final Color buttonColor;
  final String buttonIconUrl;
  final String buttonUrl;
  final String buttonText;

  @override
  List<Object?> get props => [
    showButton,
    buttonColor,
    buttonIconUrl,
    buttonUrl,
    buttonText,
  ];
}

class AnnouncementOtherContacts extends Equatable {
  const AnnouncementOtherContacts({
    required this.email,
    required this.facebookGroupUrl,
    required this.facebookPageUrl,
  });

  factory AnnouncementOtherContacts.empty() => const AnnouncementOtherContacts(
    email: '',
    facebookGroupUrl: '',
    facebookPageUrl: '',
  );

  final String email;
  final String facebookGroupUrl;
  final String facebookPageUrl;

  @override
  List<Object?> get props => [email, facebookGroupUrl, facebookPageUrl];
}
