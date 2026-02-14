import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/svg_path.dart';

class SvgPrecache {
  SvgPrecache._();

  static final List<String> _quranListSvgs = [
    SvgPath.imgQuranNumbBg,
    SvgPath.icMakka,
    SvgPath.icMadina,
  ];

  static Future<void> precacheQuranListSvgs(BuildContext context) async {
    for (final path in _quranListSvgs) {
      final loader = SvgAssetLoader(path);
      await svg.cache.putIfAbsent(
        loader.cacheKey(null),
        () => loader.loadBytes(null),
      );
    }
  }

  static Future<void> precacheAllQuranSvgs(BuildContext context) async {
    final allSvgs = [
      ..._quranListSvgs,
      SvgPath.icSearch,
      SvgPath.icMod,
      SvgPath.iconJump,
      SvgPath.iconDailyDua,
      SvgPath.iconBookmark,
      SvgPath.iconBook,
    ];

    await Future.wait(
      allSvgs.map((path) async {
        final loader = SvgAssetLoader(path);
        await svg.cache.putIfAbsent(
          loader.cacheKey(null),
          () => loader.loadBytes(null),
        );
      }),
    );
  }
}
