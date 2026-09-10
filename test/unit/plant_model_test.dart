import 'package:flutter_test/flutter_test.dart';
import 'package:nabti/features/plant_catalog/data/models/plant_model.dart';

void main() {
  group('PlantModel Tests', () {
    final tJson = {
      'id': 'monstera_deliciosa',
      'name_ar': 'المونستيرا',
      'name_en': 'Monstera Deliciosa',
      'scientific_name': 'Monstera deliciosa',
      'category': 'air_purifying',
      'watering_interval_days': 8,
      'watering_guide_ar': 'اسقِ كل 8 أيام',
      'watering_guide_en': 'Water every 8 days',
      'light_requirement_ar': 'ضوء ساطع مفلتر',
      'light_requirement_en': 'Bright indirect light',
      'soil_and_humidity_ar': 'تربة غنية',
      'soil_and_humidity_en': 'Rich soil',
      'pet_friendly': false,
      'pro_tip_ar': 'وفر لها دعامة',
      'pro_tip_en': 'Provide a support pole',
      'difficulty': 'medium',
      'icon_type': 'monstera',
    };

    test('should correctly parse PlantModel from JSON', () {
      final model = PlantModel.fromJson(tJson);

      expect(model.id, 'monstera_deliciosa');
      expect(model.nameAr, 'المونستيرا');
      expect(model.wateringIntervalDays, 8);
      expect(model.petFriendly, false);
      expect(model.iconType, 'monstera');
    });

    test('should correctly convert PlantModel to JSON', () {
      final model = PlantModel.fromJson(tJson);
      final json = model.toJson();

      expect(json['id'], 'monstera_deliciosa');
      expect(json['name_en'], 'Monstera Deliciosa');
      expect(json['watering_interval_days'], 8);
    });
  });
}
