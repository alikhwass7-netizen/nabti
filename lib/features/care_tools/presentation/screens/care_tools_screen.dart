import 'package:flutter/material.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import 'plant_doctor_screen.dart';
import 'plant_quiz_screen.dart';
import 'water_calculator_screen.dart';

class CareToolsScreen extends StatelessWidget {
  const CareToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.careTools,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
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
        ],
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
    final isDark = theme.brightness == Brightness.dark;

    return AppCard(
      padding: const EdgeInsets.all(18),
      borderRadius: 18,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: isDark ? Colors.white60 : const Color(0xFF5B6E64),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
