import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../../plant_catalog/presentation/screens/plant_detail_screen.dart';
import '../bloc/garden_bloc.dart';
import '../bloc/garden_event.dart';
import '../bloc/garden_state.dart';
import '../widgets/garden_plant_card.dart';

class MyGardenScreen extends StatelessWidget {
  final VoidCallback? onExploreCatalog;

  const MyGardenScreen({super.key, this.onExploreCatalog});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.yard_rounded,
                color: theme.colorScheme.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              l10n.myGarden,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ],
        ),
      ),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, catalogState) {
          final Map<String, PlantEntity> plantLookup = {};
          if (catalogState is CatalogLoadedState) {
            for (final p in catalogState.allPlants) {
              plantLookup[p.id] = p;
            }
          }

          return BlocBuilder<GardenBloc, GardenState>(
            builder: (context, gardenState) {
              if (gardenState is GardenLoadingState) {
                return const LoadingView();
              }

              if (gardenState is GardenErrorState) {
                return ErrorView(
                  title: l10n.generalError,
                  message: gardenState.message,
                  onRetry: () {
                    context.read<GardenBloc>().add(const LoadGardenEvent());
                  },
                );
              }

              if (gardenState is GardenLoadedState) {
                final gardenPlants = gardenState.gardenPlants;

                if (gardenPlants.isEmpty) {
                  return EmptyView(
                    title: l10n.emptyGardenTitle,
                    description: l10n.emptyGardenDesc,
                    icon: Icons.yard_outlined,
                    actionLabel: l10n.exploreCatalog,
                    onAction: onExploreCatalog,
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                  physics: const BouncingScrollPhysics(),
                  itemCount: gardenPlants.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final gardenPlant = gardenPlants[index];
                    final plant = plantLookup[gardenPlant.plantId];

                    if (plant == null) {
                      return const SizedBox.shrink();
                    }

                    return GardenPlantCard(
                      gardenPlant: gardenPlant,
                      plant: plant,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => PlantDetailScreen(plant: plant),
                          ),
                        );
                      },
                      onWaterNow: () {
                        context.read<GardenBloc>().add(
                          WaterGardenPlantEvent(plant.id),
                        );
                        final plantName = isArabic
                            ? plant.nameAr
                            : plant.nameEn;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.wateringRecorded(plantName)),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      onRemove: () {
                        context.read<GardenBloc>().add(
                          RemoveFromGardenEvent(plant.id),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.plantRemovedSuccess),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      onNoteChanged: (newNote) {
                        context.read<GardenBloc>().add(
                          AddToGardenEvent(
                            gardenPlant.copyWith(customNote: newNote),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.noteSaved),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    );
                  },
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}
