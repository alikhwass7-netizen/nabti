import 'package:equatable/equatable.dart';

/// Pure domain entity representing a shade/indoor plant
class PlantEntity extends Equatable {
  final String id;
  final String nameAr;
  final String nameEn;
  final String scientificName;
  final String category;
  final int wateringIntervalDays;
  final String wateringGuideAr;
  final String wateringGuideEn;
  final String lightRequirementAr;
  final String lightRequirementEn;
  final String soilAndHumidityAr;
  final String soilAndHumidityEn;
  final bool petFriendly;
  final String proTipAr;
  final String proTipEn;
  final String difficulty;
  final String iconType;

  const PlantEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.scientificName,
    required this.category,
    required this.wateringIntervalDays,
    required this.wateringGuideAr,
    required this.wateringGuideEn,
    required this.lightRequirementAr,
    required this.lightRequirementEn,
    required this.soilAndHumidityAr,
    required this.soilAndHumidityEn,
    required this.petFriendly,
    required this.proTipAr,
    required this.proTipEn,
    required this.difficulty,
    required this.iconType,
  });

  @override
  List<Object?> get props => [
    id,
    nameAr,
    nameEn,
    scientificName,
    category,
    wateringIntervalDays,
    wateringGuideAr,
    wateringGuideEn,
    lightRequirementAr,
    lightRequirementEn,
    soilAndHumidityAr,
    soilAndHumidityEn,
    petFriendly,
    proTipAr,
    proTipEn,
    difficulty,
    iconType,
  ];
}
