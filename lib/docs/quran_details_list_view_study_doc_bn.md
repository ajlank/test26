# 📚 Quran Details List View - সম্পূর্ণ স্টাডি ডক (বাংলা)

---

## 🗂️ পার্ট ১: ফাইল এবং ফোল্ডার স্ট্রাকচার বিস্তারিত

### 📁 মূল ফাইল লোকেশন
```
lib/features/quran/quran_details/presentation/widgets/quran_details_list_view.dart
```

### 🌳 ফোল্ডার স্ট্রাকচার হায়ারার্কি

```
lib/
└── features/
    └── quran/
        └── quran_details/
            ├── data/                          # ডেটা লেয়ার 💾
            │   ├── mappers/                   # ডেটা ম্যাপিং
            │   ├── repositories/              # ডেটা রিপোজিটরি
            │   └── services/                  # ডেটা সার্ভিস
            │
            ├── domain/                        # ডোমেইন লেয়ার 🎯
            │   ├── entities/                  # এন্টিটি ক্লাস
            │   │   ├── ayah_entity.dart       # আয়াত এন্টিটি
            │   │   ├── word_by_word_entity.dart # শব্দে শব্দে ডেটা
            │   │   └── tajweed_entity.dart    # তাজবীদ ডেটা
            │   ├── enums/                     # এনাম ফাইল
            │   └── helpers/                   # হেল্পার ফাংশন
            │
            └── presentation/                  # প্রেজেন্টেশন লেয়ার 🎨
                ├── pages/                     # পেজ উইজেট
                │   └── quran_details_page.dart
                │
                ├── presenter/                 # প্রেজেন্টার (State Management)
                │   ├── quran_details_presenter.dart
                │   └── quran_details_ui_state.dart
                │
                └── widgets/                   # রিইউজেবল উইজেট 🧩
                    ├── quran_details_list_view.dart  ⭐ (আমাদের মূল ফাইল)
                    ├── quran_details_body.dart
                    ├── word_by_word_ayah_widget.dart
                    ├── page_number_widget.dart
                    ├── bookmark_bottom_sheet.dart
                    ├── pin_bottom_sheet.dart
                    ├── quran_options_bottom_sheet.dart
                    └── word_info_bottom_sheet.dart
```

### 📋 ফাইল স্ট্রাকচার এর উদ্দেশ্য

#### 🎯 **Clean Architecture Pattern ব্যবহার করা হয়েছে:**

1. **Data Layer (ডেটা লেয়ার)** 💾
   - API কল, ডাটাবেস অপারেশন
   - ডেটা ম্যাপিং (JSON থেকে Dart Object)

2. **Domain Layer (ডোমেইন লেয়ার)** 🎯
   - বিজনেস লজিক
   - Entity ক্লাস (Pure Dart, no dependency)
   - Use cases

3. **Presentation Layer (প্রেজেন্টেশন লেয়ার)** 🎨
   - UI উইজেট
   - State Management (Presenter)
   - User Interaction

---

## 🧩 পার্ট ২: উইজেট বিস্তারিত বিবরণ

### 🏗️ মূল উইজেট: QuranDetailsListView

#### 📝 ফাইল লাইন 28-44: ক্লাস ডিক্লেয়ারেশন

```dart
class QuranDetailsListView extends StatefulWidget {
  final QuranDetailsPresenter presenter;
  final QuranDetailsUiState uiState;
  final double bottomPadding;
  final bool isCurrentPage;
  // ...
}
```

**🎓 শিক্ষণীয় বিষয়:**
- এটি একটি **StatefulWidget** কারণ এটার নিজস্ব state আছে
- **presenter**: ডেটা ম্যানেজমেন্ট করে (State Management)
- **uiState**: বর্তমান UI এর স্টেট ধারণ করে
- **bottomPadding**: নিচের প্যাডিং কন্ট্রোল করে
- **isCurrentPage**: বর্তমান পেজ কিনা চেক করে (PageView এর জন্য)

---

### 🎨 পার্ট ২.১: ব্যবহৃত কাস্টম উইজেটসমূহ

#### 1️⃣ **PresentableWidgetBuilder** 🔄 (লাইব্রেরি উইজেট)

