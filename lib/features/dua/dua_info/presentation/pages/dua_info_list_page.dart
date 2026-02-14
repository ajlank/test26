import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_info/domain/entities/dua_info_entity.dart';
import 'package:one_ummah/features/dua/dua_info/presentation/widgets/dua_info_card.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/feedback/customizable_feedback_widget.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

class DuaInfoListPage extends StatefulWidget {
  const DuaInfoListPage({super.key});

  @override
  State<DuaInfoListPage> createState() => _DuaInfoListPageState();
}

class _DuaInfoListPageState extends State<DuaInfoListPage> {
  final TextEditingController _searchController = TextEditingController();
  List<DuaInfoEntity> _filteredList = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredList = DuaInfoDemoData.getAllDuaInfo();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _filteredList = DuaInfoDemoData.searchDuaInfo(query);
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: context.l10n.duaInfo),
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: paddingH12,
        child: CustomScrollView(
          slivers: [
            // Search bar
            SliverToBoxAdapter(
              child: Column(
                children: [
                  gapH10,
                  UserInputField(
                    textEditingController: _searchController,
                    hintText: _getSearchHint(context),
                    prefixIconPath: SvgPath.icSearch,
                    prefixIconColor: themeColor.subTitleColor,
                    borderColor: themeColor.borderColor,
                    keyboardType: TextInputType.text,
                    showSuffixIcon: _searchQuery.isNotEmpty,
                    onChanged: _onSearchChanged,
                    onTapSuffixIcon: _clearSearch,
                    borderWidth: onePx,
                    fillColor: themeColor.cardBgColor,
                  ),
                  gapH10,
                ],
              ),
            ),
            // List or empty state
            if (_filteredList.isEmpty)
              SliverFillRemaining(
                child: Padding(
                  padding: EdgeInsets.only(bottom: oneHundredPx),
                  child: _buildEmptyState(context),
                ),
              )
            else ...[
              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final duaInfo = _filteredList[index];
                  return DuaInfoCard(duaInfo: duaInfo);
                }, childCount: _filteredList.length),
              ),
              const SliverToBoxAdapter(child: SafeArea(child: gapH20Pixels)),
            ],
          ],
        ),
      ),
    );
  }

  String _getSearchHint(BuildContext context) {
    // Use a simple search hint since searchDuaInformation might not exist
    return '${context.l10n.duaInfo} ${context.l10n.dua}...';
  }

  Widget _buildEmptyState(BuildContext context) {
    return CustomizableFeedbackWidget(
      svgPath: SvgPath.icBoxSearch,
      messageTitle: context.l10n.noDataAvailable,
      messageDescription: 'Try a different search term',
    );
  }
}
