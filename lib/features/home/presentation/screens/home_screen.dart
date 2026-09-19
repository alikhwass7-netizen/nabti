import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../care_tools/presentation/screens/plant_doctor_screen.dart';
import '../../../care_tools/presentation/screens/plant_quiz_screen.dart';
import '../../../care_tools/presentation/screens/soil_mix_screen.dart';
import '../../../care_tools/presentation/screens/water_calculator_screen.dart';
import '../../../care_tools/presentation/screens/camera_light_meter_screen.dart';
import '../../../my_garden/presentation/bloc/garden_bloc.dart';
import '../../../my_garden/presentation/bloc/garden_event.dart';
import '../../../my_garden/presentation/bloc/garden_state.dart';
import '../../../my_garden/domain/entities/garden_plant_entity.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../../plant_catalog/presentation/screens/plant_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigateToTab;

  const HomeScreen({super.key, this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<CatalogBloc, CatalogState>(
          builder: (context, catState) {
            final plants = catState is CatalogLoadedState
                ? catState.allPlants
                : <PlantEntity>[];
            final Map<String, PlantEntity> plantLookup = {
              for (final p in plants) p.id: p,
            };

            return BlocBuilder<GardenBloc, GardenState>(
              builder: (context, gardenState) {
                final gardenPlants = gardenState is GardenLoadedState
                    ? gardenState.gardenPlants
                    : <GardenPlantEntity>[];
                final duePlants = <PlantEntity>[];

                for (final gp in gardenPlants) {
                  final plant = plantLookup[gp.plantId];
                  if (plant != null) {
                    final status = DateHelper.getWateringStatus(
                      lastWateredDate: gp.lastWateredDate,
                      intervalDays: plant.wateringIntervalDays,
                    );
                    if (status == WateringStatus.needsWaterToday ||
                        status == WateringStatus.overdue) {
                      duePlants.add(plant);
                    }
                  }
                }

                // Plant of the day
                final plantOfTheDay = plants.isNotEmpty
                    ? plants[DateTime.now().day % plants.length]
                    : null;

                // Beginner friendly plants
                final beginnerPlants = plants
                    .where((p) {
                      final diff = p.difficulty.toLowerCase();
                      return diff.contains('سهل') || diff.contains('easy');
                    })
                    .take(6)
                    .toList();

                return Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 850),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                      children: [
                        // Top App Header
                        _buildHeader(theme, l10n, isDark),
                        const SizedBox(height: 20),

                        // Today's Garden Watering Status Card
                        _buildGardenStatusCard(
                          context,
                          duePlants: duePlants,
                          gardenCount: gardenPlants.length,
                          l10n: l10n,
                          isArabic: isArabic,
                          theme: theme,
                          isDark: isDark,
                        ),
                        const SizedBox(height: 22),

                        // Plant of the Day Hero Card
                        if (plantOfTheDay != null) ...[
                          _buildPlantOfTheDayCard(
                            context,
                            plant: plantOfTheDay,
                            l10n: l10n,
                            isArabic: isArabic,
                            theme: theme,
                            isDark: isDark,
                          ),
                          const SizedBox(height: 24),
                        ],

                        // Quick Care Tools
                        Text(
                          l10n.quickToolsTitle,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildCameraLightMeterBanner(context, isArabic, isDark),
                        const SizedBox(height: 12),
                        _buildQuickToolsGrid(context, l10n, theme, isDark),
                        const SizedBox(height: 24),

                        // Daily Care Tip Card
                        _buildDailyTipCard(l10n, theme, isDark),
                        const SizedBox(height: 24),

                        // Beginner Friendly Highlights
                        if (beginnerPlants.isNotEmpty) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                l10n.beginnerFriendlyTitle,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              if (onNavigateToTab != null)
                                TextButton(
                                  onPressed: () =>
                                      onNavigateToTab!(1), // Go to catalog tab
                                  child: Text(
                                    isArabic ? 'عرض الكل' : 'View All',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 170,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: beginnerPlants.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final plant = beginnerPlants[index];
                                final name = isArabic
                                    ? plant.nameAr
                                    : plant.nameEn;

                                return SizedBox(
                                  width: 130,
                                  child: AppCard(
                                    padding: const EdgeInsets.all(12),
                                    borderRadius: 16,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              PlantDetailScreen(plant: plant),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        BotanicalIllustration(
                                          iconType: plant.iconType,
                                          size: 48,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${plant.wateringIntervalDays} ${l10n.daysUnit}',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, AppLocalizations l10n, bool isDark) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.spa_rounded,
            color: theme.colorScheme.primary,
            size: 26,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.homeWelcome,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.homeWelcomeSubtitle,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGardenStatusCard(
    BuildContext context, {
    required List<PlantEntity> duePlants,
    required int gardenCount,
    required AppLocalizations l10n,
    required bool isArabic,
    required ThemeData theme,
    required bool isDark,
  }) {
    final hasDue = duePlants.isNotEmpty;

    return AppCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      color: hasDue
          ? (isDark ? const Color(0xFF132838) : const Color(0xFFEBF5FA))
          : (isDark ? const Color(0xFF1B2E24) : const Color(0xFFEAF6EE)),
      borderColor: hasDue
          ? const Color(0xFF0077B6).withValues(alpha: 0.3)
          : AppColors.primary.withValues(alpha: 0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                hasDue ? Icons.water_drop_rounded : Icons.check_circle_rounded,
                color: hasDue ? const Color(0xFF0077B6) : AppColors.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.gardenStatusCardTitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: hasDue ? const Color(0xFF0077B6) : AppColors.primary,
                ),
              ),
              const Spacer(),
              if (onNavigateToTab != null)
                GestureDetector(
                  onTap: () => onNavigateToTab!(2), // Go to Garden Tab
                  child: Text(
                    isArabic ? 'حديقتي' : 'My Garden',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            hasDue
                ? '${duePlants.length} ${l10n.plantsNeedingWaterToday}'
                : l10n.allPlantsWatered,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          if (hasDue) ...[
            const SizedBox(height: 12),
            AppButton(
              label: l10n.waterAllDue,
              height: 42,
              icon: const Icon(
                Icons.water_drop_rounded,
                size: 18,
                color: Colors.white,
              ),
              onPressed: () {
                for (final p in duePlants) {
                  context.read<GardenBloc>().add(WaterGardenPlantEvent(p.id));
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.allDueWateredSuccess),
                    backgroundColor: AppColors.primary,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPlantOfTheDayCard(
    BuildContext context, {
    required PlantEntity plant,
    required AppLocalizations l10n,
    required bool isArabic,
    required ThemeData theme,
    required bool isDark,
  }) {
    final plantName = isArabic ? plant.nameAr : plant.nameEn;
    final tip = isArabic ? plant.proTipAr : plant.proTipEn;

    return AppCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(18),
      color: isDark ? const Color(0xFF222B24) : const Color(0xFFF4FAF6),
      borderColor: AppColors.primary.withValues(alpha: 0.25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.plantOfTheDay,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                '${plant.wateringIntervalDays} ${l10n.daysUnit}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              BotanicalIllustration(iconType: plant.iconType, size: 64),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plantName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      plant.scientificName,
                      style: const TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tip,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.3,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => PlantDetailScreen(plant: plant),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(l10n.viewPlantDetails),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickToolsGrid(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    bool isDark,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildMiniToolTile(
            title: l10n.plantDoctor,
            icon: Icons.healing_rounded,
            color: const Color(0xFF2A9D8F),
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const PlantDoctorScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMiniToolTile(
            title: l10n.plantQuiz,
            icon: Icons.quiz_rounded,
            color: const Color(0xFFE76F51),
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const PlantQuizScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMiniToolTile(
            title: l10n.waterCalculator,
            icon: Icons.water_drop_rounded,
            color: const Color(0xFF0077B6),
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const WaterCalculatorScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMiniToolTile(
            title: l10n.soilMix,
            icon: Icons.layers_rounded,
            color: const Color(0xFF8B5E3C),
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const SoilMixScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMiniToolTile({
    required String title,
    required IconData icon,
    required Color color,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      borderRadius: 14,
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTipCard(
    AppLocalizations l10n,
    ThemeData theme,
    bool isDark,
  ) {
    return AppCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      color: isDark ? const Color(0xFF2B2516) : const Color(0xFFFFFBEB),
      borderColor: const Color(0xFFE9C46A).withValues(alpha: 0.4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            color: Color(0xFFE9C46A),
            size: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dailyTipTitle,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.dailyTipText,
                  style: const TextStyle(fontSize: 12, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraLightMeterBanner(
    BuildContext context,
    bool isArabic,
    bool isDark,
  ) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      borderRadius: 18,
      color: isDark ? const Color(0xFF2A2417) : const Color(0xFFFFF9E6),
      borderColor: const Color(0xFFE9C46A).withValues(alpha: 0.4),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => const CameraLightMeterScreen(),
          ),
        );
      },
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF4A261).withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.camera_enhance_rounded,
              color: Color(0xFFE76F51),
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      isArabic
                          ? 'مقياس الإضاءة الحي'
                          : 'Live Camera Light Meter',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE76F51),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isArabic ? 'جديد' : 'NEW',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isArabic
                      ? 'قس شدة الإضاءة المحيطة في غرفتك لاختيار المكان المثالي لنبتتك.'
                      : 'Measure real-time ambient Lux with your camera to find the optimal spot.',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
