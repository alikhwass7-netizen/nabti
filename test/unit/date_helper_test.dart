import 'package:flutter_test/flutter_test.dart';
import 'package:nabti/core/utils/date_helper.dart';

void main() {
  group('DateHelper Tests', () {
    test('should return needsWaterToday when remaining days is 0', () {
      final now = DateTime.now();
      final lastWatered = now.subtract(const Duration(days: 7));

      final status = DateHelper.getWateringStatus(
        lastWateredDate: lastWatered,
        intervalDays: 7,
      );

      expect(status, WateringStatus.needsWaterToday);
    });

    test('should return overdue when remaining days is negative', () {
      final now = DateTime.now();
      final lastWatered = now.subtract(const Duration(days: 10));

      final status = DateHelper.getWateringStatus(
        lastWateredDate: lastWatered,
        intervalDays: 7,
      );

      expect(status, WateringStatus.overdue);
    });

    test('should return wateredRecently when remaining days is positive', () {
      final now = DateTime.now();
      final lastWatered = now.subtract(const Duration(days: 2));

      final status = DateHelper.getWateringStatus(
        lastWateredDate: lastWatered,
        intervalDays: 7,
      );

      expect(status, WateringStatus.wateredRecently);
    });

    test('should clamp calculateWateringProgress between 0.0 and 1.0', () {
      final now = DateTime.now();
      final lastWatered = now.subtract(const Duration(days: 14));

      final progress = DateHelper.calculateWateringProgress(
        lastWateredDate: lastWatered,
        intervalDays: 7,
      );

      expect(progress, 1.0);
    });
  });
}
