import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_ui_state.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/widgets/ruqyah_details_body_widget.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/widgets/ruqyah_error_widget.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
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
import 'package:share_plus/share_plus.dart';

class RuqyahDetailsPage extends StatefulWidget {
  const RuqyahDetailsPage({
    super.key,
    required this.category,
    this.initialSubcategoryId,
    this.initialTopicId,
    this.searchQuery,
  });

  final RuqyahCategoryEntity category;
  final int? initialSubcategoryId;
  final int? initialTopicId;
  final String? searchQuery;

  @override
  State<RuqyahDetailsPage> createState() => _RuqyahDetailsPageState();
}

class _RuqyahDetailsPageState extends State<RuqyahDetailsPage> {
  late final RuqyahDetailsPresenter _presenter;
  bool _hasLoadedData = false;

  @override
  void initState() {
    super.initState();
    _presenter = locate<RuqyahDetailsPresenter>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedData) {
      _hasLoadedData = true;
      _loadData();
    }
  }

  Future<void> _loadData() async {
    final settingsPresenter = locate<SettingsPresenter>();
    final language = settingsPresenter.currentUiState.selectedDuaLanguage;
    final languageCode = LanguageCodeService.toCode(language);

    await _presenter.loadRuqyahDetails(
      categoryId: widget.category.id,
      languageCode: languageCode,
      initialSubcategoryId: widget.initialSubcategoryId,
      initialTopicId: widget.initialTopicId,
    );
  }

  @override
  void dispose() {
    dislocate<RuqyahDetailsPresenter>();
    super.dispose();
  }

  Future<void> _shareRuqyahContent(RuqyahDetailsUiState uiState) async {
    final details = uiState.details;
    if (details.isEmpty) return;

    final buffer = StringBuffer();
    buffer.writeln('${widget.category.name}\n');

    for (final detail in details) {
      if (detail.topicName?.isNotEmpty == true) {
        buffer.writeln('${detail.topicName}');
      }
      if (detail.text?.isNotEmpty == true) {
        buffer.writeln(detail.text);
        buffer.writeln();
      }
    }

    buffer.writeln('\n- Shared from One Ummah App');

    await SharePlus.instance.share(ShareParams(text: buffer.toString()));
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final double statusBarHeight = MediaQuery.of(context).viewPadding.top;

    return PresentableWidgetBuilder<RuqyahDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final RuqyahDetailsUiState uiState = _presenter.currentUiState;
        final ThemeData theme = Theme.of(context);

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Stack(
            children: [
              // Main content
              Positioned.fill(
                child: BodyWithSlidingPanel(
                  isOpen: uiState.isSettingsOpen,
                  onClose: _presenter.toggleSettings,
                  body: _buildBody(context, uiState),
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
                          // KeepScreenOnItem(),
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
                  title: widget.category.name,
                  centerTitle: true,
                  actions: [
                    IconButton(
                      icon: SvgImage(
                        SvgPath.icShare2,
                        color: themeColor.textPrimaryColor,
                      ),
                      tooltip: 'Share',
                      onPressed: () => _shareRuqyahContent(uiState),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: eightPx),
                      child: IconButton(
                        icon: SvgImage(
                          SvgPath.icSetting,
                          color: themeColor.textPrimaryColor,
                        ),
                        tooltip: 'Settings',
                        onPressed: _presenter.toggleSettings,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, RuqyahDetailsUiState uiState) {
    if (uiState.errorState != null) {
      return RuqyahError(
        errorState: uiState.errorState!,
        onRetry: () => _presenter.retryLastFailedOperation(),
        onRefresh: () => _loadData(),
      );
    }

    return RuqyahDetailsBody(
      uiState: uiState,
      presenter: _presenter,
      categoryId: widget.category.id,
      initialSubcategoryId: widget.initialSubcategoryId,
      initialTopicId: widget.initialTopicId,
      searchQuery: widget.searchQuery,
    );
  }
}
