import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:one_ummah/features/home/data/models/remote_notice_dto.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';

HomeAnnouncementEntity mapDtoToAnnouncement(Map<String, dynamic> map) {
  try {
    final RemoteNoticeDto dto = RemoteNoticeDto.fromJson(map);
    final int id = dto.publish?.id ?? -1;
    final bool shouldPublish = _determineIfShouldPublish(dto);

    return HomeAnnouncementEntity(
      id: id,
      publish: shouldPublish,
      post: _mapPost(dto.post),
      socialMedia: _mapSocialMedia(dto.socialMedia),
      paymentBank: _mapPaymentBank(dto.paymentBank),
      paymentMobile: _mapPaymentMobile(dto.paymentMobile),
      additionalButton: _mapAdditionalButton(dto.additionalButton),
      otherContacts: _mapOtherContacts(dto.otherContacts),
    );
  } catch (e) {
    return HomeAnnouncementEntity.empty();
  }
}

bool _determineIfShouldPublish(RemoteNoticeDto dto) {
  final bool debugOnly = (dto.publish?.debugOnly ?? false) && kDebugMode;
  if (debugOnly) return true;

  final bool shouldPublish = dto.publish?.publish ?? false;
  if (!shouldPublish) return false;

  final bool shouldPublishInCurrentPlatform = Platform.isAndroid
      ? (dto.platform?.android ?? false)
      : (dto.platform?.ios ?? false);

  return shouldPublish && shouldPublishInCurrentPlatform;
}

AnnouncementPost _mapPost(PostDto? dto) {
  if (dto == null) return AnnouncementPost.empty();
  return AnnouncementPost(
    title: dto.title ?? '',
    subtitle: dto.subtitle ?? '',
    body: dto.body ?? '',
    headerImageUrl: dto.headerImageUrl ?? '',
    posterUrl: dto.posterUrl ?? '',
  );
}

AnnouncementSocialMedia _mapSocialMedia(SocialMediaDto? dto) {
  if (dto == null) return AnnouncementSocialMedia.empty();
  return AnnouncementSocialMedia(
    messengerButtonTitle: dto.messengerButtonTitle ?? '',
    messengerButtonUrl: dto.messengerButtonUrl ?? '',
    telegramButtonTitle: dto.telegramButtonTitle ?? '',
    telegramButtonUrl: dto.telegramButtonUrl ?? '',
    whatsappButtonTitle: dto.whatsappButtonTitle ?? '',
    whatsappButtonUrl: dto.whatsappButtonUrl ?? '',
    facebookButtonTitle: dto.facebookButtonTitle ?? '',
    facebookButtonUrl: dto.facebookButtonUrl ?? '',
  );
}

AnnouncementPaymentBank _mapPaymentBank(PaymentBankDto? dto) {
  if (dto == null) return AnnouncementPaymentBank.empty();
  return AnnouncementPaymentBank(
    accountName: dto.acName ?? '',
    accountNumber: dto.acNumber ?? '',
    bankName: dto.bankName ?? '',
    bankBranch: dto.branch ?? '',
    routingNumber: dto.routing ?? '',
    swiftCode: dto.swiftcode ?? '',
    showBankInfo: dto.bankInfoShow ?? false,
  );
}

AnnouncementPaymentMobile _mapPaymentMobile(PaymentMobileDto? dto) {
  if (dto == null) return AnnouncementPaymentMobile.empty();
  return AnnouncementPaymentMobile(
    bKashPrimary: dto.bkashPrimary ?? '',
    bKashSecondary: dto.bkashSecondary ?? '',
    rocketPrimary: dto.rocketPrimary ?? '',
    rocketSecondary: dto.rocketSecondary ?? '',
    nagadPrimary: dto.nagadPrimary ?? '',
    nagadSecondary: dto.nagadSecondary ?? '',
    uPayPrimary: dto.upayPrimary ?? '',
    uPaySecondary: dto.upaySecondary ?? '',
  );
}

AnnouncementAdditionalButton _mapAdditionalButton(AdditionalButtonDto? dto) {
  if (dto == null) return AnnouncementAdditionalButton.empty();
  return AnnouncementAdditionalButton(
    showButton: dto.normalButton ?? false,
    buttonText: dto.normalButtonText ?? '',
    buttonUrl: dto.normalButtonLink ?? '',
    buttonIconUrl: dto.normalButtonIcon ?? '',
    buttonColor: _getColorFromHex(dto.normalButtonColor),
  );
}

AnnouncementOtherContacts _mapOtherContacts(OtherContactsDto? dto) {
  if (dto == null) return AnnouncementOtherContacts.empty();
  return AnnouncementOtherContacts(
    email: dto.email ?? '',
    facebookGroupUrl: dto.facebookGroup ?? '',
    facebookPageUrl: dto.facebookPage ?? '',
  );
}

Color _getColorFromHex(String? hexColor) {
  if (hexColor == null || hexColor.isEmpty) {
    return const Color(0xFF000000);
  }
  try {
    String hex = hexColor.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse(hex, radix: 16));
  } catch (e) {
    return const Color(0xFF000000);
  }
}
