import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Bouton réutilisable (Galerie / Conseils)
class ControlButtonWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? textColor;

  const ControlButtonWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.backgroundColor,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final effectiveBackgroundColor =
        backgroundColor ?? (enabled ? AppTheme.surface : AppTheme.surfaceVariant);
    final effectiveIconColor = iconColor ?? (enabled ? AppTheme.primary : AppTheme.outline);
    final effectiveTextColor = textColor ?? (enabled ? AppTheme.textPrimary : AppTheme.textSecondary);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(36),
      child: Opacity(
        opacity: enabled ? 1.0 : 0.5,
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: effectiveBackgroundColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: enabled ? AppTheme.outline : AppTheme.outline.withValues(alpha: 0.5),
              width: 1,
            ),
            boxShadow: enabled
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: effectiveIconColor),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: effectiveTextColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}