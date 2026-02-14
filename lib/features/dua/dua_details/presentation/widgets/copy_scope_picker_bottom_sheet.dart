import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Bottom sheet for selecting copy scope options
class CopyScopePickerBottomSheet extends StatelessWidget {
  const CopyScopePickerBottomSheet({super.key});

  /// Shows the copy scope picker bottom sheet and returns the selected scope
  static Future<FormattedDuaContentScope?> show(BuildContext context) {
    return FlexiBottomSheet.show<FormattedDuaContentScope>(
      context: context,
      title: context.l10n.copyOptions,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: const CopyScopePickerBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;

    final options = <_CopyScopeOption>[
      _CopyScopeOption(
        label: l10n.copyOnlyArabic,
        scope: FormattedDuaContentScope.arabicOnly,
        iconPath: SvgPath.icCopyArabic,
      ),
      _CopyScopeOption(
        label: l10n.copyOnlyTranslation,
        scope: FormattedDuaContentScope.translationOnly,
        iconPath: SvgPath.icCopyTranslation,
      ),
      _CopyScopeOption(
        label: l10n.copyArabicAndTranslation,
        scope: FormattedDuaContentScope.arabicAndTranslation,
        iconPath: SvgPath.icCopyArabicAndTranslation,
      ),
      _CopyScopeOption(
        label: l10n.copyFull,
        scope: FormattedDuaContentScope.fullCopy,
        iconPath: SvgPath.icCopy,
      ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: options.length,
          separatorBuilder: (context, index) => gapH8,
          padding: const EdgeInsets.only(top: 16),
          itemBuilder: (context, index) {
            final option = options[index];
            return ActionListTile.svg(
              title: option.label,
              iconPath: option.iconPath,
              theme: ActionListTileTheme(
                iconSize: 20,
                iconColor: Theme.of(context).primaryColor,
                textStyle: textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.labelSmallFontSize,
                ),
              ),
              onTap: () => Navigator.of(context).pop(option.scope),
            );
          },
        ),
        gapH18,
      ],
    );
  }
}

class _CopyScopeOption {
  const _CopyScopeOption({
    required this.label,
    required this.scope,
    required this.iconPath,
  });

  final String label;
  final FormattedDuaContentScope scope;
  final String iconPath;
}
