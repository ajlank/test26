class ImagePath {
  ImagePath._();

  static const String _basePath = 'assets/images';
  static const String _iconsBasePath = 'assets/icons';
  static const String _svgBasePath = 'assets/svg';

  static const String lastReadBgImg = '$_basePath/last_read_bg_img.png';

  static const String imgMeccan = '$_basePath/img_meccan.png';
  static const String imgMedianan = '$_basePath/img_medinan.png';

  static const String icHex = '$_iconsBasePath/ic_hex.png';

  static const String imgPageNo = '$_basePath/img_pageNo.png';
  static const String imgBismillah = '$_svgBasePath/img_bismillah.svg';

  ///////////////////        Home Section        ////////////////////////////
  static const String imgHomeBg = '$_basePath/img_home_bg.png';
  static const String imgSupportUs = '$_basePath/img_support_us.png';
  static const String imgHomeDailyDua = '$_basePath/img_home_dailydua.png';

  ///////////////////        Salah Time Images        ////////////////////////////
  static const String salahMosqueBg = '$_basePath/img_salah_time_bg.png';
  static const String imgSalahTrackerBg = '$_basePath/img_salahtracker_bg.png';

  static List<String> get allBackgroundImages => [lastReadBgImg];

  static List<String> get allRevelationTypeImages => [imgMeccan, imgMedianan];
}
