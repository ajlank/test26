import 'package:flutter/material.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_downloads_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class ReciterDownloadsPage extends StatefulWidget {
  final ReciterEntity reciter;

  const ReciterDownloadsPage({super.key, required this.reciter});

  @override
  State<ReciterDownloadsPage> createState() => _ReciterDownloadsPageState();
}

class _ReciterDownloadsPageState extends State<ReciterDownloadsPage> {
  late final ReciterDownloadsPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = serviceLocator.get<ReciterDownloadsPresenter>(
      param1: widget.reciter,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.backgroundColor,
      appBar: CustomAppBar(title: '${widget.reciter.name} Downloads'),
      body: PresentableWidgetBuilder(
        presenter: _presenter,
        builder: () {
          final state = _presenter.currentUiState;

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(sixteenPx),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(twelvePx),
                      decoration: BoxDecoration(
                        color: colors.cardBgColor,
                        border: Border.all(
                          color: colors.borderColor,
                          width: onePx,
                        ),
                        borderRadius: BorderRadius.circular(twelvePx),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(eightPx),
                            child: Image.asset(
                              widget.reciter.imagePath ??
                                  'assets/images/reciters/dummy_reciter.png',
                              width: fortyPx,
                              height: fortyPx,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: fortyPx,
                                  height: fortyPx,
                                  color: colors.borderColor,
                                  child: Icon(
                                    Icons.person_rounded,
                                    color: colors.textSecondaryColor,
                                  ),
                                );
                              },
                            ),
                          ),
                          gapW12,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.reciter.name,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                gapH4,
                                Text(
                                  '${state.downloadedCount}/114 downloaded',
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: colors.textSecondaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            state.isReciterDatabaseDownloaded
                                ? Icons.storage_rounded
                                : Icons.cloud_download_rounded,
                            color: colors.primaryColor.withValues(alpha: 0.7),
                          ),
                        ],
                      ),
                    ),
                    gapH12,
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: state.isDownloadingAll
                                ? null
                                : () => _presenter.downloadAll(),
                            icon: Icon(Icons.download_rounded),
                            label: Text('Download All'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: colors.primaryColor,
                              side: BorderSide(
                                color: colors.primaryColor.withValues(
                                  alpha: 0.4,
                                ),
                              ),
                            ),
                          ),
                        ),
                        gapW12,
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed:
                                state.isDownloadingAll ||
                                    state.currentDownloadingSurahId != null
                                ? () => _presenter.cancelDownloads()
                                : null,
                            icon: Icon(Icons.close_rounded),
                            label: Text('Cancel'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: colors.textSecondaryColor,
                              side: BorderSide(color: colors.borderColor),
                            ),
                          ),
                        ),
                      ],
                    ),
                    gapH12,
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _presenter.searchController,
                            decoration: InputDecoration(
                              hintText: 'Search surah...',
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: colors.textSecondaryColor,
                              ),
                              suffixIcon: state.searchQuery.isNotEmpty
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.clear_rounded,
                                        color: colors.textSecondaryColor,
                                      ),
                                      onPressed: () {
                                        _presenter.searchController.clear();
                                      },
                                    )
                                  : null,
                              filled: true,
                              fillColor: colors.cardBgColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(twelvePx),
                                borderSide: BorderSide(
                                  color: colors.borderColor,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(twelvePx),
                                borderSide: BorderSide(
                                  color: colors.borderColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(twelvePx),
                                borderSide: BorderSide(
                                  color: colors.primaryColor,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: twelvePx,
                                vertical: twelvePx,
                              ),
                            ),
                          ),
                        ),
                        gapW12,
                        IconButton(
                          tooltip: state.isReciterDatabaseDownloaded
                              ? 'Reciter DB downloaded'
                              : 'Download reciter DB',
                          onPressed: state.isReciterDatabaseDownloaded
                              ? null
                              : () => _presenter.ensureReciterDatabase(),
                          icon: Icon(
                            state.isReciterDatabaseDownloaded
                                ? Icons.check_circle_rounded
                                : Icons.download_for_offline_rounded,
                            color: state.isReciterDatabaseDownloaded
                                ? colors.primaryColor
                                : colors.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: state.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: colors.primaryColor,
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: twelvePx),
                        itemCount: state.filteredSurahs.length,
                        itemBuilder: (context, index) {
                          final surah = state.filteredSurahs[index];
                          final surahId = surah.serial;
                          final isDownloaded = state.isSurahDownloaded(surahId);
                          final progress = state.progressFor(surahId);
                          final isDownloading =
                              state.currentDownloadingSurahId == surahId ||
                              (progress != null);

                          return Container(
                            margin: EdgeInsets.only(bottom: twelvePx),
                            padding: EdgeInsets.all(twelvePx),
                            decoration: BoxDecoration(
                              color: colors.cardBgColor,
                              borderRadius: BorderRadius.circular(twelvePx),
                              border: Border.all(
                                color: colors.borderColor,
                                width: onePx,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: thirtyTwoPx,
                                  height: thirtyTwoPx,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: colors.primaryColor.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      eightPx,
                                    ),
                                  ),
                                  child: Text(
                                    surahId.toString(),
                                    style: context.textTheme.bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: colors.primaryColor,
                                        ),
                                  ),
                                ),
                                gapW12,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        QuranUtils.getTranslatedSurahName(
                                          surahNumber: surah.serial,
                                          context: context,
                                        ),
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      gapH4,
                                      Text(
                                        '${surah.type} • ${surah.totalAyah} verses',
                                        style: context.textTheme.bodySmall
                                            ?.copyWith(
                                              color: colors.textSecondaryColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isDownloaded)
                                  IconButton(
                                    tooltip: 'Delete',
                                    onPressed: () =>
                                        _presenter.deleteSurah(surahId),
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      color: colors.primaryColor.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  )
                                else if (isDownloading)
                                  SizedBox(
                                    width: twentyFourPx,
                                    height: twentyFourPx,
                                    child: CircularProgressIndicator(
                                      value: progress,
                                      color: colors.primaryColor,
                                      strokeWidth: threePx,
                                    ),
                                  )
                                else
                                  IconButton(
                                    tooltip: 'Download',
                                    onPressed: () =>
                                        _presenter.downloadSurah(surahId),
                                    icon: Icon(
                                      Icons.download_rounded,
                                      color: colors.primaryColor.withValues(
                                        alpha: 0.8,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
