import 'package:equatable/equatable.dart';
import '../../domain/entities/garden_plant_entity.dart';

abstract class GardenState extends Equatable {
  const GardenState();

  @override
  List<Object?> get props => [];
}

class GardenInitialState extends GardenState {
  const GardenInitialState();
}

class GardenLoadingState extends GardenState {
  const GardenLoadingState();
}

class GardenLoadedState extends GardenState {
  final List<GardenPlantEntity> gardenPlants;

  const GardenLoadedState(this.gardenPlants);

  int get plantsCount => gardenPlants.length;

  @override
  List<Object?> get props => [gardenPlants];
}

class GardenErrorState extends GardenState {
  final String message;
  const GardenErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
