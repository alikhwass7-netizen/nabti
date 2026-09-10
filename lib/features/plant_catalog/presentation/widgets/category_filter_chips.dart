import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class CategoryFilterChips extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategoryFilterChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final categories = [
      (id: 'all', label: l10n.allCategories, icon: Icons.grid_view_rounded),
      (id: 'low_light', label: l10n.catLowLight, icon: Icons.nightlight_round),
      (id: 'beginners', label: l10n.catBeginners, icon: Icons.thumb_up_rounded),
      (
        id: 'pet_friendly',
        label: l10n.catPetFriendly,
        icon: Icons.pets_rounded,
      ),
      (id: 'succulents', label: l10n.catSucculents, icon: Icons.grain_rounded),
      (
        id: 'air_purifying',
        label: l10n.catAirPurifying,
        icon: Icons.air_rounded,
      ),
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedCategory == cat.id;

          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => onCategorySelected(cat.id),
              borderRadius: BorderRadius.circular(12),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark
                            ? theme.colorScheme.surfaceContainerHighest
                            : const Color(0xFFEFF5F1)),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : (isDark
                              ? theme.colorScheme.outline
                              : const Color(0xFFDCE9E0)),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      cat.icon,
                      size: 16,
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : const Color(0xFF386641)),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      cat.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : (isDark
                                  ? Colors.white.withValues(alpha: 0.9)
                                  : const Color(0xFF1E3A2B)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
