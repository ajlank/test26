import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/shared/external_libs/bottom_sheet_header.dart';

class DraggableCustomBottomSheet extends StatefulWidget {
  final String title;
  final Widget child;
  final double? initialChildSize;
  final double? minChildSize;
  final double? maxChildSize;
  final bool isDismissible;
  final bool enableDrag;
  final Color? backgroundColor;

  final ThemeData theme;

  const DraggableCustomBottomSheet({
    super.key,
    required this.title,
    required this.child,
    required this.theme,
    this.initialChildSize = 0.65,
    this.minChildSize = 0.2,
    this.maxChildSize = 0.88,
    this.isDismissible = true,
    this.enableDrag = true,
    this.backgroundColor,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    double? initialChildSize = 0.65,
    double? minChildSize = 0.2,
    double? maxChildSize = 0.88,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
  }) async {
    if (!context.mounted) return null;

    return await showModalBottomSheet<T>(
      context: context,
      enableDrag: enableDrag,
      isScrollControlled: true,
      isDismissible: isDismissible,
      shape: const RoundedRectangleBorder(),
      backgroundColor: AppColor.transparent,
      useSafeArea: false,
      builder: (builderContext) => DraggableCustomBottomSheet(
        title: title,
        theme: Theme.of(builderContext),
        initialChildSize: initialChildSize,
        minChildSize: minChildSize,
        maxChildSize: maxChildSize,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        backgroundColor: backgroundColor,
        child: child,
      ),
    );
  }

  @override
  State<DraggableCustomBottomSheet> createState() =>
      _DraggableCustomBottomSheetState();
}

class _DraggableCustomBottomSheetState
    extends State<DraggableCustomBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ModalBarrier(
          color: Colors.transparent,
          dismissible: widget.isDismissible,
          onDismiss: () {
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
        ),
        DraggableScrollableSheet(
          initialChildSize: widget.initialChildSize!,
          minChildSize: widget.minChildSize!,
          maxChildSize: widget.maxChildSize!,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              decoration: BoxDecoration(
                color:
                    widget.backgroundColor ??
                    widget.theme.scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewPadding.bottom,
              ),
              child: Column(
                children: [
                  BottomSheetHeader(title: widget.title),
                  const SizedBox(height: 10),

                  Expanded(child: widget.child),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
