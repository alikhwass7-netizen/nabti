import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/plant_entity.dart';
import '../../domain/repositories/plant_repository.dart';
import '../datasources/plant_local_data_source.dart';

class PlantRepositoryImpl implements PlantRepository {
  final PlantLocalDataSource localDataSource;

  const PlantRepositoryImpl({required this.localDataSource});

  @override
  Future<Result<List<PlantEntity>>> getPlants() async {
    try {
      final plants = await localDataSource.getPlants();
      return Success(plants);
    } catch (e) {
      return Error(AssetNotFoundFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<PlantEntity>> getPlantById(String id) async {
    try {
      final plant = await localDataSource.getPlantById(id);
      return Success(plant);
    } catch (e) {
      return Error(AssetNotFoundFailure(message: e.toString()));
    }
  }
}
