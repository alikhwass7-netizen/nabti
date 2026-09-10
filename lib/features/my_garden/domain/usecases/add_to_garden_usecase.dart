import '../../../../core/utils/result.dart';
import '../entities/garden_plant_entity.dart';
import '../repositories/garden_repository.dart';

class AddToGardenUseCase {
  final GardenRepository repository;

  const AddToGardenUseCase(this.repository);

  Future<Result<void>> call(GardenPlantEntity plant) {
    return repository.addToGarden(plant);
  }
}
