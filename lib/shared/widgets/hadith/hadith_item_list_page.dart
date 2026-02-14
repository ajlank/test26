import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/widgets/hexagonal_avatar.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

class HadithItemListPage<T> extends StatefulWidget {
  const HadithItemListPage({
    super.key,
    required this.title,
    this.subTitle,
    required this.items,
    required this.searchHint,
    required this.getId,
    required this.getTitle,
    required this.getSubtitle,
    required this.onItemTap,
    this.onSearchChanged,
    this.isLoading = false,
    this.shimmerWidget,
    this.itemVerticalPadding = sixPx,
  });

  final String title;
  final String? subTitle;
  final List<T> items;
  final String searchHint;
  final String Function(T item) getId;
  final String Function(T item) getTitle;
  final String? Function(T item) getSubtitle;
  final void Function(BuildContext context, T item) onItemTap;
  final void Function(String query)? onSearchChanged;
  final bool isLoading;
  final Widget? shimmerWidget;
  final double itemVerticalPadding;

  @override
  State<HadithItemListPage<T>> createState() => _HadithItemListPageState<T>();
}

class _HadithItemListPageState<T> extends State<HadithItemListPage<T>> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _searchController.text.isNotEmpty
        ? _searchController.text
        : '';
    widget.onSearchChanged?.call(query);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title, subTitle: widget.subTitle),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final contextColor = context.colors;

    if (widget.isLoading && widget.shimmerWidget != null) {
      return widget.shimmerWidget!;
    }

    if (widget.items.isEmpty && _searchController.text.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: context.textTheme.bodyLarge,
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: tenPx,
            ),
            child: UserInputField(
              textEditingController: _searchController,
              hintText: widget.searchHint,
              prefixIconPath: SvgPath.icSearch,
              prefixIconColor: Theme.of(context).hintColor,
              showSuffixIcon: false,
              suffixIconPath: SvgPath.icSearch,
              borderColor: contextColor.primaryColor10,
              borderWidth: onePx,
              fillColor: contextColor.cardBgColor,
            ),
          ),
        ),

        // No results message when filtering
        if (widget.items.isEmpty && _searchController.text.isNotEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                context.l10n.noResultsFound,
                style: context.textTheme.bodyLarge,
              ),
            ),
          ),

        // Item list
        if (widget.items.isNotEmpty)
          SliverPadding(
            padding: paddingH12,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = widget.items[index];
                return _buildItemTile(context, item, contextColor);
              }, childCount: widget.items.length),
            ),
          ),

        const SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  Widget _buildItemTile(BuildContext context, T item, dynamic contextColor) {
    final String? subtitle = widget.getSubtitle(item);
    final String titleText = widget.getTitle(item);
    final TextStyle? titleStyle = context.textTheme.titleMedium?.copyWith(
      fontSize: context.titleMediumFontSize,
      fontWeight: FontWeight.w600,
      color: contextColor.textPrimaryColor,
    );

    return Container(
      margin: paddingBottom10,
      decoration: BoxDecoration(
        color: contextColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            FocusScope.of(
              context,
            ).unfocus(disposition: UnfocusDisposition.scope);
            widget.onItemTap(context, item);
          },
          borderRadius: radius12,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: widget.itemVerticalPadding + eightPx,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate available width for text (total - hex - gap)
                final textWidth = constraints.maxWidth - fortyTwoPx - sixteenPx;

                // Check if title exceeds one line
                final textPainter = TextPainter(
                  text: TextSpan(text: titleText, style: titleStyle),
                  maxLines: 1,
                  textDirection: TextDirection.ltr,
                )..layout(maxWidth: textWidth);

                final isMultiLine = textPainter.didExceedMaxLines;

                // Top align if: has subtitle OR title is multi-line
                // Center align if: no subtitle AND single-line title
                final shouldTopAlign = subtitle != null || isMultiLine;

                return Row(
                  crossAxisAlignment: shouldTopAlign
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    HexagonalAvatar(
                      text: widget.getId(item),
                      size: fortyTwoPx,
                      textColor: Colors.white,
                      hexagonColor: context.colors.hadithHexColor,
                      hexagonOpacity: 1.0,
                    ),
                    gapW16,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(titleText, style: titleStyle),
                          if (subtitle != null) ...[
                            gapH8,
                            Text(
                              subtitle,
                              style: context.textTheme.bodySmall?.copyWith(
                                fontSize: context.bodySmallFontSize,
                                fontWeight: FontWeight.w500,
                                color: contextColor.subTitleColor,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
