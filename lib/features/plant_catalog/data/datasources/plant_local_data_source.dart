import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive_ce/hive.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/plant_model.dart';

abstract class PlantLocalDataSource {
  Future<List<PlantModel>> getPlants();
  Future<PlantModel> getPlantById(String id);
  Future<void> saveCustomPlant(PlantModel plant);
}

class PlantLocalDataSourceImpl implements PlantLocalDataSource {
  final Box<dynamic>? customPlantsBox;
  List<PlantModel>? _cachedPlants;

  PlantLocalDataSourceImpl({this.customPlantsBox});

  @override
  Future<List<PlantModel>> getPlants() async {
    if (_cachedPlants != null && _cachedPlants!.isNotEmpty) {
      return _cachedPlants!;
    }

    try {
      final jsonString = await rootBundle.loadString(
        AppConstants.plantsJsonPath,
      );
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      final plants = jsonList
          .map((item) => PlantModel.fromJson(item as Map<String, dynamic>))
          .toList();

      final customPlants = <PlantModel>[];
      if (customPlantsBox != null) {
        for (final raw in customPlantsBox!.values) {
          if (raw is Map) {
            try {
              customPlants.add(
                PlantModel.fromJson(Map<String, dynamic>.from(raw)),
              );
            } catch (_) {}
          }
        }
      }

      _cachedPlants = [...customPlants, ...plants];
      return _cachedPlants!;
    } catch (e) {
      throw LocalAssetException(
        'Failed to load plants catalog: ${e.toString()}',
      );
    }
  }

  @override
  Future<PlantModel> getPlantById(String id) async {
    final plants = await getPlants();
    final plant = plants.cast<PlantModel?>().firstWhere(
      (p) => p?.id == id,
      orElse: () => null,
    );
    if (plant == null) {
      throw const LocalAssetException('Plant not found');
    }
    return plant;
  }

  @override
  Future<void> saveCustomPlant(PlantModel plant) async {
    try {
      if (customPlantsBox != null) {
        await customPlantsBox!.put(plant.id, plant.toJson());
      }
      if (_cachedPlants != null) {
        _cachedPlants!.insert(0, plant);
      }
    } catch (e) {
      throw LocalAssetException('Failed to save custom plant: $e');
    }
  }
}
