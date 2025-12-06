import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';

/// Bouton principal de capture (photo)
class CaptureButtonWidget extends StatefulWidget {
  final bool isEnabled;
  final VoidCallback? onTap;

  const CaptureButtonWidget({
    super.key,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  State<CaptureButtonWidget> createState() => _CaptureButtonWidgetState();
}

class _CaptureButtonWidgetState extends State<CaptureButtonWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
      lowerBound: 0.0,
      upperBound: 0.08,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (!widget.isEnabled) return;
    HapticFeedback.mediumImpact();
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    const baseSize = 80.0;
    final scale = widget.isEnabled ? 1.0 + _pulse.value : 1.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.isEnabled ? _handleTap : null,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: baseSize,
          height: baseSize,
          decoration: BoxDecoration(
            color: widget.isEnabled ? AppTheme.primary : AppTheme.outline,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.surface, width: 4),
            boxShadow: widget.isEnabled
                ? [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            Icons.camera_alt,
            size: 32,
            color: AppTheme.textOnPrimary,
          ),
        ),
      ),
    );
  }
}