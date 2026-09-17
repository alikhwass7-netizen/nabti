import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/datasources/soil_data.dart';

class SoilMixScreen extends StatefulWidget {
  const SoilMixScreen({super.key});

  @override
  State<SoilMixScreen> createState() => _SoilMixScreenState();
}

class _SoilMixScreenState extends State<SoilMixScreen> {
  String _selectedCategory = 'aroids';
  int _selectedDiameter = 15;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final recipe = SoilData.getRecipe(
      category: _selectedCategory,
      diameterCm: _selectedDiameter,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.soilMix,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Category selector
            Text(
              l10n.plantTypeLabel,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildCategoryChip(
                  'aroids',
                  l10n.typeAroids,
                  Icons.eco_rounded,
                  theme,
                ),
                _buildCategoryChip(
                  'succulents',
                  l10n.typeSucculents,
                  Icons.wb_sunny_outlined,
                  theme,
                ),
                _buildCategoryChip(
                  'ferns',
                  l10n.typeFerns,
                  Icons.water_drop_outlined,
                  theme,
                ),
                _buildCategoryChip(
                  'standard',
                  l10n.typeStandard,
                  Icons.home_repair_service_outlined,
                  theme,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Pot diameter selector
            Text(
              '${l10n.potVolumeLabel} ($_selectedDiameter cm)',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [10, 15, 20, 25, 30].map((d) {
                final isSelected = _selectedDiameter == d;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDiameter = d),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : (isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.grey.withValues(alpha: 0.1)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$d cm',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : null,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Total volume overview
            AppCard(
              padding: const EdgeInsets.all(16),
              borderRadius: 16,
              color: isDark ? const Color(0xFF1B2E24) : const Color(0xFFE9F5EE),
              child: Row(
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.primary,
                    size: 30,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic
                              ? 'إجمالي حجم التربة المطلوب'
                              : 'Estimated Soil Volume Needed',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          '${recipe.totalVolumeLiters.toStringAsFixed(1)} ${isArabic ? 'لتر تقريباً' : 'Liters approx.'}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Recipe Breakdown
            Text(
              l10n.recipeTitle,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            AppCard(
              padding: const EdgeInsets.all(16),
              borderRadius: 16,
              child: Column(
                children: recipe.ingredients.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _getIngredientName(item.nameKey, l10n),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${item.percentage}% (${item.volumeLiters.toStringAsFixed(2)} L)',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: item.percentage / 100,
                            minHeight: 8,
                            backgroundColor: Colors.grey.withValues(
                              alpha: 0.15,
                            ),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _getIngredientColor(item.nameKey),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Tips Card
            Text(
              l10n.soilTipsTitle,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            AppCard(
              padding: const EdgeInsets.all(16),
              borderRadius: 16,
              child: Column(
                children: (isArabic ? recipe.tipsAr : recipe.tipsEn).map((tip) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            tip,
                            style: const TextStyle(fontSize: 13, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(
    String key,
    String label,
    IconData icon,
    ThemeData theme,
  ) {
    final isSelected = _selectedCategory == key;
    return ChoiceChip(
      avatar: Icon(
        icon,
        size: 16,
        color: isSelected ? Colors.white : AppColors.primary,
      ),
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedCategory = key),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isSelected ? Colors.white : null,
      ),
    );
  }

  String _getIngredientName(String key, AppLocalizations l10n) {
    switch (key) {
      case 'peatRatio':
        return l10n.peatRatio;
      case 'perliteRatio':
        return l10n.perliteRatio;
      case 'barkRatio':
        return l10n.barkRatio;
      case 'compostRatio':
        return l10n.compostRatio;
      default:
        return key;
    }
  }

  Color _getIngredientColor(String key) {
    switch (key) {
      case 'peatRatio':
        return const Color(0xFF8B5E3C);
      case 'perliteRatio':
        return const Color(0xFF64B5F6);
      case 'barkRatio':
        return const Color(0xFFD4A373);
      case 'compostRatio':
        return const Color(0xFF2A9D8F);
      default:
        return AppColors.primary;
    }
  }
}
