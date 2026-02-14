enum QuranDisplayMode {
  surah,
  juz,
  page,
  hizb;

  int get totalCount {
    switch (this) {
      case QuranDisplayMode.surah:
        return 114;
      case QuranDisplayMode.juz:
        return 30;
      case QuranDisplayMode.page:
        return 604;
      case QuranDisplayMode.hizb:
        return 240;
    }
  }
}