**লোকেশন:** `lib/core/base/presentable_widget_builder.dart`

**ব্যবহার (লাইন 61-63):**
```dart
return PresentableWidgetBuilder<SettingsPresenter>(
  presenter: _settingsPresenter,
  builder: () {
    // UI building code...
  },
);
```

**🎓 কী করে:**
- Presenter এর state পরিবর্তন হলে **automatically rebuild** করে
- এটি একটি **reactive programming** pattern
- Flutter এর ValueListenableBuilder এর মত কাজ করে

**🔥 কেন গুরুত্বপূর্ণ:**
- User যখন settings পরিবর্তন করে (font size, word-by-word on/off)
- তখন এই widget automatically update হয়ে যায়
- Manual setState() কল করার দরকার নেই!

---

#### 2️⃣ **ScrollablePositionedList** 📜 (এক্সটার্নাল লাইব্রেরি)

**লোকেশন:** `lib/shared/external_libs/scrollable_positioned_list/`

**ব্যবহার (লাইন 114-222):**
```dart
final listView = ScrollablePositionedList.builder(
  itemScrollController: widget.presenter.itemScrollController,
  itemPositionsListener: widget.presenter.itemPositionsListener,
  initialScrollIndex: widget.isCurrentPage ? (widget.uiState.initialScrollIndex ?? 0) : 0,
  itemCount: widget.uiState.ayahs.length,
  // ...
  itemBuilder: (context, index) {
    // প্রতিটি আয়াত তৈরি করা হয়
  },
);
```

**🎓 কী করে:**
- সাধারণ ListView এর চেয়ে **advanced**
- নির্দিষ্ট index এ **scroll করতে পারে** (jumpToIndex)
- বর্তমান scroll position **track** করতে পারে
- Bookmark থেকে jump করার সময় ব্যবহার হয়

**🔑 গুরুত্বপূর্ণ Properties:**
- `itemScrollController`: Programmatically scroll করার জন্য
- `itemPositionsListener`: কোন item visible আছে তা জানার জন্য
- `initialScrollIndex`: শুরুতে কোন position এ থাকবে
- `minCacheExtent: 600`: Performance optimization

---

#### 3️⃣ **SurahHeaderCard** 🏷️ (কাস্টম উইজেট)

**লোকেশন:** `lib/shared/components/cards/surah_header_card/surah_header_card.dart`

**কল করার পদ্ধতি (লাইন 169-188):**
```dart
if (showSurahHeader && surahForHeader != null) ...[
  SurahHeaderCard(
    key: ValueKey('surah_header_${surahForHeader.serial}_$index'),
    suraNumber: '${surahForHeader.serial}',
    suraName: QuranUtils.getTranslatedSurahName(
      surahNumber: surahForHeader.serial,
      context: context,
    ),
    nameTranslation: QuranUtils.getMeaningOfSurah(
      surah: surahForHeader,
      context: context,
    ),
    noOfAyah: surahForHeader.totalAyah,
    location: QuranUtils.getLocalizedSurahType(
      type: surahForHeader.type,
      context: context,
    ),
    ayahsLabel: context.l10n.ayahs,
  ),
  gapH10,
],
```

**🎓 কী দেখায়:**
- সূরার নাম (আরবি + বাংলা/ইংরেজি)
- সূরার অর্থ
- আয়াত সংখ্যা
- মাক্কি/মাদানি
- সুন্দর background image সহ

**🔥 কখন দেখায়:**
- প্রথম আয়াতে (index == 0)
- অথবা যখন নতুন সূরা শুরু হয় (Juz view তে)

**📍 Conditional Logic (লাইন 139-143):**
```dart
final bool showSurahHeader = widget.uiState.surah != null
    ? index == 0  // Single Surah view তে শুধু প্রথমে
    : index == 0 || widget.uiState.ayahs[index - 1].surahNumber != ayah.surahNumber;
    // Juz view তে প্রতি নতুন সূরায়
```

---

#### 4️⃣ **PageNumberWidget** 🕌 (কাস্টম উইজেট)

**লোকেশন:** `lib/features/quran/quran_details/presentation/widgets/page_number_widget.dart`

