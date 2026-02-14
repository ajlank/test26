import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/svg_path.dart';

class AssetCacheService {
  AssetCacheService._();

  static final AssetCacheService _instance = AssetCacheService._();
  static AssetCacheService get instance => _instance;

  final Map<String, BytesLoader> _svgLoaderCache = {};
  bool _isInitialized = false;

  static const List<String> _quranDetailsSvgs = [
    SvgPath.imgQuranNumbBg,
    SvgPath.icSetting,
    SvgPath.icLanguage,
    SvgPath.icBook4,
    SvgPath.icPlay,
    SvgPath.icAutoScroll,
    SvgPath.icPaste,
    SvgPath.icBookmarkOutline,
    SvgPath.icBookmarkFill,
    SvgPath.icPin,
    SvgPath.icOutlinePin,
  ];

  static const List<String> _quranDetailsImages = [
    ImagePath.lastReadBgImg,
    ImagePath.imgMeccan,
    ImagePath.imgMedianan,
    ImagePath.imgPageNo,
  ];

  Future<void> initialize() async {
    if (_isInitialized) return;

    await Future.wait([_precacheSvgs()]);

    _isInitialized = true;
  }

  Future<void> precacheImages(BuildContext context) async {
    await Future.wait(
      _quranDetailsImages.map(
        (path) => precacheImage(AssetImage(path), context),
      ),
    );
  }

  Future<void> _precacheSvgs() async {
    for (final path in _quranDetailsSvgs) {
      try {
        final loader = SvgAssetLoader(path);
        await svg.cache.putIfAbsent(
          loader.cacheKey(null),
          () => loader.loadBytes(null),
        );
        _svgLoaderCache[path] = loader;
      } catch (_) {}
    }
  }

  BytesLoader? getSvgLoader(String path) => _svgLoaderCache[path];

  bool isSvgCached(String path) => _svgLoaderCache.containsKey(path);
}
