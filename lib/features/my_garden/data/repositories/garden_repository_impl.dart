import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/garden_plant_entity.dart';
import '../../domain/repositories/garden_repository.dart';
import '../datasources/garden_local_data_source.dart';
import '../models/garden_plant_model.dart';

class GardenRepositoryImpl implements GardenRepository {
  final GardenLocalDataSource localDataSource;

  const GardenRepositoryImpl({required this.localDataSource});

  @override
  Future<Result<List<GardenPlantEntity>>> getGardenPlants() async {
    try {
      final plants = await localDataSource.getGardenPlants();
      return Success(plants);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> addToGarden(GardenPlantEntity plant) async {
    try {
      await localDataSource.addToGarden(GardenPlantModel.fromEntity(plant));
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> removeFromGarden(String plantId) async {
    try {
      await localDataSource.removeFromGarden(plantId);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> waterPlant(String plantId, DateTime wateredDate) async {
    try {
      await localDataSource.waterPlant(plantId, wateredDate);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }
}
