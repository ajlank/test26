import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/components/sliders/horizontal_scrollbar.dart';

/// Configuration for the SlideViewWithIndicator widget
class SlideViewConfig<T> {
  /// List of items to display
  final List<T> items;

  /// Page controller for managing page view
  final PageController pageController;

  /// Bottom padding for content
  final double bottomPadding;

  /// Top padding for content (to account for app bar)
  final double topPadding;

  /// Header label (e.g., "Section", "Chapter")
  final String headerLabel;

  /// Color for the header label
  final Color headerLabelColor;

  /// Name of the subcategory to display
  final String subCategoryName;

  /// Optional footnote text to display below the header
  final String? headerFootNote;

  /// Current slide index
  final int currentSlideIndex;

  /// Whether to show the slider overlay
  final bool showSliderOverlay;

  /// Currently viewed item in the slider
  final T? currentlyViewedItem;

  /// Primary color for animations (used in page number indicator)
  final Color primaryColor;

  /// Function to extract ID from an item
  final int Function(T) getItemId;

  /// Function to extract name from an item
  final String Function(T) getItemName;

  /// Callback when slider overlay visibility should change
  final void Function(bool) onSliderOverlayVisibilityChanged;

  /// Callback when currently viewed item should update
  final void Function(double?) onCurrentlyViewedItemUpdate;

  /// Builder function for creating content widgets
  final Widget Function(BuildContext, T, int) itemBuilder;

  /// Audio player height (0 when no player or player is hidden)
  final double audioPlayerHeight;

  /// Extra top gap between app bar and section header (for Dua pages)
  final double extraTopGap;

  /// Optional custom header builder to replace default ContentSectionHeader
  /// Receives current slide index and returns a header widget
  final Widget Function(int currentIndex)? customHeaderBuilder;

  /// Callback when page changes (swipe/drag)
  /// This is critical for keeping the header in sync with the current slide
  final void Function(int index)? onPageChanged;

  const SlideViewConfig({
    required this.items,
    required this.pageController,
    required this.bottomPadding,
    required this.topPadding,
    required this.headerLabel,
    required this.headerLabelColor,
    required this.subCategoryName,
    this.headerFootNote,
    required this.currentSlideIndex,
    required this.showSliderOverlay,
    required this.currentlyViewedItem,
    required this.primaryColor,
    required this.getItemId,
    required this.getItemName,
    required this.onSliderOverlayVisibilityChanged,
    required this.onCurrentlyViewedItemUpdate,
    required this.itemBuilder,
    this.audioPlayerHeight = 0,
    this.extraTopGap = 0,
    this.customHeaderBuilder,
    this.onPageChanged,
  });
}

/// Generic stateful widget for slide view with animated number indicator
/// Can be used for any type of content (Dua, Hadith, etc.)
class SlideViewWithIndicator<T> extends StatefulWidget {
  const SlideViewWithIndicator({super.key, required this.config});

  final SlideViewConfig<T> config;

  @override
  State<SlideViewWithIndicator<T>> createState() =>
      _SlideViewWithIndicatorState<T>();
}

class _SlideViewWithIndicatorState<T> extends State<SlideViewWithIndicator<T>> {
  /// Builds the label for the slider overlay
  Widget _buildSliderOverlayLabel(BuildContext context) {
    final overlayItem = widget.config.currentlyViewedItem ?? _getCurrentItem();

    String labelText;
    if (overlayItem != null) {
      final itemId = widget.config.getItemId(overlayItem);
      if (itemId > 0) {
        labelText = itemId.toString();
      } else {
        final name = widget.config.getItemName(overlayItem).trim();
        if (name.isNotEmpty) {
          labelText = name;
        } else {
          labelText = (widget.config.currentSlideIndex + 1).toString();
        }
      }
    } else {
      labelText = (widget.config.currentSlideIndex + 1).toString();
    }

    return Text(
      labelText,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontSize: MediaQuery.of(context).size.width * 0.1 * 0.9,
        color: Colors.white,
      ),
      textAlign: TextAlign.center,
    );
  }

  /// Gets the current item based on the current slide index
  T? _getCurrentItem() {
    final items = widget.config.items;
    if (items.isEmpty) return null;

    final index = widget.config.currentSlideIndex.clamp(0, items.length - 1);
    return items[index];
  }

  @override
  Widget build(BuildContext context) {
    final config = widget.config;

    return Stack(
      children: [
        // PageView with items (without scrollbar wrapper)
        DuaHorizontalScrollbar(
          controller: config.pageController,
          showTrackOnHover: true,
          bottomOffset: config.bottomPadding,
          audioPlayerHeight: config.audioPlayerHeight,
          notificationPredicate: (notification) {
            // Ignore scroll end notifications to prevent unnecessary updates
            if (notification is ScrollEndNotification) return false;

            // Update the currently viewed item while scrolling
            final currentPage = config.pageController.hasClients
                ? config.pageController.page
                : null;

            config.onCurrentlyViewedItemUpdate(currentPage);
            return true;
          },
          onDragStart: () {
            // Show overlay when user starts dragging the scrollbar
            config.onSliderOverlayVisibilityChanged(true);

            // Set initial item
            final currentPage = config.pageController.hasClients
                ? config.pageController.page
                : config.currentSlideIndex.toDouble();
            config.onCurrentlyViewedItemUpdate(currentPage);
          },
          onDragEnd: () {
            // Hide overlay when user stops dragging
            config.onSliderOverlayVisibilityChanged(false);
          },
          child: PageView.builder(
            controller: config.pageController,
            itemCount: config.items.length,
            onPageChanged: config.onPageChanged,
            itemBuilder: (context, index) {
              final item = config.items[index];
              return SingleChildScrollView(
                // Top and bottom padding for content
                padding: EdgeInsets.only(
                  top: config.topPadding + config.extraTopGap,
                  bottom: config.bottomPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section Header - now scrolls with content
                    // Use 'index' (actual page index) instead of config.currentSlideIndex
                    // to ensure header stays in sync with the visible slide
                    config.customHeaderBuilder != null
                        ? config.customHeaderBuilder!(index)
                        : ContentSectionHeader(
                            label: config.headerLabel,
                            value: config.subCategoryName,
                            labelColor: config.headerLabelColor,
                            horizontalPadding: twelvePx,
                            internalPadding: paddingH17V20,
                            enforceMinHeight: false,
                            margin: EdgeInsets.zero,
                            footNote: config.headerFootNote,
                          ),
                    twelvePx.height,
                    // Content
                    config.itemBuilder(context, item, index),
                  ],
                ),
              );
            },
          ),
        ),
        // Slider overlay - shows only when dragging the scrollbar
        if (config.showSliderOverlay)
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 200),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Opacity(opacity: value, child: child);
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.32,
                    height: MediaQuery.of(context).size.width * 0.32,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black.withValues(alpha: 0.75),
                    ),
                    alignment: Alignment.center,
                    child: _buildSliderOverlayLabel(context),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
