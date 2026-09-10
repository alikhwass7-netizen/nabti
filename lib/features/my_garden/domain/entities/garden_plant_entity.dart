import 'package:equatable/equatable.dart';

/// Entity representing a plant saved in the user's personal garden
class GardenPlantEntity extends Equatable {
  final String plantId;
  final DateTime addedDate;
  final DateTime lastWateredDate;
  final String? customNote;

  const GardenPlantEntity({
    required this.plantId,
    required this.addedDate,
    required this.lastWateredDate,
    this.customNote,
  });

  GardenPlantEntity copyWith({
    String? plantId,
    DateTime? addedDate,
    DateTime? lastWateredDate,
    String? customNote,
  }) {
    return GardenPlantEntity(
      plantId: plantId ?? this.plantId,
      addedDate: addedDate ?? this.addedDate,
      lastWateredDate: lastWateredDate ?? this.lastWateredDate,
      customNote: customNote ?? this.customNote,
    );
  }

  @override
  List<Object?> get props => [plantId, addedDate, lastWateredDate, customNote];
}
