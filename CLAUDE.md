# Claude Code Rules for One Ummah Project

## Font Size Rules

**ALWAYS use AdaptiveTextSize instead of hardcoded font sizes.**

This project supports multiple languages (Bangla, English, etc.) and font sizes need to adapt based on the current language.

### How to use:

1. Import the adaptive text size utility:
```dart
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
```

2. Use context extensions instead of hardcoded values:
```dart
// WRONG - Don't do this
fontSize: 15,
fontSize: tenPx,
fontSize: fourteenPx,

// CORRECT - Do this
fontSize: context.bodyMediumFontSize,
fontSize: context.labelExtraSmallFontSize,
fontSize: context.titleMediumFontSize,
```

### Available font size extensions:
- `context.displayLargeFontSize` (57)
- `context.displayMediumFontSize` (45)
- `context.displaySmallFontSize` (33)
- `context.headlineLargeFontSize` (23)
- `context.headlineMediumFontSize` (18)
- `context.headlineSmallFontSize` (17)
- `context.bodyLargeFontSize` (17)
- `context.bodyMediumFontSize` (15)
- `context.bodySmallFontSize` (13)
- `context.titleLargeFontSize` (17)
- `context.titleMediumFontSize` (15)
- `context.titleSmallFontSize` (13)
- `context.labelLargeFontSize` (17)
- `context.labelMediumFontSize` (15)
- `context.labelSmallFontSize` (13)
- `context.labelExtraSmallFontSize` (11)
- `context.buttonTextFontSize` (15)
- `context.arabicAyahFontSize` (22)

### Size mapping guide:
| Hardcoded Size | Use Instead |
|----------------|-------------|
| 8-11px | `context.labelExtraSmallFontSize` |
| 13px | `context.bodySmallFontSize` |
| 14-15px | `context.bodyMediumFontSize` |
| 16-17px | `context.titleMediumFontSize` or `context.bodyLargeFontSize` |
| 18px | `context.headlineMediumFontSize` |
| 22-28px | `context.headlineLargeFontSize` |

### Why this matters:
- Bangla fonts need slightly larger sizes for better readability
- The AdaptiveTextSize utility automatically adjusts font sizes based on the current language
- This ensures consistent, readable text across all supported languages
