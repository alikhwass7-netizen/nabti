import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/datasources/light_guide_data.dart';

class LightGuideScreen extends StatefulWidget {
  const LightGuideScreen({super.key});

  @override
  State<LightGuideScreen> createState() => _LightGuideScreenState();
}

class _LightGuideScreenState extends State<LightGuideScreen> {
  String _selectedDirection = 'north';
  String _selectedDistance = '1m';
  bool _hasCurtains = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final result = LightGuideData.estimateLight(
      direction: _selectedDirection,
      distance: _selectedDistance,
      hasCurtain: _hasCurtains,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.lightGuide,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Direction Selector
            Text(
              l10n.windowDirection,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildDirectionChip(
                  'north',
                  l10n.dirNorth,
                  Icons.explore_outlined,
                ),
                _buildDirectionChip(
                  'south',
                  l10n.dirSouth,
                  Icons.wb_sunny_rounded,
                ),
                _buildDirectionChip(
                  'east',
                  l10n.dirEast,
                  Icons.wb_twilight_rounded,
                ),
                _buildDirectionChip(
                  'west',
                  l10n.dirWest,
                  Icons.wb_sunny_outlined,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Distance Selector
            Text(
              l10n.distanceFromWindow,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildDistanceChip('sill', l10n.distOnSill),
                _buildDistanceChip('1m', l10n.dist1Meter),
                _buildDistanceChip('2m', l10n.dist2Meters),
                _buildDistanceChip('3m', l10n.dist3Meters),
              ],
            ),
            const SizedBox(height: 16),

            // Curtain Filter Switch
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n.curtainFilter,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              value: _hasCurtains,
              activeThumbColor: AppColors.primary,
              onChanged: (val) => setState(() => _hasCurtains = val),
            ),
            const SizedBox(height: 16),

            // Lux Output Card
            AppCard(
              padding: const EdgeInsets.all(20),
              borderRadius: 20,
              color: isDark ? const Color(0xFF262013) : const Color(0xFFFFFBEB),
              borderColor: const Color(0xFFE9C46A).withValues(alpha: 0.5),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.wb_sunny_rounded,
                        color: Color(0xFFF4A261),
                        size: 36,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.estimatedLux,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '~ ${result.estimatedLux} Lux',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFE76F51),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(
                        result.lightCategory,
                      ).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _getCategoryLabel(result.lightCategory, isArabic),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _getCategoryColor(result.lightCategory),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isArabic ? result.descriptionAr : result.descriptionEn,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recommended Plants for this spot
            Text(
              l10n.recommendedPlantsForSpot,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  (isArabic
                          ? result.recommendedPlantNamesAr
                          : result.recommendedPlantNamesEn)
                      .map((plantName) {
                        return Chip(
                          avatar: const Icon(
                            Icons.eco_rounded,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          label: Text(plantName),
                          backgroundColor: isDark
                              ? const Color(0xFF1E2E25)
                              : const Color(0xFFF1F8F4),
                          side: BorderSide(
                            color: theme.colorScheme.outline.withValues(
                              alpha: 0.15,
                            ),
                          ),
                          labelStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      })
                      .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDirectionChip(String key, String label, IconData icon) {
    final isSelected = _selectedDirection == key;
    return ChoiceChip(
      avatar: Icon(
        icon,
        size: 16,
        color: isSelected ? Colors.white : AppColors.primary,
      ),
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedDirection = key),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isSelected ? Colors.white : null,
      ),
    );
  }

  Widget _buildDistanceChip(String key, String label) {
    final isSelected = _selectedDistance == key;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedDistance = key),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isSelected ? Colors.white : null,
      ),
    );
  }

  String _getCategoryLabel(String cat, bool isArabic) {
    switch (cat) {
      case 'direct':
        return isArabic
            ? 'شمس مباشرة / ساطعة جداً'
            : 'Direct / Very Bright Sun';
      case 'bright_indirect':
        return isArabic
            ? 'إضاءة ساطعة غير مباشرة (المثالية)'
            : 'Bright Indirect Light (Optimal)';
      case 'medium':
        return isArabic ? 'إضاءة متوسطة معتدلة' : 'Medium Ambient Light';
      case 'low':
      default:
        return isArabic ? 'إضاءة منخفضة / ظليلة' : 'Low / Shaded Light';
    }
  }

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'direct':
        return const Color(0xFFE76F51);
      case 'bright_indirect':
        return const Color(0xFF2A9D8F);
      case 'medium':
        return const Color(0xFFE9C46A);
      case 'low':
      default:
        return const Color(0xFF457B9D);
    }
  }
}
