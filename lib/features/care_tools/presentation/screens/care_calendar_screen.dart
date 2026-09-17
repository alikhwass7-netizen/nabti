import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/datasources/calendar_data.dart';

class CareCalendarScreen extends StatefulWidget {
  const CareCalendarScreen({super.key});

  @override
  State<CareCalendarScreen> createState() => _CareCalendarScreenState();
}

class _CareCalendarScreenState extends State<CareCalendarScreen> {
  int _selectedSeasonIndex = 0;
  final Set<String> _completedTasks = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final currentSeason = CalendarData.seasons[_selectedSeasonIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.careCalendar,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Season Selector Bar
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(CalendarData.seasons.length, (index) {
                  final s = CalendarData.seasons[index];
                  final isSelected = _selectedSeasonIndex == index;
                  final title = _getSeasonTitle(s.titleKey, l10n);

                  return Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      avatar: Icon(
                        _getSeasonIcon(s.seasonKey),
                        size: 16,
                        color: isSelected ? Colors.white : AppColors.primary,
                      ),
                      label: Text(title),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedSeasonIndex = index),
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : null,
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),

            // Season Header Overview Card
            AppCard(
              padding: const EdgeInsets.all(18),
              borderRadius: 20,
              color: isDark ? const Color(0xFF1E2E25) : const Color(0xFFF1F8F4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _getSeasonIcon(currentSeason.seasonKey),
                          color: AppColors.primary,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getSeasonTitle(currentSeason.titleKey, l10n),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isArabic
                                  ? currentSeason.monthsAr
                                  : currentSeason.monthsEn,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    isArabic
                        ? currentSeason.overviewAr
                        : currentSeason.overviewEn,
                    style: const TextStyle(fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Checklist Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isArabic
                      ? 'قائمة مهام العناية بالموسم'
                      : 'Seasonal Action Checklist',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${_completedTasks.length}/${(isArabic ? currentSeason.tasksAr : currentSeason.tasksEn).length}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Tasks List
            ...List.generate(
              (isArabic ? currentSeason.tasksAr : currentSeason.tasksEn).length,
              (i) {
                final task = isArabic
                    ? currentSeason.tasksAr[i]
                    : currentSeason.tasksEn[i];
                final taskId = '${currentSeason.seasonKey}_$i';
                final isChecked = _completedTasks.contains(taskId);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    borderRadius: 14,
                    onTap: () {
                      setState(() {
                        if (isChecked) {
                          _completedTasks.remove(taskId);
                        } else {
                          _completedTasks.add(taskId);
                        }
                      });
                    },
                    child: Row(
                      children: [
                        Checkbox(
                          value: isChecked,
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                _completedTasks.add(taskId);
                              } else {
                                _completedTasks.remove(taskId);
                              }
                            });
                          },
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            task,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.3,
                              decoration: isChecked
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: isChecked ? Colors.grey : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _getSeasonTitle(String key, AppLocalizations l10n) {
    switch (key) {
      case 'springSeasonTitle':
        return l10n.springSeasonTitle;
      case 'summerSeasonTitle':
        return l10n.summerSeasonTitle;
      case 'autumnSeasonTitle':
        return l10n.autumnSeasonTitle;
      case 'winterSeasonTitle':
        return l10n.winterSeasonTitle;
      default:
        return key;
    }
  }

  IconData _getSeasonIcon(String seasonKey) {
    switch (seasonKey) {
      case 'spring':
        return Icons.local_florist_rounded;
      case 'summer':
        return Icons.wb_sunny_rounded;
      case 'autumn':
        return Icons.park_rounded;
      case 'winter':
      default:
        return Icons.ac_unit_rounded;
    }
  }
}
