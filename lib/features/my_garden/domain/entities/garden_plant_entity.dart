import 'package:equatable/equatable.dart';

/// Entity representing a plant saved in the user's personal garden
class GardenPlantEntity extends Equatable {
  final String plantId;
  final DateTime addedDate;
  final DateTime lastWateredDate;
  final String? customNote;
  final List<String> photoPaths;

  const GardenPlantEntity({
    required this.plantId,
    required this.addedDate,
    required this.lastWateredDate,
    this.customNote,
    this.photoPaths = const [],
  });

  GardenPlantEntity copyWith({
    String? plantId,
    DateTime? addedDate,
    DateTime? lastWateredDate,
    String? customNote,
    List<String>? photoPaths,
  }) {
    return GardenPlantEntity(
      plantId: plantId ?? this.plantId,
      addedDate: addedDate ?? this.addedDate,
      lastWateredDate: lastWateredDate ?? this.lastWateredDate,
      customNote: customNote ?? this.customNote,
      photoPaths: photoPaths ?? this.photoPaths,
    );
  }

  @override
  List<Object?> get props => [
    plantId,
    addedDate,
    lastWateredDate,
    customNote,
    photoPaths,
  ];
}
