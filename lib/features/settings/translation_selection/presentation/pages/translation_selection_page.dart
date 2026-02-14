import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/presenter/translation_selection_presenter.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/widgets/translation_source_card.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

class TranslationSelectionPage extends StatefulWidget {
  final List<String>? nonPersistentSelections;
  final ValueChanged<List<String>>? onSelectionChanged;

  const TranslationSelectionPage({
    super.key,
    this.nonPersistentSelections,
    this.onSelectionChanged,
  });

  @override
  State<TranslationSelectionPage> createState() =>
      _TranslationSelectionPageState();
}

class _TranslationSelectionPageState extends State<TranslationSelectionPage> {
  late TranslationSelectionPresenter _presenter;
  StreamSubscription<dynamic>? _uiStateSubscription;

  @override
  void initState() {
    super.initState();
    _presenter = locate<TranslationSelectionPresenter>();

    if (widget.nonPersistentSelections != null) {
      _presenter.initializeForSearch(widget.nonPersistentSelections!);
    } else {
      _presenter.initialize();
    }

    _uiStateSubscription = _presenter.uiState.listen((state) {
      if (state.error != null && mounted) {
        showMessage(message: state.error!);
        _presenter.clearError();
      }

      if (widget.onSelectionChanged != null) {
        widget.onSelectionChanged!(state.selectedTranslations);
      }
    });
  }

  @override
  void dispose() {
    _uiStateSubscription?.cancel();
    // Note: Don't call _presenter.dispose() manually - PresentableWidgetBuilder
    // uses GetX which handles presenter disposal during widget tree finalization
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: context.l10n.selectTranslation,
        centerTitle: false,
        isRoot: false,
        backgroundColor: themeColor.cardBgColor,
        includeStatusBarPadding: true,
      ),
      body: PresentableWidgetBuilder<TranslationSelectionPresenter>(
        presenter: _presenter,
        builder: () {
          final uiState = _presenter.currentUiState;

          if (uiState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (uiState.translations.isEmpty) {
            return Center(
              child: Text(
                context.l10n.noTranslationsAvailable,
                style: TextStyle(color: themeColor.textSecondaryColor),
              ),
            );
          }

          return Column(
            children: [
              // gapH12,
              // _buildSelectionCounter(themeColor),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      gapH8,
                      // Downloaded translations section
                      _buildDownloadedSection(themeColor),
                      // Available for download sections by language
                      ..._buildLanguageSections(themeColor),
                      gapH100,
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Widget _buildSelectionCounter(AppThemeColor themeColor) {
  //   final selectedCount = _presenter.currentUiState.selectedTranslations.length;

  //   return Container(
  //     margin: paddingH16,
  //     padding: const EdgeInsets.symmetric(
  //       horizontal: fourteenPx,
  //       vertical: tenPx,
  //     ),
  //     decoration: BoxDecoration(
  //       color: themeColor.primaryColor.withValues(alpha: 0.05),
  //       borderRadius: radius8,
  //       border: Border.all(
  //         color: themeColor.primaryColor.withValues(alpha: 0.1),
  //       ),
  //     ),
  //     child: Row(
  //       children: [
  //         Icon(
  //           Icons.info_outline,
  //           color: themeColor.primaryColor,
  //           size: eighteenPx,
  //         ),
  //         gapW8,
  //         Expanded(
  //           child: Text(
  //             'Selected: $selectedCount/2 translations',
  //             style: context.textTheme.bodySmall?.copyWith(
  //               color: themeColor.primaryColor,
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  /// Build downloaded translations section
  Widget _buildDownloadedSection(AppThemeColor themeColor) {
    final uiState = _presenter.currentUiState;

    // Get all downloaded translations
    final List<TranslationFileEntity> downloadedTranslations = [];
    for (final translations in uiState.translationsByLanguage.values) {
      for (final translation in translations) {
        if (_presenter.isTranslationDownloaded(translation.fileName)) {
          downloadedTranslations.add(translation);
        }
      }
    }

    if (downloadedTranslations.isEmpty) {
      return const SizedBox.shrink();
    }

    return DownloadedTranslationSectionCard(
      title: context.l10n.downloaded,
      translations: downloadedTranslations,
      onTranslationTap: (translation) =>
          _presenter.toggleTranslation(translation),
      isSelected: (fileName) => _presenter.isTranslationSelected(fileName),
    );
  }

  /// Build language sections for available downloads
  List<Widget> _buildLanguageSections(AppThemeColor themeColor) {
    final uiState = _presenter.currentUiState;
    final List<Widget> sections = [];

    for (final entry in uiState.translationsByLanguage.entries) {
      final languageCode = entry.key;
      final translations = entry.value;
      final languageName = translations.first.language;

      // Filter out already downloaded translations for this section
      final availableTranslations = translations.where((t) {
        return !_presenter.isTranslationDownloaded(t.fileName);
      }).toList();

      if (availableTranslations.isEmpty) continue;

      sections.add(
        TranslationLanguageSectionCard(
          languageName: languageName,
          languageCode: languageCode,
          translations: availableTranslations,
          onTranslationTap: (translation) =>
              _presenter.downloadTranslation(translation),
          onDownload: (translation) =>
              _presenter.downloadTranslation(translation),
          onCancel: _presenter.cancelDownload,
          isDownloaded: _presenter.isTranslationDownloaded,
          activeDownload: uiState.activeDownload,
          downloadProgress: uiState.downloadProgress,
        ),
      );
    }

    return sections;
  }
}
