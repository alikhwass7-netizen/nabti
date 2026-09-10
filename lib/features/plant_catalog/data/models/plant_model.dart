import '../../domain/entities/plant_entity.dart';

class PlantModel extends PlantEntity {
  const PlantModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.scientificName,
    required super.category,
    required super.wateringIntervalDays,
    required super.wateringGuideAr,
    required super.wateringGuideEn,
    required super.lightRequirementAr,
    required super.lightRequirementEn,
    required super.soilAndHumidityAr,
    required super.soilAndHumidityEn,
    required super.petFriendly,
    required super.proTipAr,
    required super.proTipEn,
    required super.difficulty,
    required super.iconType,
  });

  factory PlantModel.fromJson(Map<String, dynamic> json) {
    return PlantModel(
      id: json['id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      scientificName: json['scientific_name'] as String,
      category: json['category'] as String,
      wateringIntervalDays: json['watering_interval_days'] as int,
      wateringGuideAr: json['watering_guide_ar'] as String,
      wateringGuideEn: json['watering_guide_en'] as String,
      lightRequirementAr: json['light_requirement_ar'] as String,
      lightRequirementEn: json['light_requirement_en'] as String,
      soilAndHumidityAr: json['soil_and_humidity_ar'] as String,
      soilAndHumidityEn: json['soil_and_humidity_en'] as String,
      petFriendly: json['pet_friendly'] as bool,
      proTipAr: json['pro_tip_ar'] as String,
      proTipEn: json['pro_tip_en'] as String,
      difficulty: json['difficulty'] as String? ?? 'easy',
      iconType: json['icon_type'] as String? ?? 'generic',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'scientific_name': scientificName,
      'category': category,
      'watering_interval_days': wateringIntervalDays,
      'watering_guide_ar': wateringGuideAr,
      'watering_guide_en': wateringGuideEn,
      'light_requirement_ar': lightRequirementAr,
      'light_requirement_en': lightRequirementEn,
      'soil_and_humidity_ar': soilAndHumidityAr,
      'soil_and_humidity_en': soilAndHumidityEn,
      'pet_friendly': petFriendly,
      'pro_tip_ar': proTipAr,
      'pro_tip_en': proTipEn,
      'difficulty': difficulty,
      'icon_type': iconType,
    };
  }
}
