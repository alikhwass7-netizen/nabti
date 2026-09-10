import 'package:flutter/material.dart';

enum AppButtonVariant { filled, outlined, tonal }

/// Unified application button with loading state, icons, and theme integration
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Widget? icon;
  final AppButtonVariant variant;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double height;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.variant = AppButtonVariant.filled,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height = 50.0,
    this.padding,
    this.borderRadius = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final effectiveBgColor =
        backgroundColor ??
        switch (variant) {
          AppButtonVariant.filled => theme.colorScheme.primary,
          AppButtonVariant.tonal => theme.colorScheme.primaryContainer,
          AppButtonVariant.outlined => Colors.transparent,
        };

    final effectiveFgColor =
        foregroundColor ??
        switch (variant) {
          AppButtonVariant.filled => theme.colorScheme.onPrimary,
          AppButtonVariant.tonal => theme.colorScheme.onPrimaryContainer,
          AppButtonVariant.outlined => theme.colorScheme.primary,
        };

    final borderSide = variant == AppButtonVariant.outlined
        ? BorderSide(
            color: foregroundColor ?? theme.colorScheme.primary,
            width: 1.5,
          )
        : BorderSide.none;

    final child = isLoading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(effectiveFgColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[icon!, const SizedBox(width: 8)],
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: effectiveFgColor,
                ),
              ),
            ],
          );

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: onPressed == null
            ? (isDark ? Colors.white12 : Colors.black12)
            : effectiveBgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: borderSide,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          child: Padding(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
