import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class TrackProgressBar extends StatefulWidget {
  final double progress;
  final Function(double)? onTapSeek;
  final ThemeData theme;
  final bool isFromAudioPlayer;
  final bool isFromDownloadState;

  const TrackProgressBar({
    super.key,
    required this.progress,
    required this.theme,
    this.onTapSeek,
    this.isFromAudioPlayer = false,
    this.isFromDownloadState = false,
  });

  @override
  State<TrackProgressBar> createState() => _TrackProgressBarState();
}

class _TrackProgressBarState extends State<TrackProgressBar> {
  double _dragValue = 0.0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _dragValue = widget.progress.clamp(0.0, 1.0);
  }

  @override
  void didUpdateWidget(TrackProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isDragging && oldWidget.progress != widget.progress) {
      if (mounted) {
        setState(() {
          _dragValue = widget.progress.clamp(0.0, 1.0);
        });
      }
    }
  }

  void _handleDragUpdate(double value) {
    if (!mounted) return;
    setState(() {
      _isDragging = true;
      _dragValue = value.clamp(0.0, 1.0);
    });
  }

  void _handleDragEnd(double value) {
    if (!mounted) return;
    setState(() {
      _isDragging = false;
      _dragValue = value.clamp(0.0, 1.0);
    });
    widget.onTapSeek?.call(_dragValue);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SliderTheme(
      data: SliderThemeData(
        trackHeight: sixPx,
        activeTrackColor: widget.isFromDownloadState || widget.isFromAudioPlayer
            ? colors.primaryColor
            : colors.textSecondaryColor,
        inactiveTrackColor:
            (widget.isFromDownloadState || widget.isFromAudioPlayer
                    ? colors.primaryColor
                    : colors.textSecondaryColor)
                .withAlphaInt(10),
        thumbColor: colors.primaryColor,
        thumbShape: SliderComponentShape.noThumb,
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 4),
      ),
      child: AbsorbPointer(
        absorbing: !widget.isFromAudioPlayer,
        child: Slider(
          min: 0.0,
          max: 1.0,
          value: _dragValue.clamp(0.0, 1.0),
          onChanged: widget.onTapSeek == null ? null : _handleDragUpdate,
          onChangeEnd: widget.onTapSeek == null ? null : _handleDragEnd,
        ),
      ),
    );
  }
}
