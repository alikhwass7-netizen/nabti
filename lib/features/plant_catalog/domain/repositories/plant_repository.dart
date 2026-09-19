import '../../../../core/utils/result.dart';
import '../entities/plant_entity.dart';

abstract class PlantRepository {
  Future<Result<List<PlantEntity>>> getPlants();
  Future<Result<PlantEntity>> getPlantById(String id);
  Future<Result<void>> saveCustomPlant(PlantEntity plant);
}
