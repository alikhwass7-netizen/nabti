import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../../plant_catalog/presentation/screens/plant_detail_screen.dart';
import '../bloc/garden_bloc.dart';
import '../bloc/garden_event.dart';
import '../bloc/garden_state.dart';
import '../../domain/entities/garden_plant_entity.dart';
import '../widgets/garden_plant_card.dart';
import '../widgets/add_custom_plant_dialog.dart';

class MyGardenScreen extends StatelessWidget {
  final VoidCallback? onExploreCatalog;

  const MyGardenScreen({super.key, this.onExploreCatalog});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'fab_add_custom_plant',
        onPressed: () => AddCustomPlantDialog.show(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addCustomPlant),
      ),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: l10n.addCustomPlant,
            onPressed: () => AddCustomPlantDialog.show(context),
          ),
          BlocBuilder<CatalogBloc, CatalogState>(
            builder: (context, catState) {
              final Map<String, PlantEntity> lookup = {};
              if (catState is CatalogLoadedState) {
                for (final p in catState.allPlants) {
                  lookup[p.id] = p;
                }
              }
              return BlocBuilder<GardenBloc, GardenState>(
                builder: (context, gState) {
                  if (gState is GardenLoadedState &&
                      gState.gardenPlants.isNotEmpty) {
                    return IconButton(
                      icon: const Icon(Icons.share_outlined),
                      tooltip: l10n.exportReport,
                      onPressed: () => _showExportSheet(
                        context,
                        gState.gardenPlants,
                        lookup,
                        l10n,
                        isArabic,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, catalogState) {
          final Map<String, PlantEntity> plantLookup = {};
          if (catalogState is CatalogLoadedState) {
            for (final p in catalogState.allPlants) {
              plantLookup[p.id] = p;
            }
          }

          return BlocBuilder<GardenBloc, GardenState>(
            builder: (context, gardenState) {
              if (gardenState is GardenLoadingState) {
                return const LoadingView();
              }

              if (gardenState is GardenErrorState) {
                return ErrorView(
                  title: l10n.generalError,
                  message: gardenState.message,
                  onRetry: () {
                    context.read<GardenBloc>().add(const LoadGardenEvent());
                  },
                );
              }

              if (gardenState is GardenLoadedState) {
                final gardenPlants = gardenState.gardenPlants;

                if (gardenPlants.isEmpty) {
                  return EmptyView(
                    title: l10n.emptyGardenTitle,
                    description: l10n.emptyGardenDesc,
                    icon: Icons.yard_outlined,
                    actionLabel: l10n.exploreCatalog,
                    onAction: onExploreCatalog,
                  );
                }

                final screenWidth = MediaQuery.sizeOf(context).width;
                final isTablet = screenWidth > 600;

                Widget buildCard(int index) {
                  final gardenPlant = gardenPlants[index];
                  final plant = plantLookup[gardenPlant.plantId];

                  if (plant == null) {
                    return const SizedBox.shrink();
                  }

                  return GardenPlantCard(
                    gardenPlant: gardenPlant,
                    plant: plant,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => PlantDetailScreen(plant: plant),
                        ),
                      );
                    },
                    onWaterNow: () {
                      context.read<GardenBloc>().add(
                        WaterGardenPlantEvent(plant.id),
                      );
                      final plantName = isArabic ? plant.nameAr : plant.nameEn;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.wateringRecorded(plantName)),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    onRemove: () {
                      context.read<GardenBloc>().add(
                        RemoveFromGardenEvent(plant.id),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.plantRemovedSuccess),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    onNoteChanged: (newNote) {
                      context.read<GardenBloc>().add(
                        AddToGardenEvent(
                          gardenPlant.copyWith(customNote: newNote),
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.noteSaved),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  );
                }

                if (isTablet) {
                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: screenWidth > 950 ? 3 : 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      mainAxisExtent: 310,
                    ),
                    itemCount: gardenPlants.length,
                    itemBuilder: (context, index) => buildCard(index),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                  physics: const BouncingScrollPhysics(),
                  itemCount: gardenPlants.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => buildCard(index),
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }

  void _showExportSheet(
    BuildContext context,
    List<GardenPlantEntity> gardenPlants,
    Map<String, PlantEntity> lookup,
    AppLocalizations l10n,
    bool isArabic,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('🌿 ${l10n.reportTitle}');
    buffer.writeln(
      '${isArabic ? "تاريخ التقرير:" : "Report Date:"} ${DateTime.now().toString().split(" ").first}',
    );
    buffer.writeln(
      '${isArabic ? "إجمالي النباتات:" : "Total Plants:"} ${gardenPlants.length}',
    );
    buffer.writeln('----------------------------------------');

    for (int i = 0; i < gardenPlants.length; i++) {
      final gp = gardenPlants[i];
      final plant = lookup[gp.plantId];
      final name = plant != null
          ? (isArabic ? plant.nameAr : plant.nameEn)
          : gp.plantId;
      buffer.writeln('${i + 1}. $name');
      if (plant != null) {
        buffer.writeln(
          '   • ${isArabic ? "دورة الري:" : "Watering Cycle:"} ${plant.wateringIntervalDays} ${l10n.daysUnit}',
        );
      }
      buffer.writeln(
        '   • ${isArabic ? "آخر ري:" : "Last Watered:"} ${gp.lastWateredDate.toString().split(" ").first}',
      );
      if (gp.customNote != null && gp.customNote!.trim().isNotEmpty) {
        buffer.writeln(
          '   • ${isArabic ? "الملاحظات:" : "Care Notes:"} ${gp.customNote!.trim()}',
        );
      }
      buffer.writeln('');
    }

    final reportText = buffer.toString();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(ctx);
        final isDark = theme.brightness == Brightness.dark;

        return Container(
          padding: const EdgeInsets.all(20),
          height: MediaQuery.of(ctx).size.height * 0.75,
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.exportReport,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.reportSummary,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  borderRadius: 14,
                  color: isDark
                      ? const Color(0xFF1B2620)
                      : const Color(0xFFF4F9F6),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      reportText,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: l10n.copyReport,
                icon: const Icon(Icons.copy_rounded, size: 20),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: reportText));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.reportCopied),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
