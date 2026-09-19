import 'package:equatable/equatable.dart';
import '../../domain/entities/plant_entity.dart';

abstract class CatalogEvent extends Equatable {
  const CatalogEvent();

  @override
  List<Object?> get props => [];
}

class LoadCatalogEvent extends CatalogEvent {
  const LoadCatalogEvent();
}

class SearchQueryChangedEvent extends CatalogEvent {
  final String query;
  const SearchQueryChangedEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class CategoryFilterChangedEvent extends CatalogEvent {
  final String category; // 'all' or category key
  const CategoryFilterChangedEvent(this.category);

  @override
  List<Object?> get props => [category];
}

class AddCustomPlantEvent extends CatalogEvent {
  final PlantEntity plant;
  const AddCustomPlantEvent(this.plant);

  @override
  List<Object?> get props => [plant];
}
