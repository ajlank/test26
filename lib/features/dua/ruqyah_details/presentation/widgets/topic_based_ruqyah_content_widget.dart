import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/widgets/ruqyah_topic_card_widget.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/headers/content_section_header.dart';
import 'package:one_ummah/shared/external_libs/dua_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class TopicBasedRuqyahContent extends StatefulWidget {
  final String subcategoryName;
  final List<RuqyahDetailEntity> subcategoryDetails;
  final String? searchQuery;
  final RuqyahDetailsPresenter presenter;
  final int? initialTopicId;
  final double topPadding;
  final double bottomPadding;
  final double translationFontSize;
  final double arabicFontSize;

  const TopicBasedRuqyahContent({
    super.key,
    required this.subcategoryName,
    required this.subcategoryDetails,
    this.searchQuery,
    required this.presenter,
    this.initialTopicId,
    this.topPadding = 0,
    this.bottomPadding = 0,
    required this.translationFontSize,
    required this.arabicFontSize,
  });

  @override
  State<TopicBasedRuqyahContent> createState() =>
      _TopicBasedRuqyahContentState();
}

class _TopicBasedRuqyahContentState extends State<TopicBasedRuqyahContent> {
  late final ItemScrollController _itemScrollController;
  late final ItemPositionsListener _positionsListener;
  bool _hasScrolledToTopic = false;
  int _scrollRetryCount = 0;
  static const _maxScrollRetries = 5;

  Map<String, List<RuqyahDetailEntity>>? _cachedTopicGroups;
  List<RuqyahDetailEntity>? _lastDetails;

  @override
  void initState() {
    super.initState();
    _itemScrollController = ItemScrollController();
    _positionsListener = ItemPositionsListener.create();
    if (widget.initialTopicId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToTopic(widget.initialTopicId!);
      });
    }
  }

  @override
  void didUpdateWidget(covariant TopicBasedRuqyahContent oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Map<String, List<RuqyahDetailEntity>> _getTopicGroups() {
    if (_cachedTopicGroups != null &&
        _lastDetails == widget.subcategoryDetails) {
      return _cachedTopicGroups!;
    }
    _lastDetails = widget.subcategoryDetails;
    _cachedTopicGroups = {};
    for (final detail in widget.subcategoryDetails) {
      final topicName = (detail.topicName?.isNotEmpty == true)
          ? detail.topicName!
          : 'Topic';
      _cachedTopicGroups!.putIfAbsent(topicName, () => []).add(detail);
    }
    return _cachedTopicGroups!;
  }

  int? _findTopicIndex(
    int topicId,
    Map<String, List<RuqyahDetailEntity>> topicGroups,
  ) {
    int currentIndex = 0;
    for (final entry in topicGroups.entries) {
      // Check both topicId and id since DuaEntity.id is passed as initialTopicId
      if (entry.value.any((d) => d.topicId == topicId || d.id == topicId)) {
        return currentIndex;
      }
      currentIndex++;
    }
    return null;
  }

  void _scrollToTopic(int topicId) {
    if (_hasScrolledToTopic || _scrollRetryCount >= _maxScrollRetries) {
      return;
    }

    final topicGroups = _getTopicGroups();
    final index = _findTopicIndex(topicId, topicGroups);

    if (index != null && _itemScrollController.isAttached) {
      // Calculate alignment to position topic below the app bar
      final mediaQuery = MediaQuery.of(context);
      final viewportHeight = mediaQuery.size.height;
      final topOffset = widget.topPadding + eightPx;
      final alignment = (topOffset / viewportHeight).clamp(0.0, 0.1);

      _itemScrollController.scrollTo(
        index: index + 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        alignment: alignment,
      );
      _hasScrolledToTopic = true;
    } else {
      _scrollRetryCount++;
      Future.delayed(const Duration(milliseconds: 50), () {
        if (mounted) _scrollToTopic(topicId);
      });
    }
  }

  Widget _buildSectionHeader(double fontSize) {
    final locale = AppLocalizations.of(context)!;
    return ContentSectionHeader(
      label: locale.section,
      value: widget.subcategoryName,
      fontSizeOverride: fontSize,
      margin: EdgeInsets.zero,
    );
  }

  Widget _buildTopicContainer(
    BuildContext context,
    String topicName,
    List<RuqyahDetailEntity> topicDetails,
    double translationFontSize,
    double arabicFontSize,
  ) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final locale = AppLocalizations.of(context)!;

    Widget buildTitle() {
      return Text(
        '${locale.topic}: $topicName',
        style: textTheme.titleMedium?.copyWith(
          fontSize: translationFontSize + 2,
          fontWeight: FontWeight.w600,
          color: colors.titleColor,
        ),
      );
    }

    final cardBody = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: fifteenPx,
            right: fifteenPx,
            top: fifteenPx,
          ),
          child: buildTitle(),
        ),
        gapH12,
        RuqyahTopicCard(
          topicDetails: topicDetails,
          searchQuery: widget.searchQuery,
          translationFontSize: translationFontSize,
          arabicFontSize: arabicFontSize,
        ),
      ],
    );

    return _wrapWithCard(context, cardBody);
  }

  Widget _wrapWithCard(BuildContext context, Widget child) {
    final colors = context.colors;
    final cardContent = Container(
      margin: EdgeInsets.only(bottom: tenPx),
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: radius12,
      ),
      child: child,
    );

    return _wrapWithResponsiveWidth(context: context, child: cardContent);
  }

  Widget _wrapWithResponsiveWidth({
    required BuildContext context,
    required Widget child,
  }) {
    return Padding(padding: paddingH12, child: child);
  }

  @override
  Widget build(BuildContext context) {
    final topicGroups = _getTopicGroups();
    final topicEntries = topicGroups.entries.toList(growable: false);
    final itemCount = topicEntries.length + 1;

    final scrollableList = ScrollablePositionedList.builder(
      padding: EdgeInsets.only(top: eightPx, bottom: widget.bottomPadding),
      itemCount: itemCount,
      itemScrollController: _itemScrollController,
      itemPositionsListener: _positionsListener,
      physics: const ClampingScrollPhysics(),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            children: [
              SizedBox(height: widget.topPadding),
              _buildSectionHeader(widget.translationFontSize),
              gapH12,
            ],
          );
        }
        final entry = topicEntries[index - 1];
        return _buildTopicContainer(
          context,
          entry.key,
          entry.value,
          widget.translationFontSize,
          widget.arabicFontSize,
        );
      },
    );

    return DuaPositionedScrollBar(
      listView: scrollableList,
      controller: _itemScrollController,
      showScrollBar: itemCount > 1,
      useSmoothScrolling: true,
    );
  }
}
