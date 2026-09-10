import 'package:equatable/equatable.dart';
import '../../domain/entities/plant_entity.dart';

abstract class CatalogState extends Equatable {
  const CatalogState();

  @override
  List<Object?> get props => [];
}

class CatalogInitialState extends CatalogState {
  const CatalogInitialState();
}

class CatalogLoadingState extends CatalogState {
  const CatalogLoadingState();
}

class CatalogLoadedState extends CatalogState {
  final List<PlantEntity> allPlants;
  final List<PlantEntity> filteredPlants;
  final String selectedCategory;
  final String searchQuery;

  const CatalogLoadedState({
    required this.allPlants,
    required this.filteredPlants,
    this.selectedCategory = 'all',
    this.searchQuery = '',
  });

  CatalogLoadedState copyWith({
    List<PlantEntity>? allPlants,
    List<PlantEntity>? filteredPlants,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return CatalogLoadedState(
      allPlants: allPlants ?? this.allPlants,
      filteredPlants: filteredPlants ?? this.filteredPlants,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    allPlants,
    filteredPlants,
    selectedCategory,
    searchQuery,
  ];
}

class CatalogErrorState extends CatalogState {
  final String message;
  const CatalogErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
