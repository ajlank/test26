import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';
import 'package:one_ummah/features/names_of_allah/presentation/presenter/names_of_allah_presenter.dart';
import 'package:one_ummah/features/names_of_allah/presentation/presenter/names_of_allah_ui_state.dart';
import 'package:one_ummah/features/names_of_allah/presentation/pages/allah_name_detail_page.dart';
import 'package:one_ummah/features/names_of_allah/presentation/widgets/allah_name_grid_card.dart';
import 'package:one_ummah/features/names_of_allah/presentation/widgets/allah_name_list_card.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar_widget.dart';

class NamesOfAllahPage extends StatefulWidget {
  const NamesOfAllahPage({super.key});

  @override
  State<NamesOfAllahPage> createState() => _NamesOfAllahPageState();
}

class _NamesOfAllahPageState extends State<NamesOfAllahPage> {
  @override
  void dispose() {
    dislocate<NamesOfAllahPresenter>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final presenter = locate<NamesOfAllahPresenter>();
    final contextColor = context.colors;

    return PresentableWidgetBuilder<NamesOfAllahPresenter>(
      presenter: presenter,
      builder: () {
        final uiState = presenter.currentUiState;

        return Scaffold(
          backgroundColor: contextColor.namesOfAllahBodyBgColor,
          appBar: CustomAppBar(
            title: '99 Names of Allah',
            centerTitle: true,
            backgroundColor: contextColor.namesOfAllahBodyBgColor,
            actions: [
              GestureDetector(
                onTap: presenter.toggleViewMode,
                child: Padding(
                  padding: const EdgeInsets.only(right: sixteenPx),
                  child: SvgPicture.asset(
                    uiState.viewMode == ViewMode.list
                        ? SvgPath.appsSvg
                        : SvgPath.icListView,
                    width: twentyTwoPx,
                    height: twentyTwoPx,
                    colorFilter: ColorFilter.mode(
                      contextColor.namesOfAllahIconColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: uiState.isLoading
              ? const Center(child: CircularProgressIndicator())
              : _buildContent(context, uiState, presenter),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    NamesOfAllahUiState uiState,
    NamesOfAllahPresenter presenter,
  ) {
    if (uiState.names.isEmpty) {
      return const Center(child: Text('No names found'));
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      child: uiState.viewMode == ViewMode.grid
          ? _buildGridView(context, uiState.names)
          : _buildListView(context, uiState.names),
    );
  }

  Widget _buildListView(BuildContext context, List<AllahNameEntity> names) {
    return ListView.builder(
      key: const ValueKey('list_view'),
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: sixteenPx,
      ),
      itemCount: names.length,
      itemBuilder: (context, index) {
        return AllahNameListCard(
          name: names[index],
          onTap: () => _navigateToDetail(context, names[index]),
        );
      },
    );
  }

  Widget _buildGridView(BuildContext context, List<AllahNameEntity> names) {
    return GridView.builder(
      key: const ValueKey('grid_view'),
      padding: const EdgeInsets.all(sixteenPx),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: twelvePx,
        mainAxisSpacing: twelvePx,
        childAspectRatio: 0.95,
      ),
      itemCount: names.length,
      itemBuilder: (context, index) {
        return AllahNameGridCard(
          name: names[index],
          onTap: () => _navigateToDetail(context, names[index]),
        );
      },
    );
  }

  void _navigateToDetail(BuildContext context, AllahNameEntity name) {
    context.navigatorPush(AllahNameDetailPage(name: name));
  }
}
