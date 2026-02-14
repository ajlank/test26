# 📚 DuaSubCategoryPage UI - বিস্তারিত স্টাডি ডকুমেন্ট

---

## 🗂️ ১. ফাইল ও ফোল্ডার স্ট্রাকচার

```
lib/features/dua/dua_sub_category/
└── 📁 presentation/
    ├── 📁 pages/
    │   └── 📄 dua_sub_category_page.dart      ← 🏠 মূল পেজ (Entry Point)
    └── 📁 presenter/
        ├── 📄 dua_sub_category_presenter.dart  ← 🧠 লজিক/ডেটা ম্যানেজার
        └── 📄 dua_sub_category_ui_state.dart   ← 📦 UI State (ডেটা হোল্ডার)
```

### 🔍 ফোল্ডার স্ট্রাকচার বিশ্লেষণ:

**`pages/`** ফোল্ডারে শুধু মূল পেজ থাকে 🏠 — এটাই ইউজার সবার আগে দেখে।

**`presenter/`** ফোল্ডারে দুইটা ফাইল 👇:
- **Presenter** = 🧠 "মস্তিষ্ক" — সব লজিক এখানে (ডেটা আনা, সার্চ, expand/collapse)
- **UiState** = 📦 "ডেটা বক্স" — UI তে কী দেখাবে তার তথ্য রাখে

### 🤝 শেয়ার্ড উইজেট (বাইরে থেকে আসে):

এই পেজ নিজের ভিতরে সব উইজেট রাখেনি। কিছু **shared** (শেয়ার্ড) উইজেট ব্যবহার করে যেগুলো অ্যাপের অন্য জায়গাতেও ব্যবহার হয়:

```
lib/shared/
├── 📁 widgets/dua/
│   ├── 📄 sub_category_body_widget.dart        ← 📋 বডি কন্টেন্ট
│   ├── 📄 expandable_sub_category_item.dart    ← 🔽 Expandable আইটেম
│   └── 📄 circle_number_widget.dart            ← 🔵 নম্বর সার্কেল
├── 📁 components/app_bars/custom_app_bar/
│   └── 📄 custom_app_bar_widget.dart           ← 📱 কাস্টম অ্যাপবার
├── 📁 components/inputs/user_input_field/
│   └── 📄 user_input_field_widget.dart         ← 🔍 সার্চ ইনপুট ফিল্ড
└── 📁 components/feedback/
    └── 📄 customizable_feedback_widget.dart    ← ⚠️ Empty/Error মেসেজ
```

> 💡 **শেখার পয়েন্ট:** Flutter-তে যেসব উইজেট একাধিক পেজে ব্যবহার হয়, সেগুলো `shared/` ফোল্ডারে রাখা হয়। এটাকে বলে **Reusability** (পুনরায় ব্যবহারযোগ্যতা)!

---

## 🧩 ২. উইজেট বিস্তারিত ও কীভাবে কল হয়

### 🏠 মূল পেজ: `DuaSubCategoryPage`

**ফাইল:** `lib/features/dua/dua_sub_category/presentation/pages/dua_sub_category_page.dart`

এটি একটি **StatefulWidget** 🔄 — কারণ এর ভেতরে Presenter initialize ও dispose করতে হয়।

#### ✅ কীভাবে Presenter সেটআপ হয়:

```dart
class _DuaSubCategoryPageState extends State<DuaSubCategoryPage> {
  late final DuaSubCategoryPresenter presenter;

  @override
  void initState() {
    super.initState();
    presenter = locate<DuaSubCategoryPresenter>();  // 🏭 Service Locator দিয়ে আনা
    WidgetsBinding.instance.addPostFrameCallback((_) {
      presenter.initWithCategory(widget.category);  // 📂 ক্যাটাগরি দিয়ে শুরু
    });
  }
```

> 💡 **শেখার পয়েন্ট:** `locate<>()` হলো **Service Locator Pattern** — সরাসরি `new` দিয়ে তৈরি না করে, একটা কেন্দ্রীয় জায়গা থেকে অবজেক্ট আনা হয়। এতে কোড ক্লিন থাকে!

> 💡 `addPostFrameCallback` ব্যবহার করা হয় কারণ UI প্রথম ফ্রেম রেন্ডার হওয়ার **পরে** ডেটা লোড শুরু করতে হয়।

#### ✅ build() মেথডে মাত্র ২টি উইজেট ব্যবহার হয়:

