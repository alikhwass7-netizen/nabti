import '../../../../core/utils/result.dart';
import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

class SaveCustomPlantUseCase {
  final PlantRepository repository;

  const SaveCustomPlantUseCase(this.repository);

  Future<Result<void>> call(PlantEntity plant) {
    return repository.saveCustomPlant(plant);
  }
}
