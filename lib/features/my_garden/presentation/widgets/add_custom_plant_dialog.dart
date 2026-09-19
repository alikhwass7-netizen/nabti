import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_event.dart';
import '../../domain/entities/garden_plant_entity.dart';
import '../bloc/garden_bloc.dart';
import '../bloc/garden_event.dart';

class AddCustomPlantDialog extends StatefulWidget {
  const AddCustomPlantDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddCustomPlantDialog(),
    );
  }

  @override
  State<AddCustomPlantDialog> createState() => _AddCustomPlantDialogState();
}

class _AddCustomPlantDialogState extends State<AddCustomPlantDialog> {
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  int _wateringDays = 7;
  String _selectedLight = 'medium';
  String _selectedIcon = 'monstera';

  final List<String> _availableIcons = [
    'monstera',
    'snake',
    'pothos',
    'zz',
    'cactus',
    'peace_lily',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save(BuildContext context, AppLocalizations l10n, bool isArabic) {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final id = 'custom_${DateTime.now().millisecondsSinceEpoch}';
    final note = _noteController.text.trim();

    final lightLabelAr = switch (_selectedLight) {
      'low' => 'إضاءة منخفضة',
      'bright' => 'إضاءة ساطعة',
      _ => 'إضاءة متوسطة غير مباشرة',
    };
    final lightLabelEn = switch (_selectedLight) {
      'low' => 'Low Light',
      'bright' => 'Bright Light',
      _ => 'Medium Indirect Light',
    };

    final customPlant = PlantEntity(
      id: id,
      nameAr: name,
      nameEn: name,
      scientificName: isArabic ? 'نبات منزلي مخصص' : 'Custom Houseplant',
      category: 'custom',
      wateringIntervalDays: _wateringDays,
      wateringGuideAr: 'قم بالري كل $_wateringDays أيام بعد جفاف سطح التربة.',
      wateringGuideEn:
          'Water every $_wateringDays days once the topsoil feels dry.',
      lightRequirementAr: lightLabelAr,
      lightRequirementEn: lightLabelEn,
      soilAndHumidityAr: 'تربة جيدة التصريف مع رطوبة منزلية معتدلة.',
      soilAndHumidityEn:
          'Well-draining potting mix with standard indoor humidity.',
      petFriendly: true,
      proTipAr: 'افحص رطوبة التربة بإصبعك دائماً قبل الري.',
      proTipEn: 'Always test soil moisture with your finger before watering.',
      difficulty: isArabic ? 'سهل' : 'Easy',
      iconType: _selectedIcon,
    );

    // 1. Add to Catalog
    context.read<CatalogBloc>().add(AddCustomPlantEvent(customPlant));

    // 2. Add to Garden
    context.read<GardenBloc>().add(
      AddToGardenEvent(
        GardenPlantEntity(
          plantId: id,
          addedDate: DateTime.now(),
          lastWateredDate: DateTime.now(),
          customNote: note.isNotEmpty ? note : null,
        ),
      ),
    );

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.customPlantAddedSuccess),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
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
              l10n.addCustomPlant,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),

            // Plant Name Input
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.customPlantName,
                hintText: l10n.customPlantNameHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                prefixIcon: const Icon(Icons.drive_file_rename_outline_rounded),
              ),
            ),
            const SizedBox(height: 18),

            // Icon Selector
            Text(
              l10n.selectPlantIcon,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _availableIcons.map((iconKey) {
                final isSelected = _selectedIcon == iconKey;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = iconKey),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.15)
                          : (isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.grey.withValues(alpha: 0.08)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: BotanicalIllustration(iconType: iconKey, size: 36),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Watering Days Slider
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.wateringDaysLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.everyDays(_wateringDays),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Slider(
              value: _wateringDays.toDouble(),
              min: 2,
              max: 28,
              divisions: 26,
              activeColor: AppColors.primary,
              label: '$_wateringDays',
              onChanged: (val) => setState(() => _wateringDays = val.round()),
            ),
            const SizedBox(height: 12),

            // Light Requirement ChoiceChips
            Text(
              l10n.selectLightRequirement,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.lightLow),
                    selected: _selectedLight == 'low',
                    onSelected: (_) => setState(() => _selectedLight = 'low'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.lightMedium),
                    selected: _selectedLight == 'medium',
                    onSelected: (_) =>
                        setState(() => _selectedLight = 'medium'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.lightBright),
                    selected: _selectedLight == 'bright',
                    onSelected: (_) =>
                        setState(() => _selectedLight = 'bright'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Notes input
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.plantNotes,
                hintText: l10n.addNotePlaceholder,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Submit Button
            AppButton(
              label: l10n.saveCustomPlant,
              icon: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 20,
              ),
              onPressed: () => _save(context, l10n, isArabic),
            ),
          ],
        ),
      ),
    );
  }
}
