import 'package:flutter/material.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import 'camera_light_meter_screen.dart';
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
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final tools = [
      // 0. Live Camera Light Meter (Featured Hardware Tool)
      _ToolItem(
        title: isArabic
            ? 'مقياس الإضاءة الحي بالكاميرا'
            : 'Live Camera Light Meter',
        description: isArabic
            ? 'قس شدة الإضاءة المحيطة في غرفتك في الزمن الفعلي لاختيار المكان المثالي لنبتتك.'
            : 'Measure real-time ambient Lux using your device camera to find the perfect spot.',
        icon: Icons.camera_enhance_rounded,
        iconColor: const Color(0xFFF4A261),
        backgroundColor: isDark
            ? const Color(0xFF332617)
            : const Color(0xFFFEF5EC),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const CameraLightMeterScreen(),
            ),
          );
        },
      ),

      // 1. Plant Doctor
      _ToolItem(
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
            MaterialPageRoute<void>(builder: (_) => const PlantDoctorScreen()),
          );
        },
      ),

      // 2. Plant Finder Quiz
      _ToolItem(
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
            MaterialPageRoute<void>(builder: (_) => const PlantQuizScreen()),
          );
        },
      ),

      // 3. Seasonal Water Calculator
      _ToolItem(
        title: l10n.waterCalculator,
        description: l10n.waterCalculatorDesc,
        icon: Icons.water_drop_rounded,
        iconColor: const Color(0xFF3A86FF),
        backgroundColor: isDark
            ? const Color(0xFF16253B)
            : const Color(0xFFEDF4FF),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const WaterCalculatorScreen(),
            ),
          );
        },
      ),

      // 4. Soil Mix Calculator
      _ToolItem(
        title: l10n.soilMix,
        description: l10n.soilMixDesc,
        icon: Icons.layers_rounded,
        iconColor: const Color(0xFF8338EC),
        backgroundColor: isDark
            ? const Color(0xFF251A36)
            : const Color(0xFFF4EDFC),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const SoilMixScreen()),
          );
        },
      ),

      // 5. Plant Comparison
      _ToolItem(
        title: l10n.plantComparison,
        description: l10n.plantComparisonDesc,
        icon: Icons.compare_arrows_rounded,
        iconColor: const Color(0xFF2EC4B6),
        backgroundColor: isDark
            ? const Color(0xFF152E2B)
            : const Color(0xFFE8FAF8),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const PlantComparisonScreen(),
            ),
          );
        },
      ),

      // 6. Light Guide
      _ToolItem(
        title: l10n.lightGuide,
        description: l10n.lightGuideDesc,
        icon: Icons.wb_sunny_rounded,
        iconColor: const Color(0xFFFFB703),
        backgroundColor: isDark
            ? const Color(0xFF362B12)
            : const Color(0xFFFFFBE8),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const LightGuideScreen()),
          );
        },
      ),

      // 7. Care Calendar
      _ToolItem(
        title: l10n.careCalendar,
        description: l10n.careCalendarDesc,
        icon: Icons.calendar_month_rounded,
        iconColor: const Color(0xFF06D6A0),
        backgroundColor: isDark
            ? const Color(0xFF112E26)
            : const Color(0xFFE8FAF5),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const CareCalendarScreen()),
          );
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth > 600;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [
                                  const Color(0xFF1B3D2B),
                                  const Color(0xFF10271B),
                                ]
                              : [
                                  const Color(0xFF2D6A4F),
                                  const Color(0xFF1B4332),
                                ],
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
                                  isArabic
                                      ? 'مجموعة أدوات ذكية ومستشعرات لمساعدتك في العناية بنباتاتك باحترافية ودقة.'
                                      : 'Smart botanical utilities & sensors to care for your plants with confidence and precision.',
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
                  ),
                ),

                if (isTablet)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 2.7,
                          ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) =>
                            _buildToolCard(context, tools[index]),
                        childCount: tools.length,
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildToolCard(context, tools[index]),
                        ),
                        childCount: tools.length,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, _ToolItem tool) {
    final theme = Theme.of(context);

    return AppCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      onTap: tool.onTap,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: tool.backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(tool.icon, color: tool.iconColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  tool.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tool.description,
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

class _ToolItem {
  final String title;
  final String description;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ToolItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.onTap,
  });
}
