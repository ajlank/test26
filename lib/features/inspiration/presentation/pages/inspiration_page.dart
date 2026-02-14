import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_item.dart';
import 'package:one_ummah/features/inspiration/domain/entities/inspiration_sample_data.dart';
import 'package:one_ummah/features/inspiration/presentation/pages/inspiration_detail_page.dart';
import 'package:one_ummah/features/inspiration/presentation/widgets/inspiration_card.dart';
import 'package:one_ummah/features/inspiration/presentation/widgets/inspiration_category_chips.dart';
import 'package:one_ummah/features/inspiration/presentation/widgets/inspiration_story_circle.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class InspirationPage extends StatefulWidget {
  const InspirationPage({super.key});

  @override
  State<InspirationPage> createState() => _InspirationPageState();
}

class _InspirationPageState extends State<InspirationPage> {
  InspirationCategory _selectedCategory = InspirationCategory.all;
  final Set<String> _favoriteIds = {};

  List<InspirationItem> get _filteredItems {
    if (_selectedCategory == InspirationCategory.all) {
      return InspirationSampleData.items;
    }
    return InspirationSampleData.items
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  void _onCategorySelected(InspirationCategory category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _onStoryTap(InspirationStory story) {
    final relatedItems = InspirationSampleData.items
        .where((item) =>
            item.title.toLowerCase().contains(story.title.toLowerCase()) ||
            story.title.toLowerCase().contains(item.category.label.toLowerCase()))
        .toList();

    if (relatedItems.isNotEmpty) {
      _openDetailPage(relatedItems.first);
    }
  }

  void _openDetailPage(InspirationItem item) {
    context.navigatorPush(InspirationDetailPage(item: item));
  }

  void _toggleFavorite(String itemId) {
    setState(() {
      if (_favoriteIds.contains(itemId)) {
        _favoriteIds.remove(itemId);
      } else {
        _favoriteIds.add(itemId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gapH16,
            InspirationStoriesRow(
              stories: InspirationSampleData.stories,
              onStoryTap: _onStoryTap,
            ),
            gapH16,
            InspirationCategoryChips(
              selectedCategory: _selectedCategory,
              onCategorySelected: _onCategorySelected,
            ),
            gapH16,
            _buildMasonryGrid(context),
            gapH24,
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.only(left: sixteenPx),
          child: Icon(
            Icons.arrow_back_ios,
            color: AppColor.textPrimaryColorLight,
            size: twentyFourPx,
          ),
        ),
      ),
      title: Text(
        'Inspiration',
        style: TextStyle(
          fontSize: context.titleLargeFontSize,
          fontWeight: FontWeight.w700,
          color: AppColor.textPrimaryColorLight,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: sixteenPx),
          child: GestureDetector(
            onTap: () {
              // TODO: Implement bookmarks page
            },
            behavior: HitTestBehavior.opaque,
            child: SvgImage(
              SvgPath.icBookmarkOutline,
              width: twentyFourPx,
              height: twentyFourPx,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMasonryGrid(BuildContext context) {
    final items = _filteredItems;

    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(thirtyTwoPx),
        child: Center(
          child: Text(
            'No inspirations found for this category',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              color: AppColor.textSecondaryColorLight,
            ),
          ),
        ),
      );
    }

    final leftColumnItems = <InspirationItem>[];
    final rightColumnItems = <InspirationItem>[];

    for (int i = 0; i < items.length; i++) {
      if (i % 2 == 0) {
        leftColumnItems.add(items[i]);
      } else {
        rightColumnItems.add(items[i]);
      }
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              children: leftColumnItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final height = _getCardHeight(index * 2);
                return Padding(
                  padding: EdgeInsets.only(bottom: twelvePx),
                  child: SizedBox(
                    height: height,
                    child: InspirationCard(
                      item: item,
                      isFavorite: _favoriteIds.contains(item.id),
                      onTap: () => _openDetailPage(item),
                      onFavoriteTap: () => _toggleFavorite(item.id),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          gapW12,
          Expanded(
            child: Column(
              children: rightColumnItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final height = _getCardHeight(index * 2 + 1);
                return Padding(
                  padding: EdgeInsets.only(bottom: twelvePx),
                  child: SizedBox(
                    height: height,
                    child: InspirationCard(
                      item: item,
                      isFavorite: _favoriteIds.contains(item.id),
                      onTap: () => _openDetailPage(item),
                      onFavoriteTap: () => _toggleFavorite(item.id),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  double _getCardHeight(int index) {
    final heights = [200.0, 240.0, 180.0, 220.0, 190.0, 250.0, 210.0, 230.0];
    return heights[index % heights.length];
  }
}
