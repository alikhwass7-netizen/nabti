import 'package:hive_ce/hive.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/garden_plant_model.dart';

abstract class GardenLocalDataSource {
  Future<List<GardenPlantModel>> getGardenPlants();
  Future<void> addToGarden(GardenPlantModel plant);
  Future<void> removeFromGarden(String plantId);
  Future<void> waterPlant(String plantId, DateTime wateredDate);
}

class GardenLocalDataSourceImpl implements GardenLocalDataSource {
  final Box<dynamic> gardenBox;

  GardenLocalDataSourceImpl({required this.gardenBox});

  @override
  Future<List<GardenPlantModel>> getGardenPlants() async {
    try {
      final List<GardenPlantModel> plants = [];
      for (final dynamic value in gardenBox.values) {
        if (value is Map) {
          plants.add(GardenPlantModel.fromJson(value));
        }
      }
      return plants;
    } catch (e) {
      throw CacheException('Failed to read plants from Hive: ${e.toString()}');
    }
  }

  @override
  Future<void> addToGarden(GardenPlantModel plant) async {
    try {
      await gardenBox.put(plant.plantId, plant.toJson());
    } catch (e) {
      throw CacheException('Failed to add plant to Hive: ${e.toString()}');
    }
  }

  @override
  Future<void> removeFromGarden(String plantId) async {
    try {
      await gardenBox.delete(plantId);
    } catch (e) {
      throw CacheException('Failed to remove plant from Hive: ${e.toString()}');
    }
  }

  @override
  Future<void> waterPlant(String plantId, DateTime wateredDate) async {
    try {
      final dynamic raw = gardenBox.get(plantId);
      if (raw is Map) {
        final existing = GardenPlantModel.fromJson(raw);
        final updated = existing.copyWith(lastWateredDate: wateredDate);
        await gardenBox.put(
          plantId,
          GardenPlantModel.fromEntity(updated).toJson(),
        );
      }
    } catch (e) {
      throw CacheException(
        'Failed to update watering date in Hive: ${e.toString()}',
      );
    }
  }
}
