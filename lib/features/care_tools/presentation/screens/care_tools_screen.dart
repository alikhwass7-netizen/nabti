import 'package:flutter/material.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import 'care_calendar_screen.dart';
import 'light_guide_screen.dart';
import 'plant_comparison_screen.dart';
import 'plant_doctor_screen.dart';
import 'plant_quiz_screen.dart';
import 'soil_mix_screen.dart';
import 'water_calculator_screen.dart';

class CareToolsScreen extends StatelessWidget {
  const CareToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            // Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF1B3D2B), const Color(0xFF10271B)]
                      : [const Color(0xFF2D6A4F), const Color(0xFF1B4332)],
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.careTools,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.plantDoctorDesc,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 1. Plant Doctor Card
            _buildToolCard(
              context: context,
              title: l10n.plantDoctor,
              description: l10n.plantDoctorDesc,
              icon: Icons.healing_rounded,
              iconColor: const Color(0xFF2A9D8F),
              backgroundColor: isDark
                  ? const Color(0xFF173027)
                  : const Color(0xFFE8F5EE),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const PlantDoctorScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 2. Plant Finder Quiz Card
            _buildToolCard(
              context: context,
              title: l10n.plantQuiz,
              description: l10n.plantQuizDesc,
              icon: Icons.quiz_rounded,
              iconColor: const Color(0xFFE76F51),
              backgroundColor: isDark
                  ? const Color(0xFF33231B)
                  : const Color(0xFFFDF0ED),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const PlantQuizScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 3. Seasonal Water Calculator Card
            _buildToolCard(
              context: context,
              title: l10n.waterCalculator,
              description: l10n.waterCalculatorDesc,
              icon: Icons.water_drop_rounded,
              iconColor: const Color(0xFF0077B6),
              backgroundColor: isDark
                  ? const Color(0xFF132838)
                  : const Color(0xFFEBF5FA),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const WaterCalculatorScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 4. Plant Comparison Card
            _buildToolCard(
              context: context,
              title: l10n.plantComparison,
              description: l10n.plantComparisonDesc,
              icon: Icons.compare_arrows_rounded,
              iconColor: const Color(0xFF9D4EDD),
              backgroundColor: isDark
                  ? const Color(0xFF281E33)
                  : const Color(0xFFF6F0FA),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const PlantComparisonScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 5. Soil Mix Calculator Card
            _buildToolCard(
              context: context,
              title: l10n.soilMix,
              description: l10n.soilMixDesc,
              icon: Icons.layers_rounded,
              iconColor: const Color(0xFF8B5E3C),
              backgroundColor: isDark
                  ? const Color(0xFF2B221B)
                  : const Color(0xFFF9F3EE),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const SoilMixScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 6. Light & Lux Estimator Card
            _buildToolCard(
              context: context,
              title: l10n.lightGuide,
              description: l10n.lightGuideDesc,
              icon: Icons.wb_sunny_rounded,
              iconColor: const Color(0xFFF4A261),
              backgroundColor: isDark
                  ? const Color(0xFF2D2316)
                  : const Color(0xFFFFF7ED),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const LightGuideScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // 7. Seasonal Care Calendar Card
            _buildToolCard(
              context: context,
              title: l10n.careCalendar,
              description: l10n.careCalendarDesc,
              icon: Icons.calendar_month_rounded,
              iconColor: const Color(0xFF38B000),
              backgroundColor: isDark
                  ? const Color(0xFF1B2D1B)
                  : const Color(0xFFEEF9EE),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const CareCalendarScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return AppCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                    height: 1.35,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
