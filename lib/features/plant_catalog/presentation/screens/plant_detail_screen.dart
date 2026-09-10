import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../my_garden/domain/entities/garden_plant_entity.dart';
import '../../../my_garden/presentation/bloc/garden_bloc.dart';
import '../../../my_garden/presentation/bloc/garden_event.dart';
import '../../../my_garden/presentation/bloc/garden_state.dart';
import '../../domain/entities/plant_entity.dart';

class PlantDetailScreen extends StatelessWidget {
  final PlantEntity plant;

  const PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final plantName = isArabic ? plant.nameAr : plant.nameEn;
    final wateringGuide = isArabic
        ? plant.wateringGuideAr
        : plant.wateringGuideEn;
    final lightRequirement = isArabic
        ? plant.lightRequirementAr
        : plant.lightRequirementEn;
    final soilHumidity = isArabic
        ? plant.soilAndHumidityAr
        : plant.soilAndHumidityEn;
    final proTip = isArabic ? plant.proTipAr : plant.proTipEn;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Elegant Botanical Sliver App Bar
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            stretch: true,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: isDark
                    ? Colors.black.withValues(alpha: 0.6)
                    : Colors.white.withValues(alpha: 0.85),
                child: BackButton(color: theme.colorScheme.onSurface),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: isDark
                        ? [
                            const Color(0xFF13281E),
                            theme.scaffoldBackgroundColor,
                          ]
                        : [
                            const Color(0xFFD8F3DC),
                            theme.scaffoldBackgroundColor,
                          ],
                  ),
                ),
                child: Center(
                  child: Hero(
                    tag: 'plant_img_${plant.id}',
                    child: BotanicalIllustration(
                      iconType: plant.iconType,
                      size: 150,
                      hasBackground: true,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content body
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Scientific Name
                  Text(
                    plantName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.onSurface,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.science_outlined,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        plant.scientificName,
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          color: isDark
                              ? const Color(0xFF9AB2A5)
                              : const Color(0xFF5B7366),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Quick Badges
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AppBadge(
                        label: l10n.everyNDays(plant.wateringIntervalDays),
                        variant: AppBadgeVariant.water,
                        icon: const Icon(
                          Icons.water_drop_rounded,
                          size: 14,
                          color: Color(0xFF0284C7),
                        ),
                      ),
                      AppBadge(
                        label: plant.petFriendly
                            ? l10n.petFriendly
                            : l10n.toxicToPets,
                        variant: plant.petFriendly
                            ? AppBadgeVariant.petFriendly
                            : AppBadgeVariant.warning,
                        icon: Icon(
                          plant.petFriendly
                              ? Icons.pets_rounded
                              : Icons.warning_rounded,
                          size: 14,
                          color: plant.petFriendly
                              ? const Color(0xFF16A34A)
                              : const Color(0xFFE11D48),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 1. Watering Schedule Card
                  _buildDetailCard(
                    context,
                    title: l10n.wateringSchedule,
                    subtitle: l10n.everyNDays(plant.wateringIntervalDays),
                    content: wateringGuide,
                    icon: Icons.water_drop_rounded,
                    iconColor: const Color(0xFF0284C7),
                    iconBgColor: isDark
                        ? const Color(0xFF0E2838)
                        : const Color(0xFFE0F2FE),
                  ),
                  const SizedBox(height: 14),

                  // 2. Light Requirement Card
                  _buildDetailCard(
                    context,
                    title: l10n.lightRequirement,
                    content: lightRequirement,
                    icon: Icons.wb_sunny_rounded,
                    iconColor: const Color(0xFFD97706),
                    iconBgColor: isDark
                        ? const Color(0xFF332414)
                        : const Color(0xFFFEF3C7),
                  ),
                  const SizedBox(height: 14),

                  // 3. Soil & Humidity Card
                  _buildDetailCard(
                    context,
                    title: l10n.soilAndHumidity,
                    content: soilHumidity,
                    icon: Icons.grass_rounded,
                    iconColor: const Color(0xFF2D6A4F),
                    iconBgColor: isDark
                        ? const Color(0xFF193325)
                        : const Color(0xFFE8F5EE),
                  ),
                  const SizedBox(height: 14),

                  // 4. Pro Tip Card
                  _buildDetailCard(
                    context,
                    title: l10n.proTip,
                    content: proTip,
                    icon: Icons.lightbulb_rounded,
                    iconColor: const Color(0xFF8338EC),
                    iconBgColor: isDark
                        ? const Color(0xFF2A1C3D)
                        : const Color(0xFFF3E8FF),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Garden Action Bar
      bottomNavigationBar: BlocBuilder<GardenBloc, GardenState>(
        builder: (context, gardenState) {
          final isInGarden =
              gardenState is GardenLoadedState &&
              gardenState.gardenPlants.any((p) => p.plantId == plant.id);

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              border: Border(
                top: BorderSide(
                  color: isDark
                      ? theme.colorScheme.outline
                      : const Color(0xFFE2EDE5),
                  width: 1,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: AppButton(
                label: isInGarden ? l10n.removeFromGarden : l10n.addToGarden,
                icon: Icon(
                  isInGarden
                      ? Icons.remove_circle_outline_rounded
                      : Icons.yard_rounded,
                  size: 20,
                ),
                variant: isInGarden
                    ? AppButtonVariant.outlined
                    : AppButtonVariant.filled,
                foregroundColor: isInGarden ? theme.colorScheme.error : null,
                onPressed: () {
                  final gardenBloc = context.read<GardenBloc>();
                  if (isInGarden) {
                    gardenBloc.add(RemoveFromGardenEvent(plant.id));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.plantRemovedSuccess),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  } else {
                    final gardenPlant = GardenPlantEntity(
                      plantId: plant.id,
                      addedDate: DateTime.now(),
                      lastWateredDate: DateTime.now(),
                    );
                    gardenBloc.add(AddToGardenEvent(gardenPlant));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.plantAddedSuccess),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailCard(
    BuildContext context, {
    required String title,
    String? subtitle,
    required String content,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: iconColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
