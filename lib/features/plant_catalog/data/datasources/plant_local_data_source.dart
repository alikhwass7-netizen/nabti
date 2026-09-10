import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/plant_model.dart';

abstract class PlantLocalDataSource {
  Future<List<PlantModel>> getPlants();
  Future<PlantModel> getPlantById(String id);
}

class PlantLocalDataSourceImpl implements PlantLocalDataSource {
  List<PlantModel>? _cachedPlants;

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
      _cachedPlants = plants;
      return plants;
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
}