```dart
@override
Widget build(BuildContext context) {
  return PresentableWidgetBuilder<DuaSubCategoryPresenter>(
    presenter: presenter,
    builder: () {
      final uiState = presenter.currentUiState;
      return Scaffold(
        appBar: CustomAppBar(title: widget.category.name),    // 📱 ১. অ্যাপবার
        body: SubCategoryBodyWidget(presenter: presenter, uiState: uiState), // 📋 ২. বডি
      );
    },
  );
}
```

> 💡 **শেখার পয়েন্ট:** `PresentableWidgetBuilder` একটি **Reactive Wrapper** — যখনই `presenter` এর ডেটা পরিবর্তন হয়, এটি স্বয়ংক্রিয়ভাবে UI আপডেট করে! সাধারণ `setState()` এর বদলে এটি ব্যবহার হচ্ছে।

---

### 📱 কাস্টম উইজেট ১: `CustomAppBar`

**ফাইল:** `lib/shared/components/app_bars/custom_app_bar/custom_app_bar_widget.dart`

**কোথায় কল হয়:** `DuaSubCategoryPage` → `Scaffold` এর `appBar:` তে

```dart
appBar: CustomAppBar(title: widget.category.name),
```

**কী করে** 🎯:
- ⬅️ পেছনে যাওয়ার Back বাটন দেখায়
- 📝 ক্যাটাগরির নাম টাইটেল হিসেবে দেখায়
- 📏 `context.titleLargeFontSize` ব্যবহার করে (Adaptive Text Size!)
- 🎨 নিচে একটি পাতলা বর্ডার লাইন আছে

**গুরুত্বপূর্ণ ফিচার:**

```dart
leading: IconButton(
  onPressed: () => context.navigatorPop(),  // ⬅️ Back বাটন
  icon: Icon(Icons.arrow_back_ios_new_rounded, size: backIconSize),
),
```

> 💡 এটি `implements PreferredSizeWidget` — কারণ Flutter-এর `Scaffold` এর `appBar` প্যারামিটারে `PreferredSizeWidget` টাইপ লাগে।

---

### 📋 কাস্টম উইজেট ২: `SubCategoryBodyWidget`

**ফাইল:** `lib/shared/widgets/dua/sub_category_body_widget.dart`

**কোথায় কল হয়:** `DuaSubCategoryPage` → `Scaffold` এর `body:` তে

```dart
body: SubCategoryBodyWidget(presenter: presenter, uiState: uiState),
```

এটি পুরো পেজের **মূল কন্টেন্ট** 🎪! এখানে ৪টি ভিন্ন অবস্থা (state) হ্যান্ডেল হয়:

#### 📊 State Management Flow:

```
┌─────────────────────────────────────────┐
│  SubCategoryBodyWidget                  │
│                                         │
│  ┌─── 🔍 Search Bar (সবসময় দেখায়)     │
│  │                                      │
│  ├─── ⏳ Loading? → CircularProgress    │
│  │                                      │
│  ├─── 🔎 Search Empty? → "Not Found"   │
│  │                                      │
│  ├─── 📭 No Data? → "No Subcategories" │
│  │                                      │
│  └─── ✅ Has Data? → List of Items      │
│        ├── ExpandableSubCategoryItem    │
│        ├── ExpandableSubCategoryItem    │
│        └── ExpandableSubCategoryItem    │
└─────────────────────────────────────────┘
```

#### ✅ সার্চ বার তৈরি:

```dart
UserInputField(
  textEditingController: presenter.searchController,
  hintText: locale.searchBySubcategoriesName,
  prefixIconPath: SvgPath.icSearch,           // 🔍 বামে সার্চ আইকন
  showSuffixIcon: uiState.searchQuery.isNotEmpty,
  suffixIconPath: SvgPath.icX,                // ❌ ডানে ক্লিয়ার বাটন
  onChanged: (query) {
    presenter.searchSubCategories(query);      // 🔎 টাইপ করলেই ফিল্টার হয়
  },
),
```

#### ✅ লোডিং অবস্থা:

```dart
if (uiState.isLoading && presenter.filteredSubCategories.isEmpty)
  const SliverFillRemaining(
    child: Center(child: CircularProgressIndicator()),  // ⏳ ঘুরন্ত চাকা
  ),
```

#### ✅ সাবক্যাটাগরি লিস্ট তৈরি:

```dart
SliverList(
  delegate: SliverChildBuilderDelegate((context, index) {
    final subCategory = presenter.filteredSubCategories[index];
    return ExpandableSubCategoryItem(
      subCategory: subCategory,
      isExpanded: presenter.isSubCategoryExpanded(subCategory.id),
      isLoading: presenter.isDuasLoading(subCategory.id),
      duas: presenter.getDuasForSubCategory(subCategory.id),
      category: presenter.currentCategory,
      onTap: () => presenter.toggleSubCategoryExpansion(subCategory.id),
    );
  }, childCount: presenter.filteredSubCategories.length),
),
```

> 💡 **শেখার পয়েন্ট:** এখানে `CustomScrollView` + `SliverList` ব্যবহার হয়েছে সাধারণ `ListView` এর বদলে। কারণ এতে সার্চ বার ও লিস্ট একসাথে **smoothly scroll** করে এবং **performance** ভালো থাকে!

> 💡 `SliverChildBuilderDelegate` = **Lazy Building** — শুধু স্ক্রিনে দেখা যায় এমন আইটেমগুলোই তৈরি হয়, মেমোরি বাঁচে!

---

### 🔽 কাস্টম উইজেট ৩: `ExpandableSubCategoryItem`

**ফাইল:** `lib/shared/widgets/dua/expandable_sub_category_item.dart`

**কোথায় কল হয়:** `SubCategoryBodyWidget` → `SliverList` এর ভেতরে

এটি সবচেয়ে **জটিল ও সুন্দর** উইজেট! 🎨

#### 📊 উইজেটের গঠন:

```
┌─────────────────────────────────────┐
│ 🔵 [১] সাবক্যাটাগরি নাম       🔽  │  ← Header (ট্যাপযোগ্য)
├─────────────────────────────────────┤
│  ┊                                  │
│  ┊── 🔵 [১] দোয়া ১ এর নাম         │  ← Expanded Content
│  ┊                                  │     (শুধু expand হলে দেখায়)
│  ┊── 🔵 [২] দোয়া ২ এর নাম         │
│  ┊                                  │
│  └── 🔵 [৩] দোয়া ৩ এর নাম         │
└─────────────────────────────────────┘
```

#### ✅ এটি StatefulWidget কারণ — Animation Controller লাগে:

```dart
class _ExpandableSubCategoryItemState extends State<ExpandableSubCategoryItem>
    with SingleTickerProviderStateMixin {   // ← Animation এর জন্য লাগে!
  late AnimationController _controller;

  static const Duration _animationDuration = Duration(milliseconds: 400);
  static const Curve _animationCurve = Curves.fastOutSlowIn;
```

> 💡 **শেখার পয়েন্ট:** `SingleTickerProviderStateMixin` — এটি Animation চালানোর জন্য **vsync** (frame timing) প্রদান করে। বাংলায় বলতে গেলে, "প্রতি ফ্রেমে Animation কতটুকু এগিয়েছে তা হিসাব করে"।

#### ✅ Header অংশ (সবসময় দেখায়):

```dart
InkWell(
  onTap: widget.onTap,           // 👆 ট্যাপ করলে expand/collapse হয়
  child: Row(
    children: [
      CircleNumberWidget(number: widget.subCategory.id, isExpanded: widget.isExpanded),  // 🔵
      Column(
        children: [
          Text(widget.subCategory.name),        // 📝 সাবক্যাটাগরির নাম
          Text('মোট ${duaCount} টি দোয়া'),     // 📊 দোয়ার সংখ্যা
        ],
      ),
      AnimatedRotation(                         // 🔽 তীর চিহ্ন (ঘোরে!)
        turns: widget.isExpanded ? 0.5 : 0,     // expand হলে ১৮০° ঘোরে
        duration: _animationDuration,
      ),
    ],
  ),
),
```

#### ✅ Expand/Collapse Animation:

```dart
SizeTransition(
  sizeFactor: CurvedAnimation(
    parent: _controller,
    curve: _animationCurve,     // fastOutSlowIn = প্রথমে দ্রুত, শেষে ধীরে
  ),
  axisAlignment: -1.0,          // উপর থেকে নিচে expand হয়
  child: _buildExpandedContent(...),
),
```

> 💡 **শেখার পয়েন্ট:** `SizeTransition` = উচ্চতা ০ থেকে পূর্ণ উচ্চতায় যায় (বা উল্টো)। `axisAlignment: -1.0` মানে উপর থেকে শুরু হবে।

#### ✅ Dashed Line (ডটেড লাইন) — CustomPaint দিয়ে আঁকা:

```dart
_VerticalDashedConnector(
  color: dashColor,
  height: _calculateConnectorHeight(widget.duas!.length),
  thickness: 1.5,
  dash: 6,      // ৬ পিক্সেল ড্যাশ
  gap: 6,       // ৬ পিক্সেল ফাঁক
),
```