**কল করার পদ্ধতি (লাইন 191-197):**
```dart
if (showBismillah) ...[
  PageNumberWidget(
    key: ValueKey('bismillah_${ayah.surahNumber}_$index'),
    pageNumber: ayah.pageNumber,
    surahNumber: ayah.surahNumber,
  ),
  gapH10,
],
```

**🎓 কী দেখায়:**
- **বিসমিল্লাহির রাহমানির রাহীম** (SVG image)
- Primary color দিয়ে colorized

**🔥 কখন দেখায়:**
- সূরা নং 1 (ফাতিহা) এবং সূরা নং 9 (তাওবা) **ছাড়া** অন্য সূরায়
- সূরার শুরুতে

**📍 Conditional Logic (লাইন 149-156):**
```dart
final bool showBismillah = widget.uiState.surah != null
    ? index == 0 && surahForHeader != null &&
      surahForHeader.serial != 1 && surahForHeader.serial != 9
    : index == 0 && ayah.surahNumber != 1 && ayah.surahNumber != 9;
```

---

#### 5️⃣ **_QuranAyahCard** 📖 (প্রাইভেট কাস্টম উইজেট)

**লোকেশন:** একই ফাইলে (লাইন 238-510)

**কল করার পদ্ধতি (লাইন 199-217):**
```dart
_QuranAyahCard(
  key: ValueKey('ayah_${ayah.surahNumber}_${ayah.ayahNumber}'),
  ayah: ayah,
  presenter: widget.presenter,
  isPlayingAyah: isPlayingAyah,
  showWordByWord: showWordByWord,
  showTajweed: showTajweed,
  showTransliteration: showTransliteration,
  horizontalPadding: widget.bottomPadding,
  surahsMap: widget.uiState.surahsMap,
  surahName: widget.uiState.surah?.nameEn,
  arabicFontSize: arabicFontSize,
  arabicFontFamily: arabicFontFamily,
  showArabic: showArabic,
  showTranslation: showTranslation,
  translationFontSize: translationFontSize,
),
```

**🎓 কী করে:**
- প্রতিটি **আয়াত** display করে
- আরবি টেক্সট, অনুবাদ, word-by-word দেখায়
- Options menu (bookmark, pin, share, copy)
- Tafsir page এ navigate করা

**🔥 এটি একটি wrapper widget:**
- আসলে ভিতরে **ContentCard.quran()** ব্যবহার করে
- সব data preparation এবং event handling এখানে হয়

---

#### 6️⃣ **ContentCard.quran** 🎴 (কাস্টম Shared উইজেট)

**লোকেশন:** `lib/shared/widgets/content_card/content_card.dart`

**কল করার পদ্ধতি (লাইন 472-507):**
```dart
return RepaintBoundary(
  child: ContentCard.quran(
    ayahNumber: ayah.ayahNumber,
    arabicText: ayah.arabicText,
    translations: translations,
    note: ayah.isSajdah ? 'This is a verse of prostration (Sajdah)' : null,
    isBookmarked: ayah.isBookmarked,
    bookmarkFolderCount: ayah.bookmarkFolderCount,
    isPinned: ayah.isPinned,
    isSajdah: ayah.isSajdah,
    showArabicText: showArabic,
    showTranslation: showTranslation,
    showNote: ayah.isSajdah,
    showActions: false,
    showOptionsAction: true,
    showWordByWord: showWordByWord && wordByWordWidget != null,
    wordByWordWidget: wordByWordWidget,
    wordByWordData: ayah.wordByWordData,
    showTajweed: showTajweed,
    backgroundColor: resolvedBgColor,
    onCardTap: () => _navigateToTafsir(context),
    onHeaderTrailingPressed: () => _showOptionsBottomSheet(context),
    theme: ContentCardTheme(
      arabicTextStyle: TextStyle(...),
      translationStyle: TextStyle(...),
    ),
  ),
);
```

**🎓 ContentCard.quran কী:**
- এটি একটি **generic content card** widget
- Quran, Hadith, Dua - সব জায়গায় ব্যবহার করা হয়
- **Factory constructor** pattern: `ContentCard.quran()`, `ContentCard.hadith()`

