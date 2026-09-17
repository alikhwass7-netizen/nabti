import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';

class PlantComparisonScreen extends StatefulWidget {
  const PlantComparisonScreen({super.key});

  @override
  State<PlantComparisonScreen> createState() => _PlantComparisonScreenState();
}

class _PlantComparisonScreenState extends State<PlantComparisonScreen> {
  PlantEntity? _plantA;
  PlantEntity? _plantB;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.plantComparison,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          final plants = state is CatalogLoadedState
              ? state.allPlants
              : <PlantEntity>[];

          if (plants.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final plantA = _plantA ?? plants.first;
          final plantB =
              _plantB ?? (plants.length > 1 ? plants[1] : plants.first);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Selection Row
                Row(
                  children: [
                    Expanded(
                      child: _buildPlantSelector(
                        title: l10n.selectPlantA,
                        selected: plantA,
                        plants: plants,
                        isArabic: isArabic,
                        onChanged: (val) {
                          if (val != null) setState(() => _plantA = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildPlantSelector(
                        title: l10n.selectPlantB,
                        selected: plantB,
                        plants: plants,
                        isArabic: isArabic,
                        onChanged: (val) {
                          if (val != null) setState(() => _plantB = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Side-by-side header cards
                Row(
                  children: [
                    Expanded(
                      child: _buildPlantHeaderCard(
                        plantA,
                        isArabic,
                        theme,
                        isDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildPlantHeaderCard(
                        plantB,
                        isArabic,
                        theme,
                        isDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Comparison Attribute Table
                AppCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: 16,
                  child: Column(
                    children: [
                      _buildComparisonRow(
                        icon: Icons.water_drop_rounded,
                        iconColor: const Color(0xFF0077B6),
                        title: l10n.waterIntervalRow,
                        valA: '${plantA.wateringIntervalDays} ${l10n.daysUnit}',
                        valB: '${plantB.wateringIntervalDays} ${l10n.daysUnit}',
                        isAHighlighted:
                            plantA.wateringIntervalDays >
                            plantB.wateringIntervalDays,
                        isBHighlighted:
                            plantB.wateringIntervalDays >
                            plantA.wateringIntervalDays,
                      ),
                      const Divider(height: 24),
                      _buildComparisonRow(
                        icon: Icons.wb_sunny_rounded,
                        iconColor: const Color(0xFFF4A261),
                        title: l10n.lightLevelRow,
                        valA: isArabic
                            ? plantA.lightRequirementAr
                            : plantA.lightRequirementEn,
                        valB: isArabic
                            ? plantB.lightRequirementAr
                            : plantB.lightRequirementEn,
                      ),
                      const Divider(height: 24),
                      _buildComparisonRow(
                        icon: Icons.pets_rounded,
                        iconColor: const Color(0xFF2A9D8F),
                        title: l10n.petSafeRow,
                        valA: plantA.petFriendly
                            ? (isArabic ? 'آمن للحيوانات' : 'Pet Friendly')
                            : (isArabic ? 'سام أو مهيج' : 'Toxic to Pets'),
                        valB: plantB.petFriendly
                            ? (isArabic ? 'آمن للحيوانات' : 'Pet Friendly')
                            : (isArabic ? 'سام أو مهيج' : 'Toxic to Pets'),
                        isAHighlighted: plantA.petFriendly,
                        isBHighlighted: plantB.petFriendly,
                      ),
                      const Divider(height: 24),
                      _buildComparisonRow(
                        icon: Icons.workspace_premium_rounded,
                        iconColor: const Color(0xFF9D4EDD),
                        title: l10n.difficultyRow,
                        valA: plantA.difficulty,
                        valB: plantB.difficulty,
                      ),
                      const Divider(height: 24),
                      _buildComparisonRow(
                        icon: Icons.cloud_rounded,
                        iconColor: const Color(0xFF457B9D),
                        title: l10n.humidityRow,
                        valA: isArabic
                            ? plantA.soilAndHumidityAr
                            : plantA.soilAndHumidityEn,
                        valB: isArabic
                            ? plantB.soilAndHumidityAr
                            : plantB.soilAndHumidityEn,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Verdict Card
                _buildVerdictCard(
                  plantA,
                  plantB,
                  l10n,
                  isArabic,
                  theme,
                  isDark,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlantSelector({
    required String title,
    required PlantEntity selected,
    required List<PlantEntity> plants,
    required bool isArabic,
    required ValueChanged<PlantEntity?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<PlantEntity>(
          initialValue: selected,
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: plants.map((p) {
            return DropdownMenuItem<PlantEntity>(
              value: p,
              child: Text(
                isArabic ? p.nameAr : p.nameEn,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildPlantHeaderCard(
    PlantEntity plant,
    bool isArabic,
    ThemeData theme,
    bool isDark,
  ) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      borderRadius: 16,
      color: isDark ? const Color(0xFF1E2E25) : const Color(0xFFF1F8F4),
      child: Column(
        children: [
          BotanicalIllustration(iconType: plant.iconType, size: 48),
          const SizedBox(height: 8),
          Text(
            isArabic ? plant.nameAr : plant.nameEn,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            plant.scientificName,
            style: const TextStyle(
              fontSize: 11,
              fontStyle: FontStyle.italic,
              color: Colors.grey,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String valA,
    required String valB,
    bool isAHighlighted = false,
    bool isBHighlighted = false,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: iconColor),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                valA,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isAHighlighted ? AppColors.primary : null,
                ),
              ),
            ),
            Container(
              width: 1,
              height: 16,
              color: Colors.grey.withValues(alpha: 0.3),
            ),
            Expanded(
              child: Text(
                valB,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isBHighlighted ? AppColors.primary : null,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVerdictCard(
    PlantEntity plantA,
    PlantEntity plantB,
    AppLocalizations l10n,
    bool isArabic,
    ThemeData theme,
    bool isDark,
  ) {
    final plantAName = isArabic ? plantA.nameAr : plantA.nameEn;
    final plantBName = isArabic ? plantB.nameAr : plantB.nameEn;

    String verdictText;
    if (plantA.wateringIntervalDays > plantB.wateringIntervalDays) {
      verdictText = isArabic
          ? 'نبتة ($plantAName) أكثر تحملاً للجفاف وتتطلب رياً أقل من ($plantBName).'
          : '($plantAName) is more drought tolerant and requires less watering than ($plantBName).';
    } else if (plantB.wateringIntervalDays > plantA.wateringIntervalDays) {
      verdictText = isArabic
          ? 'نبتة ($plantBName) أكثر تحملاً للعطش وتتباعد فترات ريها مقارنة بـ ($plantAName).'
          : '($plantBName) has longer watering intervals and tolerates dryness better than ($plantAName).';
    } else {
      verdictText = isArabic
          ? 'كلا النبتتين تتشاركان نفس معدل وتكرار الري تقريباً.'
          : 'Both plants share very similar watering frequency needs.';
    }

    return AppCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      color: isDark ? const Color(0xFF2C2417) : const Color(0xFFFFF9EE),
      borderColor: const Color(0xFFE9C46A).withValues(alpha: 0.4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            color: Color(0xFFE9C46A),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.verdictTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  verdictText,
                  style: const TextStyle(fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