এটি **CustomPainter** ব্যবহার করে Canvas-এ লাইন আঁকে:

```dart
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    while (startPos < maxPos) {
      canvas.drawLine(start, end, paint);  // 🖌️ প্রতিটি ড্যাশ আঁকে
      startPos += unit;                     // পরবর্তী ড্যাশে যায়
    }
  }
}
```

> 💡 **শেখার পয়েন্ট:** Flutter-তে ডটেড/ড্যাশড লাইন বিল্ট-ইন নেই! তাই `CustomPainter` দিয়ে নিজে আঁকতে হয়। এটি **low-level drawing** — Canvas এ সরাসরি পেইন্ট করা!

#### ✅ Staggered Animation (একটার পর একটা আসে):

```dart
class _AnimatedDuaTreeList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(itemCount, (index) {
        final startInterval = index / (itemCount + 1);     // 🕐 প্রতিটির শুরু সময়
        final endInterval = (index + 1) / (itemCount + 1); // 🕐 প্রতিটির শেষ সময়

        return FadeTransition(          // 🌫️ ধীরে ধীরে দেখা যায়
          child: SlideTransition(       // ⬇️ উপর থেকে নিচে স্লাইড করে
            position: Tween<Offset>(
              begin: const Offset(0, -0.3),  // উপরে শুরু
              end: Offset.zero,               // নিজের জায়গায় আসে
            ),
          ),
        );
      }),
    );
  }
}
```

> 💡 **শেখার পয়েন্ট:** `Interval` দিয়ে প্রতিটি আইটেমের Animation আলাদা সময়ে শুরু হয়। যেমন ৫টি আইটেম থাকলে → ১ম টা ০%-১৭% সময়ে, ২য় টা ১৭%-৩৩% সময়ে — এভাবে **Staggered** (সিঁড়ির মতো) চলে!

---

### 🔵 কাস্টম উইজেট ৪: `CircleNumberWidget`

**ফাইল:** `lib/shared/widgets/dua/circle_number_widget.dart`

**কোথায় কল হয়:** `ExpandableSubCategoryItem` এর Header ও প্রতিটি দোয়া আইটেমে

```dart
CircleNumberWidget(number: widget.subCategory.id, isExpanded: widget.isExpanded),
```

**কী করে** 🎯:
- গোলাকার বৃত্তে নম্বর দেখায়
- **Expanded হলে** → রঙ পরিবর্তন হয় (Animated!)

```dart
AnimatedContainer(                    // 🎨 ধীরে ধীরে রঙ বদলায়
  duration: const Duration(milliseconds: 300),
  decoration: BoxDecoration(
    shape: BoxShape.circle,           // ⭕ গোলাকার
    color: isExpanded
        ? themeColor.duaCircleTextColor      // ✅ expand → ভরাট রঙ
        : themeColor.duaCircleBgColor,       // ⬜ collapse → হালকা রঙ
  ),
),
```

> 💡 **শেখার পয়েন্ট:** `AnimatedContainer` = সাধারণ `Container` এর মতোই, কিন্তু যেকোনো property পরিবর্তন হলে **smooth animation** দিয়ে বদলায়!

---

### ⚠️ কাস্টম উইজেট ৫: `CustomizableFeedbackWidget`

**ফাইল:** `lib/shared/components/feedback/customizable_feedback_widget.dart`

**কোথায় কল হয়:** `SubCategoryBodyWidget` এ — যখন ডেটা পাওয়া যায় না

```dart
CustomizableFeedbackWidget(
  messageTitle: locale.noResultsFoundTitle,
  messageDescription: '"${uiState.searchQuery}" ${locale.didNotMatchSubcategories}',
  svgPath: SvgPath.icSearch,
),
```

**কী করে** 🎯:
- 🖼️ একটা SVG আইকন দেখায়
- 📝 টাইটেল ও ডেসক্রিপশন দেখায়
- ⚠️ সার্চে কিছু না পেলে বা ডেটা না থাকলে ব্যবহার হয়

---

### 🔍 কাস্টম উইজেট ৬: `UserInputField`

**ফাইল:** `lib/shared/components/inputs/user_input_field/src/user_input_field_widget.dart`

**কোথায় কল হয়:** `SubCategoryBodyWidget` → উপরের সার্চ বারে

