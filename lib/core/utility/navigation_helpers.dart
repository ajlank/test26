import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/services/localization_helper.dart';
import 'package:one_ummah/core/static/constants.dart';
import 'package:one_ummah/core/utils/number_utility.dart';
import 'package:one_ummah/core/utils/utility.dart';
import 'package:one_ummah/shared/components/toasts/flutter_toast/toast_utility.dart';
import 'package:one_ummah/shared/external_libs/throttle_service.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showMessage({String? message}) async {
  if (message == null || message.isEmpty) return;

  ToastUtility.showCustomToast(message: message, yOffset: 100.0);
}

/// Cached Android SDK version to avoid repeated async calls
int? _cachedAndroidSdkVersion;

/// Shows a toast message for copy operations.
/// On Android 13+ (API 33+), Android shows its own clipboard toast,
/// so we skip showing our custom toast to avoid duplicate toasts.
Future<void> showCopySuccessMessage({String? message}) async {
  if (message == null || message.isEmpty) return;

  // On Android 13+ (API 33+), the system shows a clipboard toast automatically
  if (Platform.isAndroid) {
    _cachedAndroidSdkVersion ??=
        (await DeviceInfoPlugin().androidInfo).version.sdkInt;

    if (_cachedAndroidSdkVersion! >= 33) {
      return; // Skip showing toast on Android 13+
    }
  }

  ToastUtility.showCustomToast(message: message, yOffset: 100.0);
}

Future<void> ensureSystemUiOverlaysVisible() async {
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );
}

Future<void> copyText({required String text}) async {
  await catchFutureOrVoid(() async {
    if (text.isEmpty) return;
    final ClipboardData clipboardData = ClipboardData(text: text);
    await Clipboard.setData(clipboardData);
  });
}

Future<void> shareText({required String text}) async {
  if (text.isEmpty) return;

  await catchFutureOrVoid(() async {
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } finally {
      await ensureSystemUiOverlaysVisible();
    }
  });
}

Future<void> launchFacebookPage() async {
  const String fbProtocolUrl = 'fb://page/$facebookId';
  await openUrl(url: fbProtocolUrl, fallbackUrl: facebookPageUrl);
}

Future<void> onRatingClicked() async {
  final String ratingUrl = Platform.isIOS ? appStoreUrl : playStoreUrl;
  await openUrl(url: ratingUrl);
}

Future<void> launchFacebookGroup() async {
  const String fbProtocolUrl = 'fb://group/irdofficial';
  await openUrl(url: fbProtocolUrl, fallbackUrl: facebookGroupUrl);
}

Future<void> launchYoutube() async {
  const String channelId = 'UCnVaqAxLkEz9uCqkvJlPK8A';
  final String youtubeProtocolUrl = Platform.isIOS
      ? 'youtube://channel/$channelId'
      : 'https://www.youtube.com/channel/$channelId';
  const String fallbackUrl = 'https://www.youtube.com/channel/$channelId';
  await openUrl(url: youtubeProtocolUrl, fallbackUrl: fallbackUrl);
}

Future<void> launchTwitter() async {
  await launchUrl(Uri.parse(twitterUrl));
}

Future<void> launchLinkedInProfile() async {
  const String companyId = '';
  const String linkedInProtocolUrl = 'linkedin://company/$companyId';
  const String fallbackUrl = 'https://www.linkedin.com/company/$companyId/';
  await openUrl(url: linkedInProtocolUrl, fallbackUrl: fallbackUrl);
}

Future<void> launchMessenger() async {
  const String facebookId = 'irdofficial';
  final String fbProtocolUrl = Platform.isAndroid
      ? 'fb-messenger://user-thread/$facebookId'
      : 'fb-messenger://user/$facebookId';
  await openUrl(url: fbProtocolUrl, fallbackUrl: facebookPageUrl);
}

Future<void> openUrl({required String? url, String fallbackUrl = ''}) async {
  Throttle.throttle('openUrlThrottle', 1.inSeconds, () async {
    await catchFutureOrVoid(() async {
      if (url == null) return;
      if (url.trim().isEmpty) return;

      final Uri? uri = Uri.tryParse(url);
      final Uri? fallbackUri = Uri.tryParse(fallbackUrl);

      final bool validFallbackUri = fallbackUri != null;
      final bool validUri = uri != null;

      final localizationHelper = LocalizationHelper(locate<LanguageService>());
      final String errorMessage = localizationHelper.l10n.failedToOpenUrl;

      await catchFutureOrVoid(
        () async {
          final bool canLaunch =
              validUri && (Platform.isAndroid || await canLaunchUrl(uri));

          if (canLaunch) {
            bool isLaunched = await launchUrl(uri);
            if (isLaunched) return;

            isLaunched = await launchUrl(uri);
            if (isLaunched) return;
          }

          if (!validUri) {
            await showMessage(message: errorMessage);
            return;
          }

          validFallbackUri
              ? await launchUrl(fallbackUri)
              : await showMessage(message: errorMessage);
        },
        onError: (error, stackTrace) async {
          validFallbackUri
              ? await launchUrl(fallbackUri)
              : await showMessage(message: errorMessage);
        },
      );
    });
  });
}
