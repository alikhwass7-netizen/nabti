import 'package:equatable/equatable.dart';

enum PlantPart { leaves, stems, rootsSoil }

class PlantSymptomEntity extends Equatable {
  final String id;
  final String titleAr;
  final String titleEn;
  final PlantPart part;
  final String descriptionAr;
  final String descriptionEn;
  final List<String> causesAr;
  final List<String> causesEn;
  final List<String> treatmentsAr;
  final List<String> treatmentsEn;
  final String preventionAr;
  final String preventionEn;
  final String severity; // mild, moderate, severe

  const PlantSymptomEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.part,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.causesAr,
    required this.causesEn,
    required this.treatmentsAr,
    required this.treatmentsEn,
    required this.preventionAr,
    required this.preventionEn,
    required this.severity,
  });

  @override
  List<Object?> get props => [
    id,
    titleAr,
    titleEn,
    part,
    descriptionAr,
    descriptionEn,
    causesAr,
    causesEn,
    treatmentsAr,
    treatmentsEn,
    preventionAr,
    preventionEn,
    severity,
  ];
}