**কী করে** 🎯:
- 🔍 সার্চ টেক্সট ইনপুট ফিল্ড
- বামে সার্চ আইকন, ডানে ❌ ক্লিয়ার বাটন
- কাস্টম বর্ডার, রঙ, ফোকাস স্টাইল সাপোর্ট করে

---

## 🔄 সম্পূর্ণ উইজেট Call Flow (কে কাকে কল করে):

```
DuaSubCategoryPage                           🏠 মূল পেজ
│
├── PresentableWidgetBuilder                 🔄 Reactive Wrapper (Lib Widget)
│   │
│   ├── Scaffold                             📱 Flutter Built-in
│   │   │
│   │   ├── CustomAppBar                     📱 ← কাস্টম শেয়ার্ড উইজেট
│   │   │   ├── AppBar                       (Flutter Built-in)
│   │   │   ├── IconButton (Back)            (Flutter Built-in)
│   │   │   └── Text (Title)                 (Flutter Built-in)
│   │   │
│   │   └── SubCategoryBodyWidget            📋 ← কাস্টম শেয়ার্ড উইজেট
│   │       │
│   │       ├── CustomScrollView             (Flutter Built-in)
│   │       │   │
│   │       │   ├── UserInputField           🔍 ← কাস্টম শেয়ার্ড উইজেট
│   │       │   │   └── TextField            (Flutter Built-in)
│   │       │   │
│   │       │   ├── CircularProgressIndicator ⏳ (Flutter Built-in)
│   │       │   │
│   │       │   ├── CustomizableFeedbackWidget ⚠️ ← কাস্টম শেয়ার্ড উইজেট
│   │       │   │   ├── SvgPicture           (flutter_svg লাইব্রেরি)
│   │       │   │   └── Text                 (Flutter Built-in)
│   │       │   │
│   │       │   └── SliverList
│   │       │       └── ExpandableSubCategoryItem 🔽 ← কাস্টম শেয়ার্ড উইজেট
│   │       │           │
│   │       │           ├── CircleNumberWidget     🔵 ← কাস্টম শেয়ার্ড উইজেট
│   │       │           │   ├── AnimatedContainer   (Flutter Built-in)
│   │       │           │   └── Text                (Flutter Built-in)
│   │       │           │
│   │       │           ├── AnimatedRotation (Arrow) 🔽 (Flutter Built-in)
│   │       │           │
│   │       │           ├── SizeTransition          (Flutter Built-in)
│   │       │           │
│   │       │           ├── _VerticalDashedConnector ┊ ← প্রাইভেট উইজেট
│   │       │           │   └── CustomPaint          (Flutter Built-in)
│   │       │           │
│   │       │           └── _AnimatedDuaTreeList     ← প্রাইভেট উইজেট
│   │       │               └── _DuaTreeItem         ← প্রাইভেট উইজেট
│   │       │                   ├── CircleNumberWidget 🔵
│   │       │                   ├── _HorizontalDashedConnector ─
│   │       │                   └── Text (দোয়ার নাম)
```

---

## 📊 কাস্টম vs বিল্ট-ইন উইজেট সারসংক্ষেপ:

| 🎨 কাস্টম উইজেট | 📦 Flutter Built-in | 📚 Library |
|---|---|---|
| `CustomAppBar` | `Scaffold` | `SvgPicture` (flutter_svg) |
| `SubCategoryBodyWidget` | `AppBar` | |
| `ExpandableSubCategoryItem` | `CustomScrollView` | |
| `CircleNumberWidget` | `SliverList` | |
| `CustomizableFeedbackWidget` | `AnimatedContainer` | |
| `UserInputField` | `SizeTransition` | |
| `_VerticalDashedConnector` | `AnimatedRotation` | |
| `_HorizontalDashedConnector` | `CustomPaint` | |
| `_AnimatedDuaTreeList` | `FadeTransition` | |
| `_DuaTreeItem` | `SlideTransition` | |
| `PresentableWidgetBuilder` | `InkWell` | |

> 💡 **চূড়ান্ত শেখার পয়েন্ট:** এই পেজে `_` (underscore) দিয়ে শুরু হওয়া উইজেটগুলো (`_DuaTreeItem`, `_VerticalDashedConnector` ইত্যাদি) হলো **Private Widget** — শুধু ঐ ফাইলের ভেতরেই ব্যবহার করা যায়, বাইরে থেকে অ্যাক্সেস করা যায় না! আর `_` ছাড়া যেগুলো (`CircleNumberWidget`, `CustomAppBar`) সেগুলো **Public** — যেকোনো ফাইল থেকে import করে ব্যবহার করা যায়! 🎯
