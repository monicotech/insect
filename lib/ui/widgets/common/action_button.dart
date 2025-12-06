import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_theme.dart';

/// Widget pur pour les boutons d'action
/// Responsabilité : Affichage de boutons stylisés uniquement
class ActionButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isLoading;
  final bool isEnabled;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const ActionButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.isLoading = false,
    this.isEnabled = true,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppTheme.primary;
    final fgColor = foregroundColor ?? Colors.white;
    final enabled = isEnabled && !isLoading && onPressed != null;

    return Container(
      width: width,
      height: height ?? 56,
      decoration: BoxDecoration(
        gradient: enabled
            ? LinearGradient(
                colors: [bgColor, bgColor.withValues(alpha: 0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: enabled ? null : AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: bgColor.withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled
              ? () {
                  HapticFeedback.lightImpact();
                  onPressed?.call();
                }
              : null,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding:
                padding ??
                const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: _buildContent(fgColor, enabled),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Color fgColor, bool enabled) {
    if (isLoading) {
      return Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(fgColor),
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: enabled ? fgColor : AppTheme.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTheme.textTheme.labelLarge?.copyWith(
              color: enabled ? fgColor : AppTheme.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      );
    }

    return Center(
      child: Text(
        text,
        style: AppTheme.textTheme.labelLarge?.copyWith(
          color: enabled ? fgColor : AppTheme.textSecondary,
          fontSize: 16,
        ),
      ),
    );
  }
}

/// Bouton d'action secondaire (outline)
class SecondaryActionButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Color? borderColor;
  final Color? textColor;
  final bool isEnabled;
  final double? width;
  final double? height;

  const SecondaryActionButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.borderColor,
    this.textColor,
    this.isEnabled = true,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final bColor = borderColor ?? AppTheme.primary;
    final tColor = textColor ?? AppTheme.primary;
    final enabled = isEnabled && onPressed != null;

    return Container(
      width: width,
      height: height ?? 56,
      decoration: BoxDecoration(
        border: Border.all(
          color: enabled ? bColor : AppTheme.surfaceVariant,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled
              ? () {
                  HapticFeedback.lightImpact();
                  onPressed?.call();
                }
              : null,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: _buildContent(tColor, enabled),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Color tColor, bool enabled) {
    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: enabled ? tColor : AppTheme.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTheme.textTheme.labelLarge?.copyWith(
              color: enabled ? tColor : AppTheme.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      );
    }

    return Center(
      child: Text(
        text,
        style: AppTheme.textTheme.labelLarge?.copyWith(
          color: enabled ? tColor : AppTheme.textSecondary,
          fontSize: 16,
        ),
      ),
    );
  }
}

/// Bouton d'action flottant
class FloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? tooltip;
  final bool mini;

  const FloatingActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.mini = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppTheme.primary;
    final fgColor = foregroundColor ?? Colors.white;
    final size = mini ? 48.0 : 64.0;
    final iconSize = mini ? 24.0 : 28.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [bgColor, bgColor.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size / 2),
        boxShadow: [
          BoxShadow(
            color: bgColor.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed != null
              ? () {
                  HapticFeedback.lightImpact();
                  onPressed?.call();
                }
              : null,
          borderRadius: BorderRadius.circular(size / 2),
          child: Icon(icon, color: fgColor, size: iconSize),
        ),
      ),
    );
  }
}
