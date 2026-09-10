import '../../../../core/utils/result.dart';
import '../entities/garden_plant_entity.dart';
import '../repositories/garden_repository.dart';

class GetGardenPlantsUseCase {
  final GardenRepository repository;

  const GetGardenPlantsUseCase(this.repository);

  Future<Result<List<GardenPlantEntity>>> call() {
    return repository.getGardenPlants();
  }
}