**🔑 গুরুত্বপূর্ণ Properties:**
- `ayahNumber`: আয়াত নম্বর দেখানোর জন্য
- `arabicText`: আরবি টেক্সট
- `translations`: অনুবাদ list (multiple translations support)
- `isBookmarked/isPinned`: Badge দেখানোর জন্য
- `showWordByWord`: word by word mode on/off
- `onCardTap`: Tap করলে Tafsir page এ যায়
- `onHeaderTrailingPressed`: Options menu খোলে

**📱 RepaintBoundary এর ব্যবহার:**
```dart
return RepaintBoundary(
  child: ContentCard.quran(...),
);
```
- **Performance optimization** 🚀
- প্রতিটি ayah card আলাদা আলাদা repaint হয়
- Scroll করার সময় smooth থাকে

---

#### 7️⃣ **WordByWordAyahWidget** 📝 (কাস্টম উইজেট)

**লোকেশন:** `lib/features/quran/quran_details/presentation/widgets/word_by_word_ayah_widget.dart`

**কল করার পদ্ধতি (লাইন 446-461):**
```dart
if (showWordByWord && ayah.wordByWordData.isNotEmpty) {
  wordByWordWidget = WordByWordAyahWidget(
    words: ayah.wordByWordData,
    arabicFontSize: arabicFontSize,
    arabicFontFamily: arabicFontFamily,
    arabicTextColor: context.colors.textPrimaryColor,
    translationTextColor: context.colors.textSecondaryColor,
    showTajweed: showTajweed,
    showTransliteration: showTransliteration,
    onWordTap: (word) => WordInfoBottomSheet.show(
      context: context,
      word: word,
      arabicFontFamily: arabicFontFamily,
      showTajweed: showTajweed,
    ),
  );
}
```

**🎓 কী দেখায়:**
- প্রতিটি **আরবি শব্দ** + তার নিচে **অনুবাদ**
- RTL (Right to Left) layout
- Tajweed color support
- Transliteration (রোমান বাংলা)

**🔥 কখন দেখায়:**
- যখন user settings এ "Word by Word" **enable** করে
- আর data available থাকে

**🎯 Word Tap Event:**
- প্রতিটি word এ tap করলে **WordInfoBottomSheet** খুলে
- Word এর বিস্তারিত তথ্য দেখায়

---

#### 8️⃣ **QuranPositionedScrollBar** 📊 (কাস্টম উইজেট)

**লোকেশন:** `lib/shared/external_libs/quran_positioned_scroll_bar.dart`

**কল করার পদ্ধতি (লাইন 226-230):**
```dart
return QuranPositionedScrollBar(
  listView: listView,
  controller: widget.presenter.itemScrollController,
  showScrollBar: widget.uiState.ayahs.length > 8,
);
```

**🎓 কী করে:**
- Custom scrollbar overlay
- Scroll position দেখায়
- শুধুমাত্র **8টির বেশি আয়াত** থাকলে দেখায়

**🔥 কেন প্রয়োজন:**
- Long list এ navigation সহজ করে
- Visual feedback দেয়

---

### 🎬 পার্ট ২.২: Bottom Sheet উইজেটসমূহ

#### 9️⃣ **QuranOptionsBottomSheet** ⚙️

**কল করার পদ্ধতি (লাইন 289-411):**
```dart
void _showOptionsBottomSheet(BuildContext context) {
  QuranOptionsBottomSheet.show(
    context: context,
    title: '${_getSurahName(context)} : ${context.l10n.ayah} ${ayah.ayahNumber}',
    showPlayOption: false,
    onSeeTafseerTap: () => _navigateToTafsir(context),
    onBookmarkTap: () => BookmarkBottomSheet.show(...),
    onPinTap: () => PinBottomSheet.show(...),
    onCopyFullTap: () { /* Copy logic */ },
    onCopyTranslationTap: () { /* Copy logic */ },
    onCopyArabicTap: () { /* Copy logic */ },
    onShareScreenshotTap: () { /* TODO */ },
    onShareTap: () async { /* Share logic */ },
    onReportTap: () async { /* Report logic */ },
  );
}
```

**🎓 কী দেখায়:**
- See Tafseer 📖
- Bookmark 🔖
- Pin 📌
- Copy (Full/Translation/Arabic) 📋
- Share 📤
- Report ⚠️

