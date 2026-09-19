import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/plant_entity.dart';
import '../../domain/usecases/get_plants_usecase.dart';
import '../../domain/usecases/save_custom_plant_usecase.dart';
import 'catalog_event.dart';
import 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetPlantsUseCase getPlantsUseCase;
  final SaveCustomPlantUseCase? saveCustomPlantUseCase;

  CatalogBloc({required this.getPlantsUseCase, this.saveCustomPlantUseCase})
    : super(const CatalogInitialState()) {
    on<LoadCatalogEvent>(_onLoadCatalog);
    on<SearchQueryChangedEvent>(_onSearchQueryChanged);
    on<CategoryFilterChangedEvent>(_onCategoryFilterChanged);
    on<AddCustomPlantEvent>(_onAddCustomPlant);
  }

  Future<void> _onLoadCatalog(
    LoadCatalogEvent event,
    Emitter<CatalogState> emit,
  ) async {
    emit(const CatalogLoadingState());
    final result = await getPlantsUseCase();

    result.fold(
      (Failure failure) => emit(CatalogErrorState(failure.message)),
      (List<PlantEntity> plants) =>
          emit(CatalogLoadedState(allPlants: plants, filteredPlants: plants)),
    );
  }

  void _onSearchQueryChanged(
    SearchQueryChangedEvent event,
    Emitter<CatalogState> emit,
  ) {
    final currentState = state;
    if (currentState is! CatalogLoadedState) return;

    final filtered = _applyFilters(
      currentState.allPlants,
      category: currentState.selectedCategory,
      query: event.query,
    );

    emit(
      currentState.copyWith(searchQuery: event.query, filteredPlants: filtered),
    );
  }

  void _onCategoryFilterChanged(
    CategoryFilterChangedEvent event,
    Emitter<CatalogState> emit,
  ) {
    final currentState = state;
    if (currentState is! CatalogLoadedState) return;

    final filtered = _applyFilters(
      currentState.allPlants,
      category: event.category,
      query: currentState.searchQuery,
    );

    emit(
      currentState.copyWith(
        selectedCategory: event.category,
        filteredPlants: filtered,
      ),
    );
  }

  Future<void> _onAddCustomPlant(
    AddCustomPlantEvent event,
    Emitter<CatalogState> emit,
  ) async {
    if (saveCustomPlantUseCase != null) {
      await saveCustomPlantUseCase!(event.plant);
    }
    final currentState = state;
    if (currentState is CatalogLoadedState) {
      final updatedAll = [event.plant, ...currentState.allPlants];
      final filtered = _applyFilters(
        updatedAll,
        category: currentState.selectedCategory,
        query: currentState.searchQuery,
      );
      emit(
        currentState.copyWith(allPlants: updatedAll, filteredPlants: filtered),
      );
    }
  }

  List<PlantEntity> _applyFilters(
    List<PlantEntity> plants, {
    required String category,
    required String query,
  }) {
    final cleanQuery = query.trim().toLowerCase();

    return plants.where((plant) {
      // 1. Category check
      final matchesCategory = switch (category) {
        'all' => true,
        'low_light' => plant.category == 'low_light',
        'beginners' =>
          plant.category == 'beginners' || plant.difficulty == 'easy',
        'pet_friendly' => plant.petFriendly,
        'succulents' => plant.category == 'succulents',
        'air_purifying' => plant.category == 'air_purifying',
        _ => true,
      };

      if (!matchesCategory) return false;

      // 2. Search query check
      if (cleanQuery.isEmpty) return true;

      final nameAr = plant.nameAr.toLowerCase();
      final nameEn = plant.nameEn.toLowerCase();
      final scientific = plant.scientificName.toLowerCase();

      return nameAr.contains(cleanQuery) ||
          nameEn.contains(cleanQuery) ||
          scientific.contains(cleanQuery);
    }).toList();
  }
}
