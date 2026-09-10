import '../../domain/entities/garden_plant_entity.dart';

class GardenPlantModel extends GardenPlantEntity {
  const GardenPlantModel({
    required super.plantId,
    required super.addedDate,
    required super.lastWateredDate,
    super.customNote,
  });

  factory GardenPlantModel.fromEntity(GardenPlantEntity entity) {
    return GardenPlantModel(
      plantId: entity.plantId,
      addedDate: entity.addedDate,
      lastWateredDate: entity.lastWateredDate,
      customNote: entity.customNote,
    );
  }

  factory GardenPlantModel.fromJson(Map<dynamic, dynamic> json) {
    return GardenPlantModel(
      plantId: json['plant_id'] as String,
      addedDate: DateTime.parse(json['added_date'] as String),
      lastWateredDate: DateTime.parse(json['last_watered_date'] as String),
      customNote: json['custom_note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plant_id': plantId,
      'added_date': addedDate.toIso8601String(),
      'last_watered_date': lastWateredDate.toIso8601String(),
      'custom_note': customNote,
    };
  }
}
