import '../../../../core/utils/result.dart';
import '../repositories/garden_repository.dart';

class RemoveFromGardenUseCase {
  final GardenRepository repository;

  const RemoveFromGardenUseCase(this.repository);

  Future<Result<void>> call(String plantId) {
    return repository.removeFromGarden(plantId);
  }
}
