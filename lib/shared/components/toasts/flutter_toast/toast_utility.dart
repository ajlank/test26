import 'package:one_ummah/core/utils/number_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'custom_toast.dart';
import 'package:one_ummah/shared/external_libs/throttle_service.dart';

class ToastUtility {
  static OverlayEntry? _currentToast;

  static void showCustomToast({
    required String message,
    Duration duration = const Duration(seconds: 3),
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    double fontSize = 16.0,
    double xOffset = 0.0,
    double yOffset = 50.0,
  }) {
    Throttle.throttle(
      'toastUtility',
      Duration(milliseconds: duration.inMilliseconds + 700),
      () {
        final BuildContext? overlayContext = Get.overlayContext ?? Get.context;

        if (overlayContext == null) {
          return;
        }

        final OverlayState overlayState = Overlay.of(
          overlayContext,
          rootOverlay: true,
        );

        _currentToast?.remove();

        final OverlayEntry newToast = OverlayEntry(
          builder: (BuildContext context) {
            return IgnorePointer(
              child: Stack(
                children: <Widget>[
                  CustomToast(
                    message: message,
                    duration: duration,
                    xOffset: xOffset,
                    yOffset: yOffset,
                  ),
                ],
              ),
            );
          },
        );

        overlayState.insert(newToast);
        _currentToast = newToast;

        Future.delayed(duration + 700.inMilliseconds, () {
          if (newToast.mounted) {
            newToast.remove();
          }
          if (_currentToast == newToast) {
            _currentToast = null;
          }
        });
      },
    );
  }

  static void dispose() {
    Throttle.cancel('toastUtility');
    _currentToast?.remove();
    _currentToast = null;
  }
}