**🔑 Static Method Pattern:**
```dart
QuranOptionsBottomSheet.show(...)
```
- Direct context থেকে call করা যায়
- Navigator.push করার দরকার নেই

---

#### 🔟 **BookmarkBottomSheet** 🔖

**কল করার পদ্ধতি (লাইন 296-301):**
```dart
onBookmarkTap: () => BookmarkBottomSheet.show(
  context: context,
  surahNumber: ayah.surahNumber,
  ayahNumber: ayah.ayahNumber,
  onDone: () => presenter.refreshCollectionFlags(),
),
```

**🎓 কী করে:**
- Bookmark folder select/create করা
- Ayah কে bookmark folder এ add করা
- `onDone`: Bookmark badge update করার জন্য

---

#### 1️⃣1️⃣ **PinBottomSheet** 📌

**কল করার পদ্ধতি (লাইন 302-307):**
```dart
onPinTap: () => PinBottomSheet.show(
  context: context,
  surahNumber: ayah.surahNumber,
  ayahNumber: ayah.ayahNumber,
  onDone: () => presenter.refreshCollectionFlags(),
),
```

**🎓 কী করে:**
- Pin folder select/create করা
- Ayah কে pin folder এ add করা
- Quick access এর জন্য

---

#### 1️⃣2️⃣ **WordInfoBottomSheet** 💡

**কল করার পদ্ধতি (লাইন 455-460):**
```dart
onWordTap: (word) => WordInfoBottomSheet.show(
  context: context,
  word: word,
  arabicFontFamily: arabicFontFamily,
  showTajweed: showTajweed,
),
```

**🎓 কী দেখায়:**
- Selected word এর বিস্তারিত তথ্য
- Translation, Transliteration
- Grammatical information (if available)

---

## 🔄 পার্ট ৩: State Management এবং Data Flow

### 🎯 State Management Architecture

#### 🏛️ Presenter Pattern ব্যবহার করা হয়েছে

**তিনটি Main Presenter:**

1️⃣ **SettingsPresenter** ⚙️ (লাইন 47, 55, 61-76)
```dart
late final SettingsPresenter _settingsPresenter;

@override
void initState() {
  _settingsPresenter = locate<SettingsPresenter>();  // Dependency Injection
}

// Usage
return PresentableWidgetBuilder<SettingsPresenter>(
  presenter: _settingsPresenter,
  builder: () {
    final showWordByWord = _settingsPresenter.currentUiState.showWordByWord;
    final showTajweed = _settingsPresenter.currentUiState.showTajweed;
    // ... অন্যান্য settings
  },
);
```

**🎓 কী ম্যানেজ করে:**
- User settings (font size, word-by-word, tajweed)
- Display preferences
- Language settings

---

2️⃣ **AudioPresenter** 🔊 (লাইন 48, 56, 103-110)
```dart
late final AudioPresenter _audioPresenter;

@override
void initState() {
  _audioPresenter = locate<AudioPresenter>();  // Dependency Injection
}

// Usage
return PresentableWidgetBuilder<AudioPresenter>(
  presenter: _audioPresenter,
  builder: () {
    final audioState = _audioPresenter.currentUiState;
    final isAudioActive = audioState.showAudioPlayer &&
        audioState.currentSurahId != null &&
        audioState.currentAyahIndex != null;

    // যে আয়াত play হচ্ছে তার highlight
    final bool isPlayingAyah = isAudioActive &&
        ayah.surahNumber == audioState.currentSurahId &&
        ayah.ayahNumber == audioState.currentAyahIndex;
  },
);
```

**🎓 কী ম্যানেজ করে:**
- Audio playback state
- Currently playing ayah
- Audio player visibility

---

3️⃣ **QuranDetailsPresenter** 📖 (widget.presenter)
```dart
// From parent widget
final QuranDetailsPresenter presenter;

// Usage examples:
widget.presenter.itemScrollController          // Scroll control
widget.presenter.itemPositionsListener          // Position tracking
widget.presenter.refreshWordByWordForCurrentPage()  // Reload data
widget.presenter.refreshCollectionFlags()       // Update badges
```

**🎓 কী ম্যানেজ করে:**
- Ayah list data
- Scroll position
- Word by word data loading
- Bookmark/Pin flags

---

### 🔄 Nested PresentableWidgetBuilder Pattern

