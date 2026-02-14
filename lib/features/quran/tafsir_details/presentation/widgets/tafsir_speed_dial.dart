import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Speed dial floating action button for tafsir actions (Quran-Majeed style)
/// Provides quick access to: Create Note, Copy, Share
class TafsirSpeedDial extends StatefulWidget {
  const TafsirSpeedDial({
    super.key,
    required this.isOpen,
    required this.onToggle,
    required this.onCopyTap,
    required this.onShareTap,
    required this.onNoteTap,
    this.noteCount = 0,
    this.maxNotes = 5,
  });

  final bool isOpen;
  final VoidCallback onToggle;
  final VoidCallback onCopyTap;
  final VoidCallback onShareTap;
  final VoidCallback onNoteTap;
  final int noteCount;
  final int maxNotes;

  @override
  State<TafsirSpeedDial> createState() => _TafsirSpeedDialState();
}

class _TafsirSpeedDialState extends State<TafsirSpeedDial>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late List<AnimationController> _itemControllers;
  late Animation<double> _rotationAnimation;

  // Speed dial item colors (Quran-Majeed style)
  static const Color _axolotlColor = Color(0xFF698754); // Note - Green
  static const Color _tigerEyeColor = Color(0xFFE28C3F); // Copy - Orange
  static const Color _cornflowerBlueColor = Color(0xFF6A8EE8); // Share - Blue

  @override
  void initState() {
    super.initState();

    // Main controller for FAB rotation (400ms like Quran-Majeed)
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Rotation animation - 0.5 turns (180 degrees)
    _rotationAnimation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.easeInOut),
    );

    // Individual controllers for each speed dial item (300ms each)
    _itemControllers = List.generate(
      3,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 300),
        vsync: this,
      ),
    );
  }

  @override
  void didUpdateWidget(TafsirSpeedDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen != oldWidget.isOpen) {
      if (widget.isOpen) {
        _openSpeedDial();
      } else {
        _closeSpeedDial();
      }
    }
  }

  /// Open speed dial with staggered animation (60ms delay between items)
  void _openSpeedDial() {
    _mainController.forward();
    for (int i = 0; i < _itemControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 60 * i), () {
        if (mounted) {
          _itemControllers[i].forward();
        }
      });
    }
  }

  /// Close speed dial with reverse staggered animation (100ms delay)
  void _closeSpeedDial() {
    _mainController.reverse();
    for (int i = _itemControllers.length - 1; i >= 0; i--) {
      Future.delayed(
        Duration(milliseconds: 100 * (_itemControllers.length - 1 - i)),
        () {
          if (mounted) {
            _itemControllers[i].reverse();
          }
        },
      );
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    for (final controller in _itemControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Speed dial action buttons (shown when open)
        _buildSpeedDialItem(
          controller: _itemControllers[0],
          label: widget.noteCount > 0
              ? context.l10n.editNote
              : context.l10n.createNote,
          icon: SvgPath.icEdit2,
          backgroundColor: _axolotlColor,
          onTap: widget.onNoteTap,
        ),
        gapH12,

        _buildSpeedDialItem(
          controller: _itemControllers[1],
          label: context.l10n.copyTafseer,
          icon: SvgPath.icCopy,
          backgroundColor: _tigerEyeColor,
          onTap: widget.onCopyTap,
        ),
        gapH12,

        _buildSpeedDialItem(
          controller: _itemControllers[2],
          label: context.l10n.share,
          icon: SvgPath.icShare,
          backgroundColor: _cornflowerBlueColor,
          onTap: widget.onShareTap,
        ),
        gapH16,

        // Main FAB button (Quran-Majeed style - rounded rectangle)
        AnimatedBuilder(
          animation: _rotationAnimation,
          builder: (context, child) {
            return RotationTransition(
              turns: _rotationAnimation,
              child: FloatingActionButton(
                heroTag: 'tafsir_speed_dial_main',
                onPressed: widget.onToggle,
                backgroundColor: themeColor.primaryColor,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(twentyPx),
                ),
                child: SvgImage(
                  widget.isOpen ? SvgPath.icClose : SvgPath.icGridView,
                  width: twentyFourPx,
                  height: twentyFourPx,
                  color: themeColor.tafsirButtonIconColor,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// Build individual speed dial item with slide animation
  Widget _buildSpeedDialItem({
    required AnimationController controller,
    required String label,
    required String icon,
    required Color backgroundColor,
    required VoidCallback onTap,
  }) {
    final Animation<double> slideAnimation = Tween<double>(
      begin: 20,
      end: 0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    final Animation<double> fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, slideAnimation.value),
          child: Opacity(
            opacity: fadeAnimation.value,
            child: IgnorePointer(ignoring: !widget.isOpen, child: child),
          ),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Label
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            decoration: BoxDecoration(
              color: context.colors.cardBgColor,
              borderRadius: BorderRadius.circular(eightPx),
              boxShadow: [
                BoxShadow(
                  color: context.colors.cardShadowColor.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              label,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colors.titleColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          gapW12,

          // Mini FAB (Quran-Majeed style)
          FloatingActionButton.small(
            heroTag: 'tafsir_$label',
            onPressed: onTap,
            backgroundColor: backgroundColor,
            elevation: 2,
            splashColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(twentyPx),
            ),
            child: SvgImage(
              icon,
              width: twentyPx,
              height: twentyPx,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
