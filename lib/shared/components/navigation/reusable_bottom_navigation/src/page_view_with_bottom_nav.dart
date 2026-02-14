import 'package:one_ummah/shared/components/navigation/reusable_bottom_navigation/models/nav_item.dart';
import 'package:one_ummah/shared/components/navigation/reusable_bottom_navigation/src/reusable_navigation_bar.dart';
import 'package:flutter/material.dart';

class PageViewWithBottomNav extends StatefulWidget {
  const PageViewWithBottomNav({
    super.key,
    required this.pages,
    required this.navItems,
    this.initialIndex = 0,
    this.backgroundColor,
    this.indicatorColor,
    this.borderColor,
    this.showBorder = true,
    this.iconSize = 24,
    this.onPageChanged,
    this.enablePageViewSwipe = true,
    this.drawer,
    this.appBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
  });

  final List<Widget> pages;
  final List<NavItem> navItems;
  final int initialIndex;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Color? borderColor;
  final bool showBorder;
  final double iconSize;
  final ValueChanged<int>? onPageChanged;
  final bool enablePageViewSwipe;
  final Widget? drawer;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  @override
  State<PageViewWithBottomNav> createState() => _PageViewWithBottomNavState();
}

class _PageViewWithBottomNavState extends State<PageViewWithBottomNav> {
  late int _selectedIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    widget.onPageChanged?.call(index);
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
    widget.onPageChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.appBar,
      drawer: widget.drawer,
      body: PageView(
        controller: _pageController,
        onPageChanged: widget.enablePageViewSwipe ? _onPageChanged : null,
        physics: widget.enablePageViewSwipe
            ? const PageScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        children: widget.pages,
      ),
      bottomNavigationBar: ReusableNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        navItems: widget.navItems,
        backgroundColor: widget.backgroundColor,
        indicatorColor: widget.indicatorColor,
        borderColor: widget.borderColor,
        showBorder: widget.showBorder,
        iconSize: widget.iconSize,
      ),
      floatingActionButton: widget.floatingActionButton,
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
    );
  }
}
