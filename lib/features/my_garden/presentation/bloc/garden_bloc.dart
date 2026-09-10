import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/garden_plant_entity.dart';
import '../../domain/usecases/add_to_garden_usecase.dart';
import '../../domain/usecases/get_garden_plants_usecase.dart';
import '../../domain/usecases/remove_from_garden_usecase.dart';
import '../../domain/usecases/water_plant_usecase.dart';
import 'garden_event.dart';
import 'garden_state.dart';

class GardenBloc extends Bloc<GardenEvent, GardenState> {
  final GetGardenPlantsUseCase getGardenPlantsUseCase;
  final AddToGardenUseCase addToGardenUseCase;
  final RemoveFromGardenUseCase removeFromGardenUseCase;
  final WaterPlantUseCase waterPlantUseCase;

  GardenBloc({
    required this.getGardenPlantsUseCase,
    required this.addToGardenUseCase,
    required this.removeFromGardenUseCase,
    required this.waterPlantUseCase,
  }) : super(const GardenInitialState()) {
    on<LoadGardenEvent>(_onLoadGarden);
    on<AddToGardenEvent>(_onAddToGarden);
    on<RemoveFromGardenEvent>(_onRemoveFromGarden);
    on<WaterGardenPlantEvent>(_onWaterGardenPlant);
  }

  Future<void> _onLoadGarden(
    LoadGardenEvent event,
    Emitter<GardenState> emit,
  ) async {
    emit(const GardenLoadingState());
    final result = await getGardenPlantsUseCase();

    result.fold(
      (Failure failure) => emit(GardenErrorState(failure.message)),
      (List<GardenPlantEntity> plants) => emit(GardenLoadedState(plants)),
    );
  }

  Future<void> _onAddToGarden(
    AddToGardenEvent event,
    Emitter<GardenState> emit,
  ) async {
    await addToGardenUseCase(event.plant);
    add(const LoadGardenEvent());
  }

  Future<void> _onRemoveFromGarden(
    RemoveFromGardenEvent event,
    Emitter<GardenState> emit,
  ) async {
    await removeFromGardenUseCase(event.plantId);
    add(const LoadGardenEvent());
  }

  Future<void> _onWaterGardenPlant(
    WaterGardenPlantEvent event,
    Emitter<GardenState> emit,
  ) async {
    await waterPlantUseCase(event.plantId, DateTime.now());
    add(const LoadGardenEvent());
  }
}
