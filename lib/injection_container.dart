import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'core/constants/app_constants.dart';
import 'features/my_garden/data/datasources/garden_local_data_source.dart';
import 'features/my_garden/data/repositories/garden_repository_impl.dart';
import 'features/my_garden/domain/repositories/garden_repository.dart';
import 'features/my_garden/domain/usecases/add_to_garden_usecase.dart';
import 'features/my_garden/domain/usecases/get_garden_plants_usecase.dart';
import 'features/my_garden/domain/usecases/remove_from_garden_usecase.dart';
import 'features/my_garden/domain/usecases/water_plant_usecase.dart';
import 'features/my_garden/presentation/bloc/garden_bloc.dart';
import 'features/plant_catalog/data/datasources/plant_local_data_source.dart';
import 'features/plant_catalog/data/repositories/plant_repository_impl.dart';
import 'features/plant_catalog/domain/repositories/plant_repository.dart';
import 'features/plant_catalog/domain/usecases/get_plant_by_id_usecase.dart';
import 'features/plant_catalog/domain/usecases/get_plants_usecase.dart';
import 'features/plant_catalog/domain/usecases/save_custom_plant_usecase.dart';
import 'features/plant_catalog/presentation/bloc/catalog_bloc.dart';
import 'features/settings/data/datasources/settings_local_data_source.dart';
import 'features/settings/data/repositories/settings_repository_impl.dart';
import 'features/settings/domain/repositories/settings_repository.dart';
import 'features/settings/domain/usecases/get_settings_usecase.dart';
import 'features/settings/domain/usecases/update_locale_usecase.dart';
import 'features/settings/domain/usecases/update_theme_mode_usecase.dart';
import 'features/settings/presentation/bloc/settings_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // 1. Initialize Hive Community Edition
  await Hive.initFlutter();

  // 2. Open Persistent Boxes
  final gardenBox = await Hive.openBox<dynamic>(AppConstants.gardenBoxName);
  final settingsBox = await Hive.openBox<dynamic>(AppConstants.settingsBoxName);
  final customPlantsBox = await Hive.openBox<dynamic>(
    AppConstants.customPlantsBoxName,
  );

  sl.registerLazySingleton<Box<dynamic>>(
    () => gardenBox,
    instanceName: AppConstants.gardenBoxName,
  );
  sl.registerLazySingleton<Box<dynamic>>(
    () => settingsBox,
    instanceName: AppConstants.settingsBoxName,
  );
  sl.registerLazySingleton<Box<dynamic>>(
    () => customPlantsBox,
    instanceName: AppConstants.customPlantsBoxName,
  );

  // ------------------------- Plant Catalog -------------------------
  // Data Sources
  sl.registerLazySingleton<PlantLocalDataSource>(
    () => PlantLocalDataSourceImpl(
      customPlantsBox: sl<Box<dynamic>>(
        instanceName: AppConstants.customPlantsBoxName,
      ),
    ),
  );

  // Repositories
  sl.registerLazySingleton<PlantRepository>(
    () => PlantRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetPlantsUseCase(sl()));
  sl.registerLazySingleton(() => GetPlantByIdUseCase(sl()));
  sl.registerLazySingleton(() => SaveCustomPlantUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => CatalogBloc(getPlantsUseCase: sl(), saveCustomPlantUseCase: sl()),
  );

  // ------------------------- My Garden (Hive CE) -------------------------
  // Data Sources
  sl.registerLazySingleton<GardenLocalDataSource>(
    () => GardenLocalDataSourceImpl(
      gardenBox: sl<Box<dynamic>>(instanceName: AppConstants.gardenBoxName),
    ),
  );

  // Repositories
  sl.registerLazySingleton<GardenRepository>(
    () => GardenRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetGardenPlantsUseCase(sl()));
  sl.registerLazySingleton(() => AddToGardenUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromGardenUseCase(sl()));
  sl.registerLazySingleton(() => WaterPlantUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => GardenBloc(
      getGardenPlantsUseCase: sl(),
      addToGardenUseCase: sl(),
      removeFromGardenUseCase: sl(),
      waterPlantUseCase: sl(),
    ),
  );

  // ------------------------- Settings (Hive CE) -------------------------
  // Data Sources
  sl.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(
      settingsBox: sl<Box<dynamic>>(instanceName: AppConstants.settingsBoxName),
    ),
  );

  // Repositories
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetSettingsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateLocaleUseCase(sl()));
  sl.registerLazySingleton(() => UpdateThemeModeUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => SettingsBloc(
      getSettingsUseCase: sl(),
      updateLocaleUseCase: sl(),
      updateThemeModeUseCase: sl(),
    ),
  );
}
