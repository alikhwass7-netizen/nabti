import 'package:flutter/material.dart';
import '../../features/plant_catalog/domain/entities/plant_entity.dart';
import 'app_card.dart';
import 'app_badge.dart';
import 'botanical_illustration.dart';

/// Card used in Catalog grid displaying plant preview, requirements, and garden status
class PlantCard extends StatelessWidget {
  final PlantEntity plant;
  final bool isInGarden;
  final VoidCallback onTap;
  final VoidCallback? onGardenToggle;

  const PlantCard({
    super.key,
    required this.plant,
    required this.isInGarden,
    required this.onTap,
    this.onGardenToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final plantName = isArabic ? plant.nameAr : plant.nameEn;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with illustration and garden icon
          Stack(
            children: [
              // Hero botanical illustration container
              Center(
                child: Hero(
                  tag: 'plant_img_${plant.id}',
                  child: BotanicalIllustration(
                    iconType: plant.iconType,
                    size: 84,
                  ),
                ),
              ),
              // Garden badge / toggle
              PositionedDirectional(
                top: 0,
                end: 0,
                child: InkWell(
                  onTap: onGardenToggle,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isInGarden
                          ? (isDark
                                ? const Color(0xFF1E3529)
                                : const Color(0xFFD8F3DC))
                          : (isDark
                                ? Colors.white10
                                : Colors.black.withValues(alpha: 0.04)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isInGarden ? Icons.yard_rounded : Icons.yard_outlined,
                      size: 20,
                      color: isInGarden
                          ? theme.colorScheme.primary
                          : (isDark ? Colors.white54 : Colors.black45),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Plant Name
          Text(
            plantName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          // Scientific Name
          Text(
            plant.scientificName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: isDark ? const Color(0xFF8BA598) : const Color(0xFF6B8276),
            ),
          ),
          const Spacer(),
          // Requirement badges (Water & Pet)
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              AppBadge(
                label: isArabic
                    ? 'كل ${plant.wateringIntervalDays} أيام'
                    : '${plant.wateringIntervalDays}d',
                variant: AppBadgeVariant.water,
                icon: const Icon(
                  Icons.water_drop_rounded,
                  size: 12,
                  color: Color(0xFF0284C7),
                ),
              ),
              if (plant.petFriendly)
                AppBadge(
                  label: isArabic ? 'أليف' : 'Pet Safe',
                  variant: AppBadgeVariant.petFriendly,
                  icon: const Icon(
                    Icons.pets_rounded,
                    size: 12,
                    color: Color(0xFF16A34A),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
