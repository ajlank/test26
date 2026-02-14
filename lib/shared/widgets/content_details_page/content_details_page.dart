import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/arabic_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/font/translation_font_size_item.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_arabic_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_reference_item.dart';
import 'package:one_ummah/shared/components/settings_items/view/show_translation_item.dart';
import 'package:one_ummah/shared/components/sliding_panel/body_with_sliding_panel.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/html_content_display/html_content_display.dart';
import 'package:share_plus/share_plus.dart';

/// A generic reusable content details page with share, settings, and sliding panel.
/// Can be used across features: DuaInfo, Ruqyah static content, educational content, etc.
///
/// Example usage:
/// ```dart
/// ContentDetailsPage(
///   title: 'দোয়ার গুরুত্ব',
///   headerLabel: 'Dua Info',
///   headerValue: 'দোয়ার গুরুত্ব',
///   content: '<h3>Title</h3><p>Content here...</p>',
///   reference: 'সূরা গাফির: ৬০',
/// )
/// ```
class ContentDetailsPage extends StatefulWidget {
  const ContentDetailsPage({
    super.key,
    required this.title,
    required this.headerLabel,
    required this.headerValue,
    required this.content,
    this.reference,
  });

  /// Title shown in the AppBar
  final String title;

  /// Label for the section header (e.g., "Dua Info", "Section")
  final String headerLabel;

  /// Value for the section header (e.g., the content title/name)
  final String headerValue;

  /// HTML content to display
  final String content;

  /// Optional reference text for sharing
  final String? reference;

  @override
  State<ContentDetailsPage> createState() => _ContentDetailsPageState();
}

class _ContentDetailsPageState extends State<ContentDetailsPage> {
  bool _isSettingsOpen = false;

  void _toggleSettings() {
    setState(() {
      _isSettingsOpen = !_isSettingsOpen;
    });
  }

  Future<void> _shareContent() async {
    final buffer = StringBuffer();
    buffer.writeln('${widget.headerValue}\n');

    // Strip HTML tags for sharing
    String plainText = widget.content
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    buffer.writeln(plainText);

    if (widget.reference != null && widget.reference!.isNotEmpty) {
      buffer.writeln('\nReference: ${widget.reference}');
    }

    buffer.writeln('\n- Shared from One Ummah App');

    await SharePlus.instance.share(ShareParams(text: buffer.toString()));
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Main content with sliding panel
          Positioned.fill(
            child: BodyWithSlidingPanel(
              isOpen: _isSettingsOpen,
              onClose: _toggleSettings,
              body: _buildBody(context),
              panel: DynamicSettingsDrawer(
                topPadding: kToolbarHeight + sixteenPx + statusBarHeight,
                sections: [
                  SettingsSection(
                    title: 'General Settings',
                    icon: SvgPath.icSetting2,
                    items: const [
                      ShowArabicItem(),
                      ShowTranslationItem(),
                      ShowReferenceItem(),
                    ],
                  ),
                  SettingsSection(
                    title: 'Font Settings',
                    icon: SvgPath.icFont,
                    items: const [
                      ArabicFontSizeItem(),
                      TranslationFontSizeItem(),
                      ArabicFontItem(),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // AppBar
          Positioned(
            top: zeroPx,
            left: zeroPx,
            right: zeroPx,
            child: CustomAppBar(
              title: widget.title,
              centerTitle: false,
              actions: [
                IconButton(
                  icon: SvgImage(
                    SvgPath.icShare2,
                    color: themeColor.textPrimaryColor,
                  ),
                  tooltip: 'Share',
                  onPressed: _shareContent,
                  
                ),
                Padding(
                  padding: const EdgeInsets.only(right: eightPx),
                  child: IconButton(
                    icon: SvgImage(
                      SvgPath.icSettingsDeactive,
                      color: themeColor.textPrimaryColor,
                    ),
                    tooltip: 'Settings',
                    onPressed: _toggleSettings,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      child: HtmlContentDisplay(
        headerLabel: widget.headerLabel,
        headerValue: widget.headerValue,
        content: widget.content,
        topPadding: kToolbarHeight + eightPx,
      ),
    );
  }
}
