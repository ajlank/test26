import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_screen.dart' show DeviceExt;
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Uniform tab width - 40% of screen width
double get tafsirTabWidth => 40.percentWidth;

/// Custom tab widget for displaying tafsir source tabs
class TafsirTabWidget extends StatelessWidget {
  const TafsirTabWidget({
    super.key,
    required this.source,
    required this.isSelected,
    this.showCloseButton = false,
    this.onClose,
  });

  final TafsirSourceModel source;
  final bool isSelected;
  final bool showCloseButton;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return SizedBox(
      width: tafsirTabWidth,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          gapW20,
          Expanded(
            child: ShaderMask(
              shaderCallback: (Rect bounds) {
                return LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: const [0.0, 0.9, 1.0],
                  colors: [
                    isSelected
                        ? themeColor.primaryColor
                        : themeColor.subTitleColor,
                    isSelected
                        ? themeColor.primaryColor
                        : themeColor.subTitleColor,
                    isSelected
                        ? themeColor.primaryColor.withValues(alpha: 0.0)
                        : themeColor.subTitleColor.withValues(alpha: 0.0),
                  ],
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcIn,
              child: Text(
                source.name,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: thirteenPx,
                  fontWeight: FontWeight.w600,

                  color: isSelected
                      ? themeColor.primaryColor
                      : themeColor.subTitleColor,
                ),
                maxLines: 1,
              ),
            ),
          ),
          // Close button (shown when tab can be removed)
          if (showCloseButton && onClose != null) ...[
            gapW4,
            GestureDetector(
              onTap: onClose,
              child: Container(
                padding: EdgeInsets.all(twoPx),
                decoration: BoxDecoration(
                  color: themeColor.textSecondaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close,
                  size: twelvePx,
                  color: themeColor.textSecondaryColor,
                ),
              ),
            ),
          ],
          gapW10,
          Container(
            height: twentyPx,
            width: 1,
            color: themeColor.subTitleColor.withValues(alpha: 0.1),
          ),
        ],
      ),
    );
  }
}

class AddMoreTabWidget extends StatelessWidget {
  const AddMoreTabWidget({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return SizedBox(
      width: tafsirTabWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: eightPx,
            backgroundColor: themeColor.primaryColor.withValues(alpha: 0.1),
            child: SvgImage(
              SvgPath.icPlus,
              width: fourteenPx,
              color: context.colors.primaryColor,
            ),
          ),
          gapW8,
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              fontSize: thirteenPx,
              fontWeight: FontWeight.w600,
              color: context.colors.subTitleColor,
            ),
          ),
        ],
      ),
    );
  }
}
