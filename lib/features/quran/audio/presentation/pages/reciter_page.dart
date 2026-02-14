import 'package:flutter/material.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/presentation/pages/reciter_downloads_page.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/widgets/reciter_list_item.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Page for selecting a Quran reciter
class ReciterPage extends StatefulWidget {
  const ReciterPage({super.key});

  @override
  State<ReciterPage> createState() => _ReciterPageState();
}

class _ReciterPageState extends State<ReciterPage> {
  late final ReciterPresenter _reciterPresenter;
  late final AudioPresenter _audioPresenter;

  @override
  void initState() {
    super.initState();
    _reciterPresenter = locate<ReciterPresenter>();
    _audioPresenter = locate<AudioPresenter>();
  }

  void _onReciterSelected(ReciterEntity reciter) async {
    await _reciterPresenter.selectReciter(reciter);
    await _audioPresenter.selectReciter(reciter);
    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _openDownloads(ReciterEntity reciter) async {
    await context.navigatorPush(ReciterDownloadsPage(reciter: reciter));
    await _reciterPresenter.loadDownloadCounts();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.backgroundColor,
      appBar: const CustomAppBar(title: 'Select Reciter'),
      body: PresentableWidgetBuilder(
        presenter: _reciterPresenter,
        builder: () {
          final state = _reciterPresenter.currentUiState;

          return Column(
            children: [
              // Search bar
              Padding(
                padding: EdgeInsets.all(sixteenPx),
                child: TextField(
                  controller: _reciterPresenter.searchController,
                  decoration: InputDecoration(
                    hintText: 'Search reciter...',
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
                            onPressed: () => _reciterPresenter.clearSearch(),
                          )
                        : null,
                    filled: true,
                    fillColor: colors.cardBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(twelvePx),
                      borderSide: BorderSide(color: colors.borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(twelvePx),
                      borderSide: BorderSide(color: colors.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(twelvePx),
                      borderSide: BorderSide(color: colors.primaryColor),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: twelvePx,
                      vertical: twelvePx,
                    ),
                  ),
                ),
              ),
              // Reciter list
              Expanded(
                child: state.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: colors.primaryColor,
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: twelvePx),
                        itemCount: state.filteredReciters.length,
                        itemBuilder: (context, index) {
                          final reciter = state.filteredReciters[index];
                          final isSelected =
                              reciter.id == state.selectedReciter.id;
                          final downloadCount = state.getDownloadCount(
                            reciter.id,
                          );

                          return Padding(
                            padding: EdgeInsets.only(bottom: twelvePx),
                            child: ReciterListItem(
                              reciter: reciter,
                              isSelected: isSelected,
                              downloadCount: downloadCount,
                              onTap: () => _onReciterSelected(reciter),
                              onDownloadTap: () => _openDownloads(reciter),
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
