# Localization Files

This directory contains the ARB (Application Resource Bundle) files for internationalization.

## Structure

```
lib/l10n/
├── chunks/              # Feature-wise split ARB files (source of truth)
│   ├── common_en.arb    # Common UI strings
│   ├── common_bn.arb
│   ├── quran_en.arb     # Quran feature strings
│   ├── quran_bn.arb
│   ├── hadith_en.arb    # Hadith feature strings
│   ├── hadith_bn.arb
│   ├── dua_en.arb       # Dua & Ruqyah strings
│   ├── dua_bn.arb
│   ├── salah_en.arb     # Prayer times strings
│   ├── salah_bn.arb
│   ├── settings_en.arb  # Settings strings
│   ├── settings_bn.arb
│   ├── tajweed_en.arb   # Tajweed rules strings
│   ├── tajweed_bn.arb
│   ├── calendar_en.arb  # Calendar & dates strings
│   ├── calendar_bn.arb
│   ├── onboarding_en.arb # Onboarding strings
│   ├── onboarding_bn.arb
│   ├── collection_en.arb # Bookmarks, pins, folders
│   ├── collection_bn.arb
│   ├── tasbih_en.arb    # Tasbih counter strings
│   ├── tasbih_bn.arb
│   ├── schedule_en.arb  # Schedule plan strings
│   ├── schedule_bn.arb
│   ├── ramadan_en.arb   # Ramadan feature strings
│   ├── ramadan_bn.arb
│   ├── masayel_en.arb   # Masayel strings
│   └── masayel_bn.arb
├── app_en.arb           # Merged English file (auto-generated)
├── app_bn.arb           # Merged Bengali file (auto-generated)
├── merge_arb.dart       # Script to merge chunks
└── README.md
```

## How to Add New Strings

1. **Find the appropriate chunk file** in `chunks/` directory
2. **Add your key** to both `*_en.arb` and `*_bn.arb` files
3. **Run the merge script** to update the main ARB files:
   ```bash
   dart run lib/l10n/merge_arb.dart
   ```
4. **Generate localizations**:
   ```bash
   flutter gen-l10n
   ```

## Adding a New Feature/Category

1. Create new chunk files: `feature_en.arb` and `feature_bn.arb` in `chunks/`
2. Add the feature name to the `chunkOrder` list in `merge_arb.dart`
3. Run the merge script

## Benefits of This Structure

- **Easier to maintain**: Each feature has its own file
- **Better collaboration**: Team members can work on different features without conflicts
- **Cleaner diffs**: Changes are isolated to specific feature files
- **Faster navigation**: Find strings by feature instead of searching a huge file
