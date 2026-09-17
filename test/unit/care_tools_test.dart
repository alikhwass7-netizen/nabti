import 'package:flutter_test/flutter_test.dart';
import 'package:nabti/features/care_tools/data/datasources/care_tools_data.dart';
import 'package:nabti/features/care_tools/data/datasources/calendar_data.dart';
import 'package:nabti/features/care_tools/data/datasources/light_guide_data.dart';
import 'package:nabti/features/care_tools/data/datasources/soil_data.dart';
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

  group('SoilData - Recipe Formulas and Volume Tests', () {
    test('all soil recipes should sum to exactly 100%', () {
      const categories = ['aroids', 'succulents', 'ferns', 'standard'];
      for (final cat in categories) {
        final recipe = SoilData.getRecipe(category: cat, diameterCm: 15);
        final totalPct = recipe.ingredients.fold<int>(
          0,
          (sum, item) => sum + item.percentage,
        );
        expect(totalPct, equals(100));
        expect(recipe.ingredients.length, equals(4));
        expect(recipe.totalVolumeLiters, greaterThan(0));
        expect(recipe.tipsAr.length, greaterThanOrEqualTo(3));
        expect(recipe.tipsEn.length, greaterThanOrEqualTo(3));
      }
    });

    test('larger pot diameters should yield larger soil volume', () {
      final vol10 = SoilData.estimatePotVolume(10);
      final vol20 = SoilData.estimatePotVolume(20);
      final vol30 = SoilData.estimatePotVolume(30);

      expect(vol20, greaterThan(vol10));
      expect(vol30, greaterThan(vol20));
    });
  });

  group('LightGuideData - Lux Calculations Tests', () {
    test('south window should have higher baseline lux than north window', () {
      final south = LightGuideData.estimateLight(
        direction: 'south',
        distance: 'sill',
        hasCurtain: false,
      );
      final north = LightGuideData.estimateLight(
        direction: 'north',
        distance: 'sill',
        hasCurtain: false,
      );

      expect(south.estimatedLux, greaterThan(north.estimatedLux));
      expect(south.lightCategory, equals('direct'));
    });

    test('increasing distance from window should reduce lux', () {
      final sill = LightGuideData.estimateLight(
        direction: 'south',
        distance: 'sill',
        hasCurtain: false,
      );
      final far = LightGuideData.estimateLight(
        direction: 'south',
        distance: '3m',
        hasCurtain: false,
      );

      expect(far.estimatedLux, lessThan(sill.estimatedLux));
    });

    test('curtain should soften and reduce lux', () {
      final withoutCurtain = LightGuideData.estimateLight(
        direction: 'east',
        distance: 'sill',
        hasCurtain: false,
      );
      final withCurtain = LightGuideData.estimateLight(
        direction: 'east',
        distance: 'sill',
        hasCurtain: true,
      );

      expect(withCurtain.estimatedLux, lessThan(withoutCurtain.estimatedLux));
    });
  });

  group('CalendarData - Seasons and Checklists Integrity', () {
    test('calendar should contain 4 complete seasons with tasks', () {
      expect(CalendarData.seasons.length, equals(4));
      for (final s in CalendarData.seasons) {
        expect(s.monthsAr.isNotEmpty, isTrue);
        expect(s.monthsEn.isNotEmpty, isTrue);
        expect(s.tasksAr.length, greaterThanOrEqualTo(3));
        expect(s.tasksEn.length, greaterThanOrEqualTo(3));
      }
    });
  });
}
