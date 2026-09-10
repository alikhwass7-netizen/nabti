import 'package:flutter/material.dart';

enum AppBadgeVariant { primary, water, sun, petFriendly, warning }

/// Compact badge for fast informational cues (Light, Water, Pet safety)
class AppBadge extends StatelessWidget {
  final String label;
  final Widget? icon;
  final AppBadgeVariant variant;
  final VoidCallback? onTap;

  const AppBadge({
    super.key,
    required this.label,
    this.icon,
    this.variant = AppBadgeVariant.primary,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final (bgColor, fgColor, borderColor) = switch (variant) {
      AppBadgeVariant.primary => (
        isDark ? const Color(0xFF1E3529) : const Color(0xFFE8F5EE),
        isDark ? const Color(0xFF74C69D) : const Color(0xFF2D6A4F),
        isDark ? const Color(0xFF2D4D3C) : const Color(0xFFC7E6D5),
      ),
      AppBadgeVariant.water => (
        isDark ? const Color(0xFF112E42) : const Color(0xFFE0F2FE),
        isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7),
        isDark ? const Color(0xFF1B4965) : const Color(0xFFBAE6FD),
      ),
      AppBadgeVariant.sun => (
        isDark ? const Color(0xFF3B2A16) : const Color(0xFFFEF3C7),
        isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706),
        isDark ? const Color(0xFF5E4323) : const Color(0xFFFDE68A),
      ),
      AppBadgeVariant.petFriendly => (
        isDark ? const Color(0xFF193822) : const Color(0xFFDCFCE7),
        isDark ? const Color(0xFF4ADE80) : const Color(0xFF16A34A),
        isDark ? const Color(0xFF285C38) : const Color(0xFFBBF7D0),
      ),
      AppBadgeVariant.warning => (
        isDark ? const Color(0xFF3B181E) : const Color(0xFFFFE4E6),
        isDark ? const Color(0xFFFB7185) : const Color(0xFFE11D48),
        isDark ? const Color(0xFF5A242E) : const Color(0xFFFECDD3),
      ),
    };

    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 5)],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fgColor,
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: content);
    }
    return content;
  }
}