**Two levels of reactive builders:**

```dart
PresentableWidgetBuilder<SettingsPresenter>(      // Level 1: Settings
  presenter: _settingsPresenter,
  builder: () {
    return PresentableWidgetBuilder<AudioPresenter>(  // Level 2: Audio
      presenter: _audioPresenter,
      builder: () {
        // Final UI building
        return ScrollablePositionedList.builder(...);
      },
    );
  },
);
```

**🎓 কেন এই Pattern:**
- Settings পরিবর্তন হলে → পুরো list rebuild
- Audio state পরিবর্তন হলে → পুরো list rebuild
- দুটোই independent state management
- খুব efficient reactivity

---

### 📡 Word by Word Data Loading Logic

**Smart Loading (লাইন 81-101):**

```dart
// Language change detection
final bool languageChanged = _lastWordByWordLanguage != null &&
    _lastWordByWordLanguage != wordByWordLanguage;
_lastWordByWordLanguage = wordByWordLanguage;

// Should load check
final bool shouldLoadWordByWordData =
    widget.isCurrentPage && (showWordByWord || showTajweed);

if (!shouldLoadWordByWordData) {
  _requestedWordByWordLoad = false;
} else if (languageChanged || (!_requestedWordByWordLoad &&
    widget.uiState.ayahs.any((a) => a.wordByWordData.isEmpty))) {
  _requestedWordByWordLoad = true;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    widget.presenter.refreshWordByWordForCurrentPage(
      language: wordByWordLanguage,
    );
  });
}
```

**🎓 Loading Logic ব্যাখ্যা:**

1. **Language Change Detection** 🌐
   - Previous language track করে
   - পরিবর্তন হলে reload trigger করে

2. **Conditional Loading** 🔄
   - শুধু current page এ load করে (performance)
   - Word-by-word বা Tajweed enable থাকলে
   - Data empty থাকলে

3. **Post Frame Callback** ⏱️
   - UI build complete হওয়ার পরে data load করে
   - Build time এ error avoid করে
   - `if (!mounted) return;` → Memory leak prevention

4. **Request Tracking** 🎯
   - `_requestedWordByWordLoad` flag দিয়ে duplicate request prevent করে

---

## 🎨 পার্ট ৪: UI Rendering Flow

### 📊 List Building Process

**Step by Step Flow:**

```
QuranDetailsListView Widget
    ↓
PresentableWidgetBuilder<SettingsPresenter> (Settings state listen)
    ↓
PresentableWidgetBuilder<AudioPresenter> (Audio state listen)
    ↓
ScrollablePositionedList.builder (Main list)
    ↓
itemBuilder: (context, index) {
    ↓
    Padding (Item spacing)
        ↓
        Column (Vertical layout)
            ↓
            ├─ if (showSurahHeader) → SurahHeaderCard
            │
            ├─ if (showBismillah) → PageNumberWidget (Bismillah SVG)
            │
            └─ _QuranAyahCard (Main ayah content)
                    ↓
                    RepaintBoundary (Performance optimization)
                        ↓
                        ContentCard.quran (Actual card widget)
                            ↓
                            ├─ Header (Ayah number + badges + options)
                            ├─ WordByWordAyahWidget (if enabled)
                            ├─ Arabic Text (with/without tajweed)
                            ├─ Translation(s)
                            └─ Note (if Sajdah ayah)
}
    ↓
QuranPositionedScrollBar (Scrollbar overlay, if > 8 items)
```

---

### 🎯 Key Features Implementation

#### ✅ **Scroll Position Management**

**Current Page Only Pattern (লাইন 115-123):**
```dart
itemScrollController: widget.isCurrentPage
    ? widget.presenter.itemScrollController
    : null,
itemPositionsListener: widget.isCurrentPage
    ? widget.presenter.itemPositionsListener
    : null,
initialScrollIndex: widget.isCurrentPage
    ? (widget.uiState.initialScrollIndex ?? 0)
    : 0,
```

**🎓 কেন এই Pattern:**
- PageView এ multiple page থাকে
- কিন্তু scroll controller শুধু current page এ attach হয়
- Error prevent: "ScrollController attached to multiple scroll views"

---

#### ✅ **Performance Optimizations**

