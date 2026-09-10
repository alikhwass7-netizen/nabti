import 'package:intl/intl.dart';

enum WateringStatus { needsWaterToday, wateredRecently, overdue }

abstract class DateHelper {
  /// Calculates the number of days passed since [date]
  static int daysSince(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final pastDate = DateTime(date.year, date.month, date.day);
    return today.difference(pastDate).inDays;
  }

  /// Calculates remaining days until next watering
  static int daysUntilNextWatering({
    required DateTime lastWateredDate,
    required int intervalDays,
  }) {
    final daysPassed = daysSince(lastWateredDate);
    final daysRemaining = intervalDays - daysPassed;
    return daysRemaining;
  }

  /// Evaluates watering status
  static WateringStatus getWateringStatus({
    required DateTime lastWateredDate,
    required int intervalDays,
  }) {
    final remaining = daysUntilNextWatering(
      lastWateredDate: lastWateredDate,
      intervalDays: intervalDays,
    );

    if (remaining < 0) {
      return WateringStatus.overdue;
    } else if (remaining == 0) {
      return WateringStatus.needsWaterToday;
    } else {
      return WateringStatus.wateredRecently;
    }
  }

  /// Calculates progress (0.0 to 1.0) towards next watering
  static double calculateWateringProgress({
    required DateTime lastWateredDate,
    required int intervalDays,
  }) {
    if (intervalDays <= 0) return 1.0;
    final daysPassed = daysSince(lastWateredDate);
    final progress = daysPassed / intervalDays;
    return progress.clamp(0.0, 1.0);
  }

  /// Formats date for display
  static String formatDisplayDate(DateTime date, String locale) {
    final formatter = DateFormat('d MMM yyyy', locale);
    return formatter.format(date);
  }
}
