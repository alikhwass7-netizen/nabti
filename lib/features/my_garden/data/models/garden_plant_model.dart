import '../../domain/entities/garden_plant_entity.dart';

class GardenPlantModel extends GardenPlantEntity {
  const GardenPlantModel({
    required super.plantId,
    required super.addedDate,
    required super.lastWateredDate,
    super.customNote,
    super.photoPaths = const [],
  });

  factory GardenPlantModel.fromEntity(GardenPlantEntity entity) {
    return GardenPlantModel(
      plantId: entity.plantId,
      addedDate: entity.addedDate,
      lastWateredDate: entity.lastWateredDate,
      customNote: entity.customNote,
      photoPaths: entity.photoPaths,
    );
  }

  factory GardenPlantModel.fromJson(Map<dynamic, dynamic> json) {
    final rawPhotos = json['photo_paths'];
    final List<String> photos = rawPhotos is List
        ? rawPhotos.map((e) => e.toString()).toList()
        : const [];

    return GardenPlantModel(
      plantId: json['plant_id'] as String,
      addedDate: DateTime.parse(json['added_date'] as String),
      lastWateredDate: DateTime.parse(json['last_watered_date'] as String),
      customNote: json['custom_note'] as String?,
      photoPaths: photos,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plant_id': plantId,
      'added_date': addedDate.toIso8601String(),
      'last_watered_date': lastWateredDate.toIso8601String(),
      'custom_note': customNote,
      'photo_paths': photoPaths,
    };
  }
}
