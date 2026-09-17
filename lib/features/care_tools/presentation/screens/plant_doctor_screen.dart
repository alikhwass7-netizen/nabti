import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/datasources/care_tools_data.dart';
import '../../domain/entities/plant_symptom_entity.dart';

class PlantDoctorScreen extends StatefulWidget {
  const PlantDoctorScreen({super.key});

  @override
  State<PlantDoctorScreen> createState() => _PlantDoctorScreenState();
}

class _PlantDoctorScreenState extends State<PlantDoctorScreen> {
  String _searchQuery = '';
  PlantPart? _selectedPart;
  final Set<String> _expandedSymptomIds = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final filteredSymptoms = CareToolsData.symptoms.where((s) {
      if (_selectedPart != null && s.part != _selectedPart) {
        return false;
      }
      if (_searchQuery.isNotEmpty) {
        final title = isArabic ? s.titleAr : s.titleEn;
        final desc = isArabic ? s.descriptionAr : s.descriptionEn;
        final q = _searchQuery.toLowerCase();
        return title.toLowerCase().contains(q) ||
            desc.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.plantDoctor,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Header introduction
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFF1E3A2B), const Color(0xFF14291E)]
                        : [const Color(0xFFE8F5EE), const Color(0xFFD8EFE3)],
                    begin: AlignmentDirectional.topStart,
                    end: AlignmentDirectional.bottomEnd,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.15,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.healing_rounded,
                        color: theme.colorScheme.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.symptomsTitle,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.plantDoctorDesc,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? Colors.white70
                                  : const Color(0xFF4A6357),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: AppSearchBar(
                hintText: l10n.searchSymptoms,
                onChanged: (q) {
                  setState(() {
                    _searchQuery = q.trim();
                  });
                },
              ),
            ),
          ),

          // Part Filter Chips
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  _buildFilterChip(
                    label: l10n.allParts,
                    isSelected: _selectedPart == null,
                    onTap: () => setState(() => _selectedPart = null),
                    theme: theme,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: l10n.leavesPart,
                    isSelected: _selectedPart == PlantPart.leaves,
                    onTap: () =>
                        setState(() => _selectedPart = PlantPart.leaves),
                    theme: theme,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: l10n.stemsPart,
                    isSelected: _selectedPart == PlantPart.stems,
                    onTap: () =>
                        setState(() => _selectedPart = PlantPart.stems),
                    theme: theme,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: l10n.rootsSoilPart,
                    isSelected: _selectedPart == PlantPart.rootsSoil,
                    onTap: () =>
                        setState(() => _selectedPart = PlantPart.rootsSoil),
                    theme: theme,
                  ),
                ],
              ),
            ),
          ),

          // Symptom Cards List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final symptom = filteredSymptoms[index];
                final isExpanded = _expandedSymptomIds.contains(symptom.id);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildSymptomCard(
                    symptom: symptom,
                    isExpanded: isExpanded,
                    isArabic: isArabic,
                    isDark: isDark,
                    theme: theme,
                    l10n: l10n,
                  ),
                );
              }, childCount: filteredSymptoms.length),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required ThemeData theme,
  }) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      labelStyle: TextStyle(
        fontSize: 13,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        color: isSelected
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.onSurface,
      ),
      selectedColor: theme.colorScheme.primary,
      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  Widget _buildSymptomCard({
    required PlantSymptomEntity symptom,
    required bool isExpanded,
    required bool isArabic,
    required bool isDark,
    required ThemeData theme,
    required AppLocalizations l10n,
  }) {
    final title = isArabic ? symptom.titleAr : symptom.titleEn;
    final desc = isArabic ? symptom.descriptionAr : symptom.descriptionEn;
    final causes = isArabic ? symptom.causesAr : symptom.causesEn;
    final treatments = isArabic ? symptom.treatmentsAr : symptom.treatmentsEn;
    final prevention = isArabic ? symptom.preventionAr : symptom.preventionEn;

    final severityColor = switch (symptom.severity) {
      'severe' => const Color(0xFFE63946),
      'moderate' => const Color(0xFFF4A261),
      _ => const Color(0xFF2A9D8F),
    };

    return AppCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      onTap: () {
        setState(() {
          if (isExpanded) {
            _expandedSymptomIds.remove(symptom.id);
          } else {
            _expandedSymptomIds.add(symptom.id);
          }
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  color: severityColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      desc,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? const Color(0xFF9EABA4)
                            : const Color(0xFF5C6F65),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: theme.colorScheme.primary,
              ),
            ],
          ),

          if (isExpanded) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1),
            ),

            // Possible Causes
            Row(
              children: [
                Icon(Icons.search_rounded, size: 16, color: severityColor),
                const SizedBox(width: 6),
                Text(
                  l10n.possibleCauses,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: severityColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...causes.map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 4, right: 6, left: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '• ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Text(
                        c,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // How to Treat
            Row(
              children: [
                const Icon(
                  Icons.medical_services_outlined,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.howToTreat,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...treatments.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: 4, right: 6, left: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '✓ ',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        t,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Prevention box
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF17291F)
                    : const Color(0xFFE8F5ED),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.tips_and_updates_outlined,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${l10n.prevention}: $prevention',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: isDark
                            ? const Color(0xFFB4C8BD)
                            : const Color(0xFF2A503C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
