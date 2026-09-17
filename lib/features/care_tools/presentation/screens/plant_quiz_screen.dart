import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/botanical_illustration.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../plant_catalog/domain/entities/plant_entity.dart';
import '../../../plant_catalog/presentation/bloc/catalog_bloc.dart';
import '../../../plant_catalog/presentation/bloc/catalog_state.dart';
import '../../../plant_catalog/presentation/screens/plant_detail_screen.dart';
import '../../data/datasources/care_tools_data.dart';

class PlantQuizScreen extends StatefulWidget {
  const PlantQuizScreen({super.key});

  @override
  State<PlantQuizScreen> createState() => _PlantQuizScreenState();
}

class _PlantQuizScreenState extends State<PlantQuizScreen> {
  int _currentStep = 0;
  final Map<int, String> _selectedAnswers = {};
  bool _quizFinished = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.plantQuiz,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: _quizFinished
            ? _buildResultsView(context, isArabic, theme, l10n)
            : _buildQuestionsView(context, isArabic, theme, l10n),
      ),
    );
  }

  Widget _buildQuestionsView(
    BuildContext context,
    bool isArabic,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    const questions = CareToolsData.quizQuestions;
    final question = questions[_currentStep];
    final selectedValue = _selectedAnswers[question.id];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step indicator
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (_currentStep + 1) / questions.length,
                    minHeight: 8,
                    backgroundColor: theme.colorScheme.primary.withValues(
                      alpha: 0.15,
                    ),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${_currentStep + 1} / ${questions.length}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Question Title
          Text(
            isArabic ? question.questionAr : question.questionEn,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isArabic ? question.subtitleAr : question.subtitleEn,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Options List
          Expanded(
            child: ListView.separated(
              itemCount: question.options.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final option = question.options[index];
                final isSelected = selectedValue == option.value;

                return AppCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: 16,
                  borderColor: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline.withValues(alpha: 0.15),
                  onTap: () {
                    setState(() {
                      _selectedAnswers[question.id] = option.value;
                    });
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.colorScheme.primary.withValues(
                                  alpha: 0.15,
                                )
                              : Colors.grey.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _getOptionIcon(option.iconName),
                          color: isSelected
                              ? theme.colorScheme.primary
                              : Colors.grey,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          isArabic ? option.labelAr : option.labelEn,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? theme.colorScheme.primary
                                : null,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.check_circle_rounded,
                          color: theme.colorScheme.primary,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Next / Submit Button
          AppButton(
            label: _currentStep < questions.length - 1
                ? l10n.nextQuestion
                : l10n.viewResults,
            icon: Icon(
              _currentStep < questions.length - 1
                  ? Icons.arrow_forward_rounded
                  : Icons.auto_awesome_rounded,
              size: 18,
            ),
            onPressed: selectedValue != null
                ? () {
                    if (_currentStep < questions.length - 1) {
                      setState(() {
                        _currentStep++;
                      });
                    } else {
                      setState(() {
                        _quizFinished = true;
                      });
                    }
                  }
                : null,
            width: double.infinity,
            height: 52,
          ),
        ],
      ),
    );
  }

  Widget _buildResultsView(
    BuildContext context,
    bool isArabic,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        List<PlantEntity> allPlants = [];
        if (state is CatalogLoadedState) {
          allPlants = state.allPlants;
        }

        final matchedPlants = _calculateMatches(allPlants);

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.stars_rounded,
                      color: theme.colorScheme.primary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.matchedPlants,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          isArabic
                              ? 'وجدنا ${matchedPlants.length} نباتات تناسب بيئة منزلك تماماً'
                              : 'Found ${matchedPlants.length} plants matching your home environment',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Expanded(
                child: ListView.separated(
                  itemCount: matchedPlants.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final plant = matchedPlants[index];
                    final plantName = isArabic ? plant.nameAr : plant.nameEn;

                    return AppCard(
                      borderRadius: 16,
                      padding: const EdgeInsets.all(14),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => PlantDetailScreen(plant: plant),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          BotanicalIllustration(
                            iconType: plant.iconType,
                            size: 56,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  plantName,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  plant.scientificName,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary
                                            .withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        l10n.everyNDays(
                                          plant.wateringIntervalDays,
                                        ),
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                    if (plant.petFriendly) ...[
                                      const SizedBox(width: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFF2A9D8F,
                                          ).withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Text(
                                          isArabic
                                              ? 'آمن للحيوانات'
                                              : 'Pet-Safe',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF2A9D8F),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),
              AppButton(
                label: l10n.retakeQuiz,
                variant: AppButtonVariant.outlined,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                onPressed: () {
                  setState(() {
                    _currentStep = 0;
                    _selectedAnswers.clear();
                    _quizFinished = false;
                  });
                },
                width: double.infinity,
                height: 48,
              ),
            ],
          ),
        );
      },
    );
  }

  List<PlantEntity> _calculateMatches(List<PlantEntity> plants) {
    if (plants.isEmpty) return [];

    final light = _selectedAnswers[1];
    final pets = _selectedAnswers[2];
    final watering = _selectedAnswers[3];

    return plants.where((p) {
      // 1. Pet safety check
      if (pets == 'pets_yes' && !p.petFriendly) {
        return false;
      }

      // 2. Light condition check
      if (light == 'low_light') {
        if (p.category != 'low_light' &&
            !p.lightRequirementEn.toLowerCase().contains('low')) {
          return false;
        }
      } else if (light == 'direct_sun') {
        if (p.category != 'succulents') {
          return false;
        }
      }

      // 3. Watering habit check
      if (watering == 'forgetful' && p.wateringIntervalDays < 7) {
        return false;
      }

      return true;
    }).toList();
  }

  IconData _getOptionIcon(String iconName) {
    return switch (iconName) {
      'light_low' => Icons.nights_stay_outlined,
      'light_medium' => Icons.wb_twilight_rounded,
      'light_high' => Icons.wb_sunny_rounded,
      'pets' => Icons.pets_rounded,
      'no_pets' => Icons.home_outlined,
      'drought' => Icons.hourglass_bottom_rounded,
      'weekly' => Icons.calendar_today_rounded,
      _ => Icons.check_circle_outline_rounded,
    };
  }
}
