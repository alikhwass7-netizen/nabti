import '../../../../core/utils/result.dart';
import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

class GetPlantByIdUseCase {
  final PlantRepository repository;

  const GetPlantByIdUseCase(this.repository);

  Future<Result<PlantEntity>> call(String id) {
    return repository.getPlantById(id);
  }
}
