import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/element_registry.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/item_positions_listener.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/item_positions_notifier.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/scroll_view.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/src/wrapping.dart';

class PositionedList extends StatefulWidget {
  const PositionedList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.separatorBuilder,
    this.controller,
    this.itemPositionsNotifier,
    this.positionedIndex = 0,
    this.alignment = 0,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.shrinkWrap = false,
    this.physics,
    this.padding,
    this.cacheExtent,
    this.semanticChildCount,
    this.addSemanticIndexes = true,
    this.addRepaintBoundaries = true,
    this.addAutomaticKeepAlives = true,
  }) : assert((positionedIndex == 0) || (positionedIndex < itemCount));

  final int itemCount;

  final IndexedWidgetBuilder itemBuilder;

  final IndexedWidgetBuilder? separatorBuilder;

  final ScrollController? controller;

  final ItemPositionsNotifier? itemPositionsNotifier;

  final int positionedIndex;

  final double alignment;

  final Axis scrollDirection;

  final bool reverse;

  final bool shrinkWrap;

  final ScrollPhysics? physics;

  final double? cacheExtent;

  final int? semanticChildCount;

  final bool addSemanticIndexes;

  final EdgeInsets? padding;

  final bool addRepaintBoundaries;

  final bool addAutomaticKeepAlives;

  @override
  State<StatefulWidget> createState() => _PositionedListState();
}

class _PositionedListState extends State<PositionedList> {
  final Key _centerKey = UniqueKey();

  final registeredElements = ValueNotifier<Set<Element>?>(null);
  late final ScrollController scrollController;

  bool updateScheduled = false;

  @override
  void initState() {
    super.initState();
    scrollController = widget.controller ?? ScrollController();
    scrollController.addListener(_schedulePositionNotificationUpdate);
    _schedulePositionNotificationUpdate();
  }

  @override
  void dispose() {
    scrollController.removeListener(_schedulePositionNotificationUpdate);
    super.dispose();
  }

  @override
  void didUpdateWidget(PositionedList oldWidget) {
    super.didUpdateWidget(oldWidget);
    _schedulePositionNotificationUpdate();
  }

