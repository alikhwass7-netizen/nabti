import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../data/datasources/care_tools_data.dart';

class WaterCalculatorScreen extends StatefulWidget {
  const WaterCalculatorScreen({super.key});

  @override
  State<WaterCalculatorScreen> createState() => _WaterCalculatorScreenState();
}

class _WaterCalculatorScreenState extends State<WaterCalculatorScreen> {
  PlantEntity? _selectedPlant;
  static const int _baselineDays = 7;
  String _selectedSeason = 'summer';
  String _selectedPotSize = 'medium';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final effectiveDays = CareToolsData.calculateSeasonalWatering(
      baseIntervalDays: _selectedPlant?.wateringIntervalDays ?? _baselineDays,
      season: _selectedSeason,
      potSize: _selectedPotSize,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.waterCalculator,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          List<PlantEntity> plants = [];
          if (state is CatalogLoadedState) {
            plants = state.allPlants;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Visual Calculated Result Meter
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [const Color(0xFF163828), const Color(0xFF0F261B)]
                          : [const Color(0xFFE3F4EA), const Color(0xFFD0EDDC)],
                      begin: AlignmentDirectional.topStart,
                      end: AlignmentDirectional.bottomEnd,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.2,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.water_drop_rounded,
                          size: 36,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.calcEstimatedInterval,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.everyNDays(effectiveDays),
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.calcSummaryWater(effectiveDays),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? Colors.white70
                              : const Color(0xFF435A4D),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Plant Selection
                if (plants.isNotEmpty) ...[
                  Text(
                    isArabic
                        ? 'اختر النبتة (اختياري)'
                        : 'Select Plant (Optional)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<PlantEntity?>(
                    initialValue: _selectedPlant,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    hint: Text(
                      isArabic
                          ? 'نبات افتراضي (دورة 7 أيام)'
                          : 'Generic Plant (7-day baseline)',
                    ),
                    items: [
                      DropdownMenuItem<PlantEntity?>(
                        value: null,
                        child: Text(
                          isArabic
                              ? 'نبات افتراضي (دورة 7 أيام)'
                              : 'Generic Plant (7-day baseline)',
                        ),
                      ),
                      ...plants.map(
                        (p) => DropdownMenuItem<PlantEntity?>(
                          value: p,
                          child: Text(isArabic ? p.nameAr : p.nameEn),
                        ),
                      ),
                    ],
                    onChanged: (plant) {
                      setState(() {
                        _selectedPlant = plant;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                ],

                // Season Selector
                Text(
                  l10n.calcSeason,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSeasonChip(
                      'summer',
                      l10n.calcSummer,
                      Icons.wb_sunny_rounded,
                      theme,
                    ),
                    _buildSeasonChip(
                      'winter',
                      l10n.calcWinter,
                      Icons.ac_unit_rounded,
                      theme,
                    ),
                    _buildSeasonChip(
                      'spring',
                      l10n.calcSpring,
                      Icons.eco_rounded,
                      theme,
                    ),
                    _buildSeasonChip(
                      'autumn',
                      l10n.calcAutumn,
                      Icons.park_rounded,
                      theme,
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Pot Size Selector
                Text(
                  l10n.calcPotSize,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _buildPotSizeCard(
                        'small',
                        l10n.calcPotSmall,
                        Icons.yard_outlined,
                        theme,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildPotSizeCard(
                        'medium',
                        l10n.calcPotMedium,
                        Icons.yard_rounded,
                        theme,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildPotSizeCard(
                        'large',
                        l10n.calcPotLarge,
                        Icons.forest_rounded,
                        theme,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Educational tip card
                AppCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: 16,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: theme.colorScheme.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          isArabic
                              ? 'في فصل الصيف، يتبخر الماء أسرع فتزداد وتيرة الري. بينما في الشتاء يدخل النبات في سكون نسبي، فيجب تقليل الري لتجنب تعفن الجذور.'
                              : 'During summer, water evaporates faster requiring frequent hydration. In winter, plants enter dormancy so watering frequency should be reduced to prevent root rot.',
                          style: const TextStyle(fontSize: 12, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSeasonChip(
    String key,
    String label,
    IconData icon,
    ThemeData theme,
  ) {
    final isSelected = _selectedSeason == key;
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.primary,
          ),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (_) {
        setState(() {
          _selectedSeason = key;
        });
      },
      selectedColor: theme.colorScheme.primary,
      labelStyle: TextStyle(
        fontSize: 13,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        color: isSelected ? theme.colorScheme.onPrimary : null,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  Widget _buildPotSizeCard(
    String key,
    String label,
    IconData icon,
    ThemeData theme,
  ) {
    final isSelected = _selectedPotSize == key;
    return AppCard(
      borderRadius: 12,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      borderColor: isSelected
          ? theme.colorScheme.primary
          : theme.colorScheme.outline.withValues(alpha: 0.15),
      onTap: () {
        setState(() {
          _selectedPotSize = key;
        });
      },
      child: Column(
        children: [
          Icon(
            icon,
            size: 24,
            color: isSelected ? theme.colorScheme.primary : Colors.grey,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? theme.colorScheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }
}