**1. RepaintBoundary (লাইন 471):**
```dart
return RepaintBoundary(
  child: ContentCard.quran(...),
);
```
- প্রতিটি ayah card isolated repaint boundary
- Scroll performance improve করে

**2. ListView Performance Settings (লাইন 131-134):**
```dart
physics: const ClampingScrollPhysics(),
addRepaintBoundaries: true,
addAutomaticKeepAlives: false,
minCacheExtent: 600,
```

**🎓 ব্যাখ্যা:**
- `ClampingScrollPhysics`: Android-style bounce effect
- `addRepaintBoundaries: true`: Auto repaint boundaries
- `addAutomaticKeepAlives: false`: Memory save (don't keep old items)
- `minCacheExtent: 600`: Viewport এর বাইরে 600px cache রাখে

**3. ValueKey for Widgets (লাইন 170, 193, 201):**
```dart
key: ValueKey('surah_header_${surahForHeader.serial}_$index'),
key: ValueKey('bismillah_${ayah.surahNumber}_$index'),
key: ValueKey('ayah_${ayah.surahNumber}_${ayah.ayahNumber}'),
```
- Flutter কে বলে এই widget unique
- Unnecessary rebuild avoid করে
- Widget tree diff algorithm efficient করে

---

#### ✅ **Conditional Rendering**

**Spread Operator Usage (লাইন 168, 191):**
```dart
children: [
  if (showSurahHeader && surahForHeader != null) ...[
    SurahHeaderCard(...),
    gapH10,
  ],
  if (showBismillah) ...[
    PageNumberWidget(...),
    gapH10,
  ],
  _QuranAyahCard(...),
],
```

**🎓 `...[]` Spread Operator:**
- List এর সব elements একবারে add করে
- Conditional list of widgets add করার সুবিধা
- Cleaner code

---

#### ✅ **Audio Highlight Logic**

**Playing Ayah Detection (লাইন 158-161):**
```dart
final bool isPlayingAyah =
    isAudioActive &&
    ayah.surahNumber == audioState.currentSurahId &&
    ayah.ayahNumber == audioState.currentAyahIndex;
```

**Background Color Change (লাইন 467-469):**
```dart
final Color resolvedBgColor = isPlayingAyah
    ? context.colors.primaryColor1.withValues(alpha: 0.12)
    : context.colors.cardBgColor;
```

**🎓 কী হয়:**
- যে ayah audio play হচ্ছে
- সেটার background color change হয়
- User visually follow করতে পারে

---

## 🔧 পার্ট ৫: Helper Methods এবং Utilities

### 🛠️ Helper Methods (_QuranAyahCard class এ)

#### 1️⃣ **_getSurahName** (লাইন 272-278)
```dart
String _getSurahName(BuildContext context) {
  final surah = surahsMap[ayah.surahNumber];
  if (context.isBengali) {
    return surah?.nameBn ?? surahName ?? 'সূরা ${ayah.surahNumber}';
  }
  return surahName ?? surah?.nameEn ?? 'Surah ${ayah.surahNumber}';
}
```

**🎓 কী করে:**
- Current language অনুযায়ী surah name return করে
- Fallback handling: data না থাকলে default name

---

#### 2️⃣ **_navigateToTafsir** (লাইন 280-287)
```dart
void _navigateToTafsir(BuildContext context) {
  context.navigatorPush(
    TafsirDetailsPage(
      ayah: ayah,
      allAyahsInSurah: presenter.currentUiState.ayahs,
    ),
  );
}
```

**🎓 কী করে:**
- Tafsir details page এ navigate করে
- Current ayah এবং সব ayahs pass করে

---

#### 3️⃣ **_buildTranslationsList** (লাইন 414-440)
```dart
List<QuranTranslationItem> _buildTranslationsList(AyahEntity ayah) {
  final List<QuranTranslationItem> translations = [];

  // Add primary translation
  if (ayah.translation.isNotEmpty) {
    translations.add(
      QuranTranslationItem(
        name: 'Sahih International',
        text: ayah.translation,
        isPrimary: true,
      ),
    );
  }

  // Add additional translations
  for (final trans in ayah.additionalTranslations) {
    translations.add(
      QuranTranslationItem(
        name: trans.name,
        text: trans.text,
        isPrimary: false,
      ),
    );
  }

  return translations;
}
```

**🎓 কী করে:**
- Multiple translations কে unified format এ convert করে
- Primary translation first
- Additional translations after
- ContentCard widget এর জন্য prepare করে

---

#### 4️⃣ **Copy to Clipboard Methods**

**onCopyFullTap** (লাইন 308-334): Arabic + Translation
**onCopyTranslationTap** (লাইন 335-361): Only Translation
**onCopyArabicTap** (লাইন 362-375): Only Arabic

```dart
onCopyFullTap: () {
  final String copyText = ShareHelper.formatAyahForSharing(
    arabicText: ayah.arabicText,
    surahName: surahName,
    surahNumber: ayah.surahNumber,
    ayahNumber: ayah.ayahNumber,
    translations: translations,
    translatorNames: translatorNames,
  );

  Clipboard.setData(ClipboardData(text: copyText));
  context.showCopySuccessSnackBar(context.l10n.ayahCopiedToClipboard);
},
```

**🎓 ShareHelper.formatAyahForSharing:**
- Ayah কে shareable format এ format করে
- Proper attribution সহ
- Social media friendly

---

## 🎓 পার্ট ৬: Learning Points এবং Best Practices

### ✅ **Flutter Best Practices এই ফাইলে:**

#### 1️⃣ **Stateful vs Stateless Widget Choice**
- `QuranDetailsListView` → **StatefulWidget** (need state for presenters)
- `_QuranAyahCard` → **StatelessWidget** (pure UI, no state)

#### 2️⃣ **Separation of Concerns**
```
├── Data Layer       → Repositories, Services
├── Domain Layer     → Entities, Business Logic
└── Presentation     → UI Widgets, State Management
```

#### 3️⃣ **Widget Composition**
- বড় widget কে ছোট ছোট reusable widgets এ ভাগ করা
- `SurahHeaderCard`, `PageNumberWidget`, `ContentCard` - সব আলাদা
- Testable এবং Maintainable

#### 4️⃣ **Dependency Injection**
```dart
_settingsPresenter = locate<SettingsPresenter>();
```
- Service Locator pattern
- Loose coupling
- Easy testing

#### 5️⃣ **Performance Optimization Techniques**
- RepaintBoundary
- Cached widgets
- Conditional controller attachment
- Smart data loading

#### 6️⃣ **Reactive Programming**
- PresentableWidgetBuilder
- Automatic UI updates
- No manual setState() calls in most places

#### 7️⃣ **Error Prevention**
- Null safety (`??`, `?.`)
- Mounted check before async operations
- Duplicate request prevention

#### 8️⃣ **Responsive Design**
- Context extensions for colors, theme
- Adaptive text sizes (not in this file, but supported)
- Dark mode support

---

## 🎯 পার্ট ৭: সংক্ষিপ্ত সারাংশ

### 📝 QuranDetailsListView এর মূল কাজ:

1. **Display Quran Ayahs** 📖
   - Scrollable list
   - Surah headers
   - Bismillah display
   - Individual ayah cards

2. **User Interactions** 👆
   - Tap to see Tafsir
   - Options menu (bookmark, pin, share, copy)
   - Word by word tap for details
   - Audio playback highlighting

3. **State Management** 🔄
   - Settings presenter (display preferences)
   - Audio presenter (playback state)
   - Quran details presenter (data management)

4. **Performance** 🚀
   - Efficient rendering
   - Smart data loading
   - Memory optimization
   - Smooth scrolling

5. **Responsive** 📱
   - Multiple languages support
   - Theme support (dark/light)
   - Adaptive layouts

---

## 🎉 শেষ কথা

এই ফাইলটি একটি **well-architected Flutter widget** এর perfect example! 💯

**শিখার বিষয়গুলো:**
- ✅ Clean Architecture pattern
- ✅ State management (Presenter pattern)
- ✅ Widget composition
- ✅ Performance optimization
- ✅ Error handling
- ✅ Conditional rendering
- ✅ Reusable components
- ✅ Dependency injection

আশা করি এই ডকুমেন্ট আপনার জন্য helpful হয়েছে! 🌟

Happy Learning! 📚✨
