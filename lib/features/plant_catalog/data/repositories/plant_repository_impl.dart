import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/plant_entity.dart';
import '../../domain/repositories/plant_repository.dart';
import '../datasources/plant_local_data_source.dart';
import '../models/plant_model.dart';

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

  @override
  Future<Result<void>> saveCustomPlant(PlantEntity plant) async {
    try {
      final model = PlantModel(
        id: plant.id,
        nameAr: plant.nameAr,
        nameEn: plant.nameEn,
        scientificName: plant.scientificName,
        category: plant.category,
        wateringIntervalDays: plant.wateringIntervalDays,
        wateringGuideAr: plant.wateringGuideAr,
        wateringGuideEn: plant.wateringGuideEn,
        lightRequirementAr: plant.lightRequirementAr,
        lightRequirementEn: plant.lightRequirementEn,
        soilAndHumidityAr: plant.soilAndHumidityAr,
        soilAndHumidityEn: plant.soilAndHumidityEn,
        petFriendly: plant.petFriendly,
        proTipAr: plant.proTipAr,
        proTipEn: plant.proTipEn,
        difficulty: plant.difficulty,
        iconType: plant.iconType,
      );
      await localDataSource.saveCustomPlant(model);
      return const Success(null);
    } catch (e) {
      return Error(AssetNotFoundFailure(message: e.toString()));
    }
  }
}
