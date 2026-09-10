import '../../../../core/utils/result.dart';
import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

class GetPlantsUseCase {
  final PlantRepository repository;

  const GetPlantsUseCase(this.repository);

  Future<Result<List<PlantEntity>>> call() {
    return repository.getPlants();
  }
}
