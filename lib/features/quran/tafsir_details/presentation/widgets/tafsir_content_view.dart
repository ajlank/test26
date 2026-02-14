import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_content_widget.dart';
import 'package:one_ummah/shared/external_libs/html_widget_library/src/html_theme_config.dart';

/// Widget displaying tafsir content for an ayah
/// Loads tafsir from the selected source dynamically
class TafsirContentView extends StatefulWidget {
  const TafsirContentView({
    super.key,
    required this.ayah,
    required this.tafsirSource,
    required this.getTafsirText,
    this.isLoading = false,
    this.errorMessage,
  });

  final AyahEntity ayah;
  final TafsirSourceModel tafsirSource;
  final Future<String?> Function(int surahId, int ayahId, String sourceId)
  getTafsirText;
  final bool isLoading;
  final String? errorMessage;

  @override
  State<TafsirContentView> createState() => _TafsirContentViewState();
}

class _TafsirContentViewState extends State<TafsirContentView>
    with AutomaticKeepAliveClientMixin {
  late final SettingsPresenter _settingsPresenter;
  String? _cachedTafsir;
  Future<String?>? _loadingFuture;
  String? _lastSourceId;
  int? _lastSurahId;
  int? _lastAyahId;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _settingsPresenter = locate<SettingsPresenter>();
    _loadContent();
  }

  @override
  void didUpdateWidget(TafsirContentView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ayah.surahNumber != widget.ayah.surahNumber ||
        oldWidget.ayah.ayahNumber != widget.ayah.ayahNumber ||
        oldWidget.tafsirSource.id != widget.tafsirSource.id) {
      _loadContent();
    }
  }

  void _loadContent() {
    final String sourceId = widget.tafsirSource.id;
    final int surahId = widget.ayah.surahNumber;
    final int ayahId = widget.ayah.ayahNumber;

    // Check if content is already cached
    if (_lastSourceId == sourceId &&
        _lastSurahId == surahId &&
        _lastAyahId == ayahId &&
        _cachedTafsir != null) {
      return;
    }

    _lastSourceId = sourceId;
    _lastSurahId = surahId;
    _lastAyahId = ayahId;

    // Load tafsir from presenter
    _loadingFuture = widget.getTafsirText(surahId, ayahId, sourceId).then((
      text,
    ) {
      if (mounted) {
        setState(() {
          _cachedTafsir = text;
          _loadingFuture = null;
        });
      }
      return text;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;

    // Show error state
    if (widget.errorMessage != null) {
      return _buildErrorState(widget.errorMessage!, themeColor, textTheme);
    }

    // Wrap with PresentableWidgetBuilder to listen to font settings changes
    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: _settingsPresenter,
      builder: () {
        final double tafsirFontSize =
            _settingsPresenter.currentUiState.tafsirFontSize;

        // Show cached content
        if (_cachedTafsir != null && _cachedTafsir!.isNotEmpty) {
          return _buildContent(
            _cachedTafsir!,
            themeColor,
            textTheme,
            l10n,
            tafsirFontSize: tafsirFontSize,
          );
        }

        // Show loading state for async load
        if (_loadingFuture != null) {
          return FutureBuilder<String?>(
            future: _loadingFuture,
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  snapshot.data != null &&
                  snapshot.data!.isNotEmpty) {
                return _buildContent(
                  snapshot.data!,
                  themeColor,
                  textTheme,
                  l10n,
                  tafsirFontSize: tafsirFontSize,
                );
              }
              if (snapshot.hasError) {
                return _buildErrorState(
                  snapshot.error.toString(),
                  themeColor,
                  textTheme,
                );
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildLoadingState(themeColor);
              }
              return _buildEmptyState(l10n, textTheme, themeColor);
            },
          );
        }

        // Show loading indicator while presenter is loading
        if (widget.isLoading) {
          return _buildLoadingState(themeColor);
        }

        // Show empty state
        return _buildEmptyState(l10n, textTheme, themeColor);
      },
    );
  }

  Widget _buildContent(
    String tafsirText,
    AppThemeColor themeColor,
    TextTheme textTheme,
    AppLocalizations l10n, {
    required double tafsirFontSize,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        left: fourteenPx,
        right: fourteenPx,
        top: sixteenPx,
        bottom: fortyPx,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          HtmlContentWidget(
            htmlContent: tafsirText,
            themeConfig: HtmlThemeConfig.detailsTheme.copyWith(
              baseFontSize: tafsirFontSize,
              textColor: themeColor.textPrimaryColor,
              headingColor: themeColor.titleColor,
              lineHeight: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(
    AppLocalizations l10n,
    TextTheme textTheme,
    AppThemeColor themeColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: fourteenPx,
        right: fourteenPx,
        top: sixteenPx,
        bottom: fortyPx,
      ),
      child: Container(
        width: double.infinity,
        padding: padding24,
        child: Text(
          l10n.noTafsirAvailable,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: themeColor.textSecondaryColor,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState(AppThemeColor themeColor) {
    return Padding(
      padding: const EdgeInsets.only(
        left: fourteenPx,
        right: fourteenPx,
        top: sixteenPx,
        bottom: fortyPx,
      ),
      child: Container(
        width: double.infinity,
        padding: padding24,
        child: Center(
          child: CircularProgressIndicator.adaptive(
            valueColor: AlwaysStoppedAnimation<Color>(themeColor.primaryColor),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(
    String error,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: fourteenPx,
        right: fourteenPx,
        top: sixteenPx,
        bottom: fortyPx,
      ),
      child: Container(
        width: double.infinity,
        padding: padding24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              color: themeColor.hadithDaifColor,
              size: 32,
            ),
            gapH12,
            Text(
              error,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: themeColor.hadithDaifColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
