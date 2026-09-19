import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../care_tools/presentation/screens/care_tools_screen.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../../my_garden/presentation/bloc/garden_bloc.dart';
import '../../../my_garden/presentation/bloc/garden_state.dart';
import '../../../my_garden/presentation/screens/my_garden_screen.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../../plant_catalog/presentation/screens/catalog_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            onNavigateToTab: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          const CatalogScreen(),
          MyGardenScreen(
            onExploreCatalog: () {
              setState(() {
                _currentIndex = 1;
              });
            },
          ),
          const CareToolsScreen(),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, catalogState) {
          final Map<String, PlantEntity> plantLookup = {};
          if (catalogState is CatalogLoadedState) {
            for (final p in catalogState.allPlants) {
              plantLookup[p.id] = p;
            }
          }

          return BlocBuilder<GardenBloc, GardenState>(
            builder: (context, gardenState) {
              int plantsNeedingWaterCount = 0;
              if (gardenState is GardenLoadedState) {
                for (final g in gardenState.gardenPlants) {
                  final plant = plantLookup[g.plantId];
                  if (plant != null) {
                    final status = DateHelper.getWateringStatus(
                      lastWateredDate: g.lastWateredDate,
                      intervalDays: plant.wateringIntervalDays,
                    );
                    if (status == WateringStatus.needsWaterToday ||
                        status == WateringStatus.overdue) {
                      plantsNeedingWaterCount++;
                    }
                  }
                }
              }

              return Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  currentIndex: _currentIndex,
                  onTap: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  items: [
                    BottomNavigationBarItem(
                      icon: const Icon(Icons.home_outlined),
                      activeIcon: const Icon(Icons.home_rounded),
                      label: l10n.home,
                    ),
                    BottomNavigationBarItem(
                      icon: const Icon(Icons.spa_outlined),
                      activeIcon: const Icon(Icons.spa_rounded),
                      label: l10n.catalog,
                    ),
                    BottomNavigationBarItem(
                      icon: Badge(
                        isLabelVisible: plantsNeedingWaterCount > 0,
                        label: Text('$plantsNeedingWaterCount'),
                        backgroundColor: theme.colorScheme.error,
                        child: const Icon(Icons.yard_outlined),
                      ),
                      activeIcon: Badge(
                        isLabelVisible: plantsNeedingWaterCount > 0,
                        label: Text('$plantsNeedingWaterCount'),
                        backgroundColor: theme.colorScheme.error,
                        child: const Icon(Icons.yard_rounded),
                      ),
                      label: l10n.myGarden,
                    ),
                    BottomNavigationBarItem(
                      icon: const Icon(Icons.auto_awesome_outlined),
                      activeIcon: const Icon(Icons.auto_awesome_rounded),
                      label: l10n.careTools,
                    ),
                    BottomNavigationBarItem(
                      icon: const Icon(Icons.settings_outlined),
                      activeIcon: const Icon(Icons.settings_rounded),
                      label: l10n.settings,
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
