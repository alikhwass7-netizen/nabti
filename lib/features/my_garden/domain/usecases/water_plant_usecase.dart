import '../../../../core/utils/result.dart';
import '../repositories/garden_repository.dart';

class WaterPlantUseCase {
  final GardenRepository repository;

  const WaterPlantUseCase(this.repository);

  Future<Result<void>> call(String plantId, DateTime wateredDate) {
    return repository.waterPlant(plantId, wateredDate);
  }
}
