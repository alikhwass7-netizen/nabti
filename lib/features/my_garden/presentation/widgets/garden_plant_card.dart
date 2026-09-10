import 'package:flutter/material.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../domain/entities/garden_plant_entity.dart';

class GardenPlantCard extends StatelessWidget {
  final GardenPlantEntity gardenPlant;
  final PlantEntity plant;
  final VoidCallback onTap;
  final VoidCallback onWaterNow;
  final VoidCallback onRemove;

  const GardenPlantCard({
    super.key,
    required this.gardenPlant,
    required this.plant,
    required this.onTap,
    required this.onWaterNow,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final plantName = isArabic ? plant.nameAr : plant.nameEn;
    final status = DateHelper.getWateringStatus(
      lastWateredDate: gardenPlant.lastWateredDate,
      intervalDays: plant.wateringIntervalDays,
    );

    final daysRemaining = DateHelper.daysUntilNextWatering(
      lastWateredDate: gardenPlant.lastWateredDate,
      intervalDays: plant.wateringIntervalDays,
    );

    final progress = DateHelper.calculateWateringProgress(
      lastWateredDate: gardenPlant.lastWateredDate,
      intervalDays: plant.wateringIntervalDays,
    );

    final (
      statusColor,
      statusBgColor,
      statusLabel,
      statusIcon,
    ) = switch (status) {
      WateringStatus.overdue => (
        const Color(0xFFE63946),
        isDark ? const Color(0xFF381419) : const Color(0xFFFFE5E7),
        l10n.overdueWatering,
        Icons.warning_amber_rounded,
      ),
      WateringStatus.needsWaterToday => (
        const Color(0xFF0284C7),
        isDark ? const Color(0xFF0F2C3D) : const Color(0xFFE0F2FE),
        l10n.needsWaterToday,
        Icons.water_drop_rounded,
      ),
      WateringStatus.wateredRecently => (
        const Color(0xFF2D6A4F),
        isDark ? const Color(0xFF142B20) : const Color(0xFFE8F5EE),
        daysRemaining == 1 ? l10n.oneDayLeft : l10n.daysLeft(daysRemaining),
        Icons.check_circle_outline_rounded,
      ),
    };

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      borderRadius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: Illustration + Info + Remove button
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'plant_img_${plant.id}',
                child: BotanicalIllustration(
                  iconType: plant.iconType,
                  size: 68,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plantName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      plant.scientificName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: isDark
                            ? const Color(0xFF8DA396)
                            : const Color(0xFF6B8377),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, size: 14, color: statusColor),
                          const SizedBox(width: 6),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                color: isDark ? Colors.white38 : Colors.black38,
                onPressed: onRemove,
                splashRadius: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Hydration Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (1.0 - progress).clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: isDark
                  ? const Color(0xFF24332B)
                  : const Color(0xFFE2EDE6),
              valueColor: AlwaysStoppedAnimation<Color>(
                status == WateringStatus.overdue
                    ? const Color(0xFFE63946)
                    : theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Bottom Bar: Last Watered Date + Quick "Water Now" button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.lastWatered(
                      DateHelper.formatDisplayDate(
                        gardenPlant.lastWateredDate,
                        Localizations.localeOf(context).languageCode,
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? const Color(0xFF8DA396)
                          : const Color(0xFF688074),
                    ),
                  ),
                ],
              ),
              AppButton(
                label: l10n.waterNow,
                icon: const Icon(Icons.water_drop_rounded, size: 16),
                variant: AppButtonVariant.tonal,
                backgroundColor: isDark
                    ? const Color(0xFF103322)
                    : const Color(0xFFD8F3DC),
                foregroundColor: theme.colorScheme.primary,
                height: 38,
                borderRadius: 10,
                onPressed: onWaterNow,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
