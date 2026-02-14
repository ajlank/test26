import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';

class AllahNameGridCard extends StatelessWidget {
  final AllahNameEntity name;
  final VoidCallback? onTap;

  const AllahNameGridCard({super.key, required this.name, this.onTap});

  @override
  Widget build(BuildContext context) {
    final contextColor = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: contextColor.namesOfAllahCardBgColor,
      borderRadius: BorderRadius.circular(twelvePx),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(twelvePx),
        child: Container(
          padding: const EdgeInsets.all(fourteenPx),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Number badge
              Container(
                width: twentySevenPx,
                height: twentySevenPx,
                decoration: BoxDecoration(
                  color: contextColor.namesOfAllahNumberCircleBgColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    name.id.toString(),
                    style: textTheme.bodySmall?.copyWith(
                      color: contextColor.namesOfAllahNumberTextColor,
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              gapH10,
              // Arabic name
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  name.arabic,
                  style: textTheme.bodyMedium?.copyWith(
                    fontFamily: FontFamily.meQuran,
                    color: contextColor.namesOfAllahNumberTextColor,
                    fontSize: twentyPx,
                    fontWeight: FontWeight.w600,
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
              const Spacer(),
              // Transliteration
              Text(
                name.transliteration,
                style: textTheme.bodyMedium?.copyWith(
                  color: contextColor.namesOfAllahIconColor,
                  fontFamily: FontFamily.poppins,
                  fontSize: fourteenPx,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              gapH2,
              // Meaning
              Text(
                name.meaning,
                style: textTheme.bodySmall?.copyWith(
                  color: contextColor.subTitleColor,
                  fontFamily: FontFamily.poppins,
                  fontSize: elevenPx,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
