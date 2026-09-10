import '../../../../core/utils/result.dart';
import '../entities/garden_plant_entity.dart';

abstract class GardenRepository {
  Future<Result<List<GardenPlantEntity>>> getGardenPlants();
  Future<Result<void>> addToGarden(GardenPlantEntity plant);
  Future<Result<void>> removeFromGarden(String plantId);
  Future<Result<void>> waterPlant(String plantId, DateTime wateredDate);
}
