import 'package:flutter_test/flutter_test.dart';
import 'package:nabti/features/care_tools/data/datasources/care_tools_data.dart';
import 'package:nabti/features/care_tools/domain/entities/plant_symptom_entity.dart';

void main() {
  group('CareToolsData - Seasonal Water Calculator Tests', () {
    test('summer should reduce watering interval (dries faster)', () {
      const baseDays = 10;
      final summerDays = CareToolsData.calculateSeasonalWatering(
        baseIntervalDays: baseDays,
        season: 'summer',
        potSize: 'medium',
      );
      expect(summerDays, lessThan(baseDays));
      expect(summerDays, equals(7));
    });

    test('winter should increase watering interval (cooler / dormant)', () {
      const baseDays = 10;
      final winterDays = CareToolsData.calculateSeasonalWatering(
        baseIntervalDays: baseDays,
        season: 'winter',
        potSize: 'medium',
      );
      expect(winterDays, greaterThan(baseDays));
      expect(winterDays, equals(14));
    });

    test('large pot should retain water longer than small pot', () {
      final smallPot = CareToolsData.calculateSeasonalWatering(
        baseIntervalDays: 10,
        season: 'spring',
        potSize: 'small',
      );
      final largePot = CareToolsData.calculateSeasonalWatering(
        baseIntervalDays: 10,
        season: 'spring',
        potSize: 'large',
      );
      expect(largePot, greaterThan(smallPot));
    });

    test('should never return an interval less than 2 days', () {
      final clamped = CareToolsData.calculateSeasonalWatering(
        baseIntervalDays: 1,
        season: 'summer',
        potSize: 'small',
      );
      expect(clamped, greaterThanOrEqualTo(2));
    });
  });

  group('CareToolsData - Symptoms and Diagnosis Integrity', () {
    test('symptoms list should contain comprehensive diagnosis items', () {
      const symptoms = CareToolsData.symptoms;
      expect(symptoms.length, greaterThanOrEqualTo(6));

      for (final s in symptoms) {
        expect(s.id.isNotEmpty, isTrue);
        expect(s.titleAr.isNotEmpty, isTrue);
        expect(s.titleEn.isNotEmpty, isTrue);
        expect(s.causesAr.isNotEmpty, isTrue);
        expect(s.treatmentsAr.isNotEmpty, isTrue);
        expect(s.preventionAr.isNotEmpty, isTrue);
      }
    });

    test('symptoms should cover all plant parts', () {
      final parts = CareToolsData.symptoms.map((s) => s.part).toSet();
      expect(parts.contains(PlantPart.leaves), isTrue);
      expect(parts.contains(PlantPart.stems), isTrue);
      expect(parts.contains(PlantPart.rootsSoil), isTrue);
    });
  });

  group('CareToolsData - Quiz Questions Integrity', () {
    test('should contain exactly 3 step quiz questions with options', () {
      const questions = CareToolsData.quizQuestions;
      expect(questions.length, equals(3));

      for (final q in questions) {
        expect(q.options.length, greaterThanOrEqualTo(2));
        for (final opt in q.options) {
          expect(opt.value.isNotEmpty, isTrue);
          expect(opt.labelAr.isNotEmpty, isTrue);
        }
      }
    });
  });
}
