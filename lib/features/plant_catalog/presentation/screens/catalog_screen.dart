import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/plant_card.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../my_garden/domain/entities/garden_plant_entity.dart';
import '../../../my_garden/presentation/bloc/garden_bloc.dart';
import '../../../my_garden/presentation/bloc/garden_event.dart';
import '../../../my_garden/presentation/bloc/garden_state.dart';
import '../bloc/catalog_bloc.dart';
import '../bloc/catalog_event.dart';
import '../bloc/catalog_state.dart';
import '../widgets/category_filter_chips.dart';
import 'plant_detail_screen.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: AppSearchBar(
                hintText: l10n.searchPlaceholder,
                onChanged: (query) {
                  context.read<CatalogBloc>().add(
                    SearchQueryChangedEvent(query),
                  );
                },
              ),
            ),

            // Categories Filter
            BlocBuilder<CatalogBloc, CatalogState>(
              buildWhen: (previous, current) =>
                  current is CatalogLoadedState &&
                  (previous is! CatalogLoadedState ||
                      previous.selectedCategory != current.selectedCategory),
              builder: (context, state) {
                final selectedCategory = state is CatalogLoadedState
                    ? state.selectedCategory
                    : 'all';

                return CategoryFilterChips(
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    context.read<CatalogBloc>().add(
                      CategoryFilterChangedEvent(category),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 12),

            // Plants Grid / State Views
            Expanded(
              child: BlocBuilder<GardenBloc, GardenState>(
                builder: (context, gardenState) {
                  final gardenIds = gardenState is GardenLoadedState
                      ? gardenState.gardenPlants.map((p) => p.plantId).toSet()
                      : <String>{};

                  return BlocBuilder<CatalogBloc, CatalogState>(
                    builder: (context, catalogState) {
                      if (catalogState is CatalogLoadingState) {
                        return const LoadingView();
                      }

                      if (catalogState is CatalogErrorState) {
                        return ErrorView(
                          title: l10n.generalError,
                          message: catalogState.message,
                          onRetry: () {
                            context.read<CatalogBloc>().add(
                              const LoadCatalogEvent(),
                            );
                          },
                        );
                      }

                      if (catalogState is CatalogLoadedState) {
                        final plants = catalogState.filteredPlants;

                        if (plants.isEmpty) {
                          return EmptyView(
                            title: l10n.emptyCatalogTitle,
                            description: l10n.emptyCatalogDesc,
                            icon: Icons.search_off_rounded,
                          );
                        }

                        final screenWidth = MediaQuery.sizeOf(context).width;
                        final crossAxisCount = screenWidth > 900
                            ? 4
                            : (screenWidth > 600 ? 3 : 2);

                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                          physics: const BouncingScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                childAspectRatio: screenWidth > 600
                                    ? 0.78
                                    : 0.72,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                          itemCount: plants.length,
                          itemBuilder: (context, index) {
                            final plant = plants[index];
                            final isInGarden = gardenIds.contains(plant.id);

                            return PlantCard(
                              plant: plant,
                              isInGarden: isInGarden,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        PlantDetailScreen(plant: plant),
                                  ),
                                );
                              },
                              onGardenToggle: () {
                                final gardenBloc = context.read<GardenBloc>();
                                if (isInGarden) {
                                  gardenBloc.add(
                                    RemoveFromGardenEvent(plant.id),
                                  );
                                } else {
                                  gardenBloc.add(
                                    AddToGardenEvent(
                                      GardenPlantEntity(
                                        plantId: plant.id,
                                        addedDate: DateTime.now(),
                                        lastWateredDate: DateTime.now(),
                                      ),
                                    ),
                                  );
                                }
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
            ),
          ],
        ),
      ),
    );
  }
}
