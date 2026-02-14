import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tasbih/domain/entities/tasbih_category.dart';

class TasbihCounterPage extends StatefulWidget {
  final TasbihCategory category;
  final String title;
  final String meaning;

  const TasbihCounterPage({
    super.key,
    required this.category,
    required this.title,
    required this.meaning,
  });

  @override
  State<TasbihCounterPage> createState() => _TasbihCounterPageState();
}

class _TasbihCounterPageState extends State<TasbihCounterPage>
    with SingleTickerProviderStateMixin {
  int _count = 0;
  late int _target;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _target = widget.category.defaultTarget;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _incrementCount() {
    if (_count < _target) {
      HapticFeedback.lightImpact();
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
      setState(() {
        _count++;
      });
      if (_count == _target) {
        HapticFeedback.heavyImpact();
      }
    }
  }

  void _resetCount() {
    HapticFeedback.mediumImpact();
    setState(() {
      _count = 0;
    });
  }

  void _changeTarget() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(twentyPx)),
      ),
      builder: (context) => _TargetSelector(
        currentTarget: _target,
        onTargetSelected: (target) {
          setState(() {
            _target = target;
            if (_count > _target) _count = _target;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = _count / _target;
    final isComplete = _count >= _target;

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: widget.category.color,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColor.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            color: AppColor.white,
            fontWeight: FontWeight.bold,
            fontSize: context.titleLargeFontSize,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColor.white),
            onPressed: _resetCount,
          ),
        ],
      ),
      body: Column(
        children: [
          // Arabic text section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: twentyFourPx,
              horizontal: twelvePx,
            ),
            decoration: BoxDecoration(
              color: widget.category.color,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(thirtyTwoPx),
                bottomRight: Radius.circular(thirtyTwoPx),
              ),
            ),
            child: Column(
              children: [
                Text(
                  widget.category.arabicText,
                  style: TextStyle(
                    fontSize: context.displaySmallFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppColor.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                gapH8,
                Text(
                  widget.meaning,
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    color: AppColor.white.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const Spacer(),

          // Counter display
          GestureDetector(
            onTap: _incrementCount,
            child: AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: child,
                );
              },
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      color: widget.category.color.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Progress indicator
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 8,
                        backgroundColor: widget.category.color.withValues(
                          alpha: 0.2,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          widget.category.color,
                        ),
                      ),
                    ),
                    // Count display
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isComplete)
                          Icon(
                            Icons.check_circle,
                            color: widget.category.color,
                            size: fortyPx,
                          )
                        else
                          Text(
                            '$_count',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: widget.category.color,
                            ),
                          ),
                        gapH4,
                        Text(
                          isComplete ? l10n.tasbihComplete : '/ $_target',
                          style: TextStyle(
                            fontSize: context.bodyMediumFontSize,
                            color: AppColor.textSecondaryColorLight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const Spacer(),

          // Bottom controls
          Padding(
            padding: const EdgeInsets.all(twentyFourPx),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Reset button
                _buildControlButton(
                  icon: Icons.refresh,
                  label: l10n.tasbihReset,
                  onTap: _resetCount,
                  color: AppColor.errorColor,
                ),
                // Target button
                _buildControlButton(
                  icon: Icons.flag_outlined,
                  label: '${l10n.tasbihTarget}: $_target',
                  onTap: _changeTarget,
                  color: widget.category.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twentyPx,
          vertical: twelvePx,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(twelvePx),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: twentyPx),
            gapW8,
            Text(
              label,
              style: TextStyle(
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TargetSelector extends StatelessWidget {
  final int currentTarget;
  final ValueChanged<int> onTargetSelected;

  const _TargetSelector({
    required this.currentTarget,
    required this.onTargetSelected,
  });

  static const List<int> _presetTargets = [33, 34, 99, 100, 500, 1000];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.all(twentyPx),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.tasbihTarget,
            style: TextStyle(
              fontSize: context.headlineExtraSmallFontSize,
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          gapH16,
          Wrap(
            spacing: twelvePx,
            runSpacing: twelvePx,
            children: _presetTargets.map((target) {
              final isSelected = target == currentTarget;
              return GestureDetector(
                onTap: () => onTargetSelected(target),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: twentyPx,
                    vertical: twelvePx,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColor.primaryColorLight
                        : AppColor.grey100,
                    borderRadius: BorderRadius.circular(eightPx),
                  ),
                  child: Text(
                    '$target',
                    style: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColor.white
                          : AppColor.textPrimaryColorLight,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          gapH20,
        ],
      ),
    );
  }
}
