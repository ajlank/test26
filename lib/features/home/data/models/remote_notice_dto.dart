class RemoteNoticeDto {
  RemoteNoticeDto({
    this.additionalButton,
    this.otherContacts,
    this.paymentBank,
    this.paymentMobile,
    this.platform,
    this.post,
    this.publish,
    this.socialMedia,
  });

  factory RemoteNoticeDto.fromJson(Map<String, dynamic> json) {
    return RemoteNoticeDto(
      additionalButton:
          json.containsKey('additional_button') &&
              json['additional_button'] is Map<String, dynamic>
          ? AdditionalButtonDto.fromJson(
              json['additional_button'] as Map<String, dynamic>,
            )
          : null,
      otherContacts:
          json.containsKey('other_contacts') &&
              json['other_contacts'] is Map<String, dynamic>
          ? OtherContactsDto.fromJson(
              json['other_contacts'] as Map<String, dynamic>,
            )
          : null,
      paymentBank:
          json.containsKey('payment_bank') &&
              json['payment_bank'] is Map<String, dynamic>
          ? PaymentBankDto.fromJson(
              json['payment_bank'] as Map<String, dynamic>,
            )
          : null,
      paymentMobile:
          json.containsKey('payment_mobile') &&
              json['payment_mobile'] is Map<String, dynamic>
          ? PaymentMobileDto.fromJson(
              json['payment_mobile'] as Map<String, dynamic>,
            )
          : null,
      platform:
          json.containsKey('platform') &&
              json['platform'] is Map<String, dynamic>
          ? PlatformDto.fromJson(json['platform'] as Map<String, dynamic>)
          : null,
      post: json.containsKey('post') && json['post'] is Map<String, dynamic>
          ? PostDto.fromJson(json['post'] as Map<String, dynamic>)
          : null,
      // Firebase uses 'settings' key, not 'publish'
      publish:
          json.containsKey('settings') &&
              json['settings'] is Map<String, dynamic>
          ? PublishDto.fromJson(json['settings'] as Map<String, dynamic>)
          : null,
      socialMedia:
          json.containsKey('social_media') &&
              json['social_media'] is Map<String, dynamic>
          ? SocialMediaDto.fromJson(
              json['social_media'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  final AdditionalButtonDto? additionalButton;
  final OtherContactsDto? otherContacts;
  final PaymentBankDto? paymentBank;
  final PaymentMobileDto? paymentMobile;
  final PlatformDto? platform;
  final PostDto? post;
  final PublishDto? publish;
  final SocialMediaDto? socialMedia;
}

class AdditionalButtonDto {
  AdditionalButtonDto({
    this.normalButton,
    this.normalButtonColor,
    this.normalButtonText,
    this.normalButtonIcon,
    this.normalButtonLink,
  });

  factory AdditionalButtonDto.fromJson(Map<String, dynamic> json) {
    return AdditionalButtonDto(
      normalButton: json['normal_button'] as bool?,
      normalButtonColor: json['normal_button_color'] as String?,
      normalButtonText: json['normal_button_text'] as String?,
      normalButtonIcon: json['normal_button_icon'] as String?,
      normalButtonLink: json['normal_button_link'] as String?,
    );
  }

  final bool? normalButton;
  final String? normalButtonColor;
  final String? normalButtonText;
  final String? normalButtonIcon;
  final String? normalButtonLink;
}

class OtherContactsDto {
  OtherContactsDto({this.facebookGroup, this.email, this.facebookPage});

  factory OtherContactsDto.fromJson(Map<String, dynamic> json) {
    return OtherContactsDto(
      facebookGroup: json['facebook_group'] as String?,
      email: json['email'] as String?,
      facebookPage: json['facebook_page'] as String?,
    );
  }

  final String? facebookGroup;
  final String? email;
  final String? facebookPage;
}

class PaymentBankDto {
  PaymentBankDto({
    this.branch,
    this.acName,
    this.acNumber,
    this.bankInfoShow,
    this.bankName,
    this.swiftcode,
    this.routing,
  });

  factory PaymentBankDto.fromJson(Map<String, dynamic> json) {
    return PaymentBankDto(
      branch: json['branch'] as String?,
      acName: json['ac_name'] as String?,
      acNumber: json['ac_number'] as String?,
      bankInfoShow: json['bank_info_show'] as bool?,
      bankName: json['bank_name'] as String?,
      swiftcode: json['swiftcode'] as String?,
      routing: json['routing'] as String?,
    );
  }

  final String? branch;
  final String? acName;
  final String? acNumber;
  final bool? bankInfoShow;
  final String? bankName;
  final String? swiftcode;
  final String? routing;
}

class PaymentMobileDto {
  PaymentMobileDto({
    this.upaySecondary,
    this.bkashSecondary,
    this.nagadPrimary,
    this.nagadSecondary,
    this.rocketSecondary,
    this.upayPrimary,
    this.rocketPrimary,
    this.bkashPrimary,
  });

  factory PaymentMobileDto.fromJson(Map<String, dynamic> json) {
    return PaymentMobileDto(
      upaySecondary: json['upay_secondary'] as String?,
      bkashSecondary: json['bkash_secondary'] as String?,
      nagadPrimary: json['nagad_primary'] as String?,
      nagadSecondary: json['nagad_secondary'] as String?,
      rocketSecondary: json['rocket_secondary'] as String?,
      upayPrimary: json['upay_primary'] as String?,
      rocketPrimary: json['rocket_primary'] as String?,
      bkashPrimary: json['bkash_primary'] as String?,
    );
  }

  final String? upaySecondary;
  final String? bkashSecondary;
  final String? nagadPrimary;
  final String? nagadSecondary;
  final String? rocketSecondary;
  final String? upayPrimary;
  final String? rocketPrimary;
  final String? bkashPrimary;
}

class PlatformDto {
  PlatformDto({this.android, this.ios});

  factory PlatformDto.fromJson(Map<String, dynamic> json) {
    return PlatformDto(
      android: json['android'] as bool?,
      ios: json['ios'] as bool?,
    );
  }

  final bool? android;
  final bool? ios;
}

class PostDto {
  PostDto({
    this.subtitle,
    this.headerImageUrl,
    this.title,
    this.body,
    this.headerText,
    this.posterUrl,
  });

  factory PostDto.fromJson(Map<String, dynamic> json) {
    return PostDto(
      subtitle: json['subtitle'] as String?,
      headerImageUrl: json['header_image_url'] as String?,
      posterUrl: json['poster_url'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      headerText: json['header_text'] as String?,
    );
  }

  final String? subtitle;
  final String? headerImageUrl;
  final String? title;
  final String? body;
  final String? headerText;
  final String? posterUrl;
}

class PublishDto {
  PublishDto({this.id, this.publish, this.debugOnly});

  factory PublishDto.fromJson(Map<String, dynamic> json) {
    return PublishDto(
      id: json['id'] as int?,
      publish: json['publish'] as bool?,
      debugOnly: json['debug_only'] as bool?,
    );
  }

  final int? id;
  final bool? publish;
  final bool? debugOnly;
}

class SocialMediaDto {
  SocialMediaDto({
    this.messengerButtonTitle,
    this.facebookButtonUrl,
    this.telegramButtonUrl,
    this.whatsappButtonTitle,
    this.messengerButtonUrl,
    this.whatsappButtonUrl,
    this.facebookButtonTitle,
    this.telegramButtonTitle,
  });

  factory SocialMediaDto.fromJson(Map<String, dynamic> json) {
    return SocialMediaDto(
      messengerButtonTitle: json['messenger_button_title'] as String?,
      facebookButtonUrl: json['facebook_button_url'] as String?,
      telegramButtonUrl: json['telegram_button_url'] as String?,
      whatsappButtonTitle: json['whatsapp_button_title'] as String?,
      messengerButtonUrl: json['messenger_button_url'] as String?,
      whatsappButtonUrl: json['whatsapp_button_url'] as String?,
      facebookButtonTitle: json['facebook_button_title'] as String?,
      telegramButtonTitle: json['telegram_button_title'] as String?,
    );
  }

  final String? messengerButtonTitle;
  final String? facebookButtonUrl;
  final String? telegramButtonUrl;
  final String? whatsappButtonTitle;
  final String? messengerButtonUrl;
  final String? whatsappButtonUrl;
  final String? facebookButtonTitle;
  final String? telegramButtonTitle;
}
