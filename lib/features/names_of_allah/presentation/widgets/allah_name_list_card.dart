import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';

class AllahNameListCard extends StatelessWidget {
  final AllahNameEntity name;
  final VoidCallback? onTap;

  const AllahNameListCard({super.key, required this.name, this.onTap});

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: twelvePx),
      child: Material(
        color: contextColor.namesOfAllahCardBgColor,
        borderRadius: BorderRadius.circular(elevenPointFivePx),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(elevenPointFivePx),
          child: Container(
            padding: const EdgeInsets.all(sixteenPx),
            child: Row(
              children: [
                // Number badge
                Container(
                  width: thirtyPx,
                  height: thirtyPx,
                  decoration: BoxDecoration(
                    color: contextColor.namesOfAllahNumberCircleBgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      name.id.toString(),
                      style: textTheme.bodyMedium?.copyWith(
                        color: contextColor.namesOfAllahNumberTextColor,
                        fontFamily: FontFamily.poppins,
                        fontSize: fourteenPx,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                gapW16,
                // Name info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        name.transliteration,
                        style: textTheme.bodyMedium?.copyWith(
                          color: contextColor.namesOfAllahIconColor,
                          fontFamily: FontFamily.poppins,
                          fontSize: sixteenPx,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      gapH4,
                      Text(
                        name.meaning,
                        style: textTheme.bodySmall?.copyWith(
                          color: contextColor.subTitleColor,
                          fontFamily: FontFamily.poppins,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Arabic name
                Padding(
                  padding: const EdgeInsets.only(left: eightPx),
                  child: Text(
                    name.arabic,
                    style: textTheme.bodyMedium?.copyWith(
                      fontFamily: FontFamily.meQuran,
                      color: contextColor.namesOfAllahNumberTextColor,
                      fontSize: twentyTwoPx,
                      fontWeight: FontWeight.w600,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
