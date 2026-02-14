import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/shared/external_libs/bottom_sheet_header.dart';

class FlexiBottomSheet extends StatefulWidget {
  final List<Widget>? children;
  final Widget? child;
  final String? title;
  final TextStyle? titleStyle;
  final double? height;
  final double? maxHeight;
  final double? minHeight;
  final bool isDismissible;
  final bool enableDrag;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final Widget? titleWidget;
  final bool useDynamicHeight;

  const FlexiBottomSheet({
    super.key,
    this.children,
    this.child,
    this.title,
    this.titleStyle,
    this.height,
    this.maxHeight,
    this.minHeight,
    this.isDismissible = true,
    this.enableDrag = true,
    this.backgroundColor,
    this.borderRadius,
    this.titleWidget,
    this.useDynamicHeight = false,
  }) : assert(
         children != null || child != null,
         'Either children or child must be provided',
       );

  @override
  State<FlexiBottomSheet> createState() => _FlexiBottomSheetState();

  static Future<T?> show<T>({
    required BuildContext context,
    List<Widget>? children,
    Widget? child,
    String? title,
    TextStyle? titleStyle,
    double? height,
    double? maxHeight,
    double? minHeight,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
    BorderRadius? borderRadius,
    Widget? titleWidget,
    bool isScrollControlled = true,
    bool useDynamicHeight = false,
  }) {
    assert(
      children != null || child != null,
      'Either children or child must be provided',
    );

    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
      backgroundColor: AppColor.transparent,
      useSafeArea: false,
      builder: (ctx) => FlexiBottomSheet(
        title: title,
        titleStyle: titleStyle,
        height: height,
        maxHeight: maxHeight,
        minHeight: minHeight,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        titleWidget: titleWidget,
        useDynamicHeight: useDynamicHeight,
        children: children,
        child: child,
      ),
    );
  }
}

class _FlexiBottomSheetState extends State<FlexiBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    Widget contentWidget =
        widget.child ??
        SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.children!,
          ),
        );

    if (widget.useDynamicHeight) {
      return ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: widget.minHeight ?? 100,
          maxHeight: widget.maxHeight ?? screenHeight * 0.9,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color:
                widget.backgroundColor ??
                Theme.of(context).scaffoldBackgroundColor,
            borderRadius:
                widget.borderRadius ??
                const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewPadding.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.title != null || widget.titleWidget != null)
                widget.titleWidget ??
                    BottomSheetHeader(
                      title: widget.title!,
                      titleStyle: widget.titleStyle,
                    ),
              Flexible(child: contentWidget),
            ],
          ),
        ),
      );
    } else {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color:
              widget.backgroundColor ??
              Theme.of(context).scaffoldBackgroundColor,
          borderRadius:
              widget.borderRadius ??
              const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewPadding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.title != null || widget.titleWidget != null)
              widget.titleWidget ??
                  BottomSheetHeader(
                    title: widget.title!,
                    titleStyle: widget.titleStyle,
                  ),
            Expanded(child: contentWidget),
          ],
        ),
      );
    }
  }
}