  @override
  Widget build(BuildContext context) => RegistryWidget(
    elementNotifier: registeredElements,
    child: UnboundedCustomScrollView(
      anchor: widget.alignment,
      center: _centerKey,
      controller: scrollController,
      scrollDirection: widget.scrollDirection,
      reverse: widget.reverse,
      cacheExtent: widget.cacheExtent,
      physics: widget.physics,
      shrinkWrap: widget.shrinkWrap,
      semanticChildCount: widget.semanticChildCount ?? widget.itemCount,
      slivers: <Widget>[
        if (widget.positionedIndex > 0)
          SliverPadding(
            padding: _leadingSliverPadding,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => widget.separatorBuilder == null
                    ? _buildItem(widget.positionedIndex - (index + 1))
                    : _buildSeparatedListElement(
                        2 * widget.positionedIndex - (index + 1),
                      ),
                childCount: widget.separatorBuilder == null
                    ? widget.positionedIndex
                    : 2 * widget.positionedIndex,
                addSemanticIndexes: false,
                addRepaintBoundaries: widget.addRepaintBoundaries,
                addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
              ),
            ),
          ),
        SliverPadding(
          key: _centerKey,
          padding: _centerSliverPadding,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => widget.separatorBuilder == null
                  ? _buildItem(index + widget.positionedIndex)
                  : _buildSeparatedListElement(
                      index + 2 * widget.positionedIndex,
                    ),
              childCount: widget.itemCount != 0 ? 1 : 0,
              addSemanticIndexes: false,
              addRepaintBoundaries: widget.addRepaintBoundaries,
              addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
            ),
          ),
        ),
        if (widget.positionedIndex >= 0 &&
            widget.positionedIndex < widget.itemCount - 1)
          SliverPadding(
            padding: _trailingSliverPadding,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => widget.separatorBuilder == null
                    ? _buildItem(index + widget.positionedIndex + 1)
                    : _buildSeparatedListElement(
                        index + 2 * widget.positionedIndex + 1,
                      ),
                childCount: widget.separatorBuilder == null
                    ? widget.itemCount - widget.positionedIndex - 1
                    : 2 * (widget.itemCount - widget.positionedIndex - 1),
                addSemanticIndexes: false,
                addRepaintBoundaries: widget.addRepaintBoundaries,
                addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
              ),
            ),
          ),
      ],
    ),
  );

  Widget _buildSeparatedListElement(int index) {
    if (index.isEven) {
      return _buildItem(index ~/ 2);
    } else {
      return widget.separatorBuilder?.call(context, index ~/ 2) ??
          const SizedBox.shrink();
    }
  }

  Widget _buildItem(int index) {
    return RegisteredElementWidget(
      key: ValueKey(index),
      child: widget.addSemanticIndexes
          ? IndexedSemantics(
              index: index,
              child: widget.itemBuilder(context, index),
            )
          : widget.itemBuilder(context, index),
    );
  }

  EdgeInsets get _leadingSliverPadding =>
      (widget.scrollDirection == Axis.vertical
          ? widget.reverse
                ? widget.padding?.copyWith(top: 0)
                : widget.padding?.copyWith(bottom: 0)
          : widget.reverse
          ? widget.padding?.copyWith(left: 0)
          : widget.padding?.copyWith(right: 0)) ??
      EdgeInsets.zero;

  EdgeInsets get _centerSliverPadding => widget.scrollDirection == Axis.vertical
      ? widget.reverse
            ? widget.padding?.copyWith(
                    top: widget.positionedIndex == widget.itemCount - 1
                        ? widget.padding?.top
                        : 0,
                    bottom: widget.positionedIndex == 0
                        ? widget.padding?.bottom
                        : 0,
                  ) ??
                  EdgeInsets.zero
            : widget.padding?.copyWith(
                    top: widget.positionedIndex == 0 ? widget.padding?.top : 0,
                    bottom: widget.positionedIndex == widget.itemCount - 1
                        ? widget.padding?.bottom
                        : 0,
                  ) ??
                  EdgeInsets.zero
      : widget.reverse
      ? widget.padding?.copyWith(
              left: widget.positionedIndex == widget.itemCount - 1
                  ? widget.padding?.left
                  : 0,
              right: widget.positionedIndex == 0 ? widget.padding?.right : 0,
            ) ??
            EdgeInsets.zero
      : widget.padding?.copyWith(
              left: widget.positionedIndex == 0 ? widget.padding?.left : 0,
              right: widget.positionedIndex == widget.itemCount - 1
                  ? widget.padding?.right
                  : 0,
            ) ??
            EdgeInsets.zero;

  EdgeInsets get _trailingSliverPadding =>
      widget.scrollDirection == Axis.vertical
      ? widget.reverse
            ? widget.padding?.copyWith(bottom: 0) ?? EdgeInsets.zero
            : widget.padding?.copyWith(top: 0) ?? EdgeInsets.zero
      : widget.reverse
      ? widget.padding?.copyWith(right: 0) ?? EdgeInsets.zero
      : widget.padding?.copyWith(left: 0) ?? EdgeInsets.zero;

  void _schedulePositionNotificationUpdate() {
    if (!updateScheduled) {
      updateScheduled = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        final elements = registeredElements.value;
        if (elements == null) {
          updateScheduled = false;
          return;
        }
        if (!scrollController.hasClients ||
            scrollController.positions.isEmpty ||
            scrollController.positions.length != 1) {
          updateScheduled = false;
          return;
        }
        final List<ItemPosition> positions = <ItemPosition>[];
        RenderViewportBase? viewport;
        for (final Element element in elements) {
          final RenderBox? box = element.renderObject as RenderBox?;
          viewport ??= RenderAbstractViewport.of(box) as RenderViewportBase?;
          double anchor = 0;
          if (viewport is RenderViewport) anchor = viewport.anchor;
          if (viewport is CustomRenderViewport) anchor = viewport.anchor;

          final ValueKey<int>? key = element.widget.key as ValueKey<int>?;

          if (box != null && !box.hasSize) continue;
          if (widget.scrollDirection == Axis.vertical && box != null) {
            if (viewport == null) continue;
            final double reveal = viewport.getOffsetToReveal(box, 0).offset;
            if (!reveal.isFinite) continue;
            final double itemOffset =
                reveal - viewport.offset.pixels + anchor * viewport.size.height;
            positions.add(
              ItemPosition(
                index: key?.value ?? -1,
                itemLeadingEdge:
                    itemOffset.round() /
                    scrollController.position.viewportDimension,
                itemTrailingEdge:
                    (itemOffset + box.size.height).round() /
                    scrollController.position.viewportDimension,
              ),
            );
          } else {
            final double? itemOffset = box
                ?.localToGlobal(Offset.zero, ancestor: viewport)
                .dx;
            if (itemOffset != null && !itemOffset.isFinite) continue;
            positions.add(
              ItemPosition(
                index: key?.value ?? -1,
                itemLeadingEdge:
                    ((widget.reverse
                                ? scrollController.position.viewportDimension -
                                      ((itemOffset ?? 0.1) +
                                          (box?.size.width ?? 0.1))
                                : itemOffset) ??
                            0.1)
                        .round() /
                    scrollController.position.viewportDimension,
                itemTrailingEdge:
                    (widget.reverse
                            ? scrollController.position.viewportDimension -
                                  (itemOffset ?? 0.1)
                            : ((itemOffset ?? 0.1) + (box?.size.width ?? 0.1)))
                        .round() /
                    scrollController.position.viewportDimension,
              ),
            );
          }
        }
        widget.itemPositionsNotifier?.itemPositions.value = positions;
        updateScheduled = false;
      });
    }
  }
}
