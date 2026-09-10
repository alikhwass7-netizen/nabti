import 'package:equatable/equatable.dart';
import '../../domain/entities/garden_plant_entity.dart';

abstract class GardenEvent extends Equatable {
  const GardenEvent();

  @override
  List<Object?> get props => [];
}

class LoadGardenEvent extends GardenEvent {
  const LoadGardenEvent();
}

class AddToGardenEvent extends GardenEvent {
  final GardenPlantEntity plant;
  const AddToGardenEvent(this.plant);

  @override
  List<Object?> get props => [plant];
}

class RemoveFromGardenEvent extends GardenEvent {
  final String plantId;
  const RemoveFromGardenEvent(this.plantId);

  @override
  List<Object?> get props => [plantId];
}

class WaterGardenPlantEvent extends GardenEvent {
  final String plantId;
  const WaterGardenPlantEvent(this.plantId);

  @override
  List<Object?> get props => [plantId];
}
