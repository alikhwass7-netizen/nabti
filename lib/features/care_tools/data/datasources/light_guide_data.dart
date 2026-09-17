class LightEstimationResult {
  final int estimatedLux;
  final String lightCategory; // 'low', 'medium', 'bright_indirect', 'direct'
  final String descriptionAr;
  final String descriptionEn;
  final List<String> recommendedPlantNamesAr;
  final List<String> recommendedPlantNamesEn;

  const LightEstimationResult({
    required this.estimatedLux,
    required this.lightCategory,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.recommendedPlantNamesAr,
    required this.recommendedPlantNamesEn,
  });
}

class LightGuideData {
  static LightEstimationResult estimateLight({
    required String direction, // 'north', 'south', 'east', 'west'
    required String distance, // 'sill', '1m', '2m', '3m'
    required bool hasCurtain,
  }) {
    // Baseline Lux at window sill
    int baseLux;
    switch (direction) {
      case 'south':
        baseLux = 6000;
        break;
      case 'west':
        baseLux = 4500;
        break;
      case 'east':
        baseLux = 3500;
        break;
      case 'north':
      default:
        baseLux = 1800;
        break;
    }

    // Distance decay factor (Inverse-square law approximation for room windows)
    double distanceMultiplier;
    switch (distance) {
      case 'sill':
        distanceMultiplier = 1.0;
        break;
      case '1m':
        distanceMultiplier = 0.50;
        break;
      case '2m':
        distanceMultiplier = 0.25;
        break;
      case '3m':
      default:
        distanceMultiplier = 0.12;
        break;
    }

    // Curtain filtration factor (sheer curtains diffuse and soften 40% of light)
    final curtainMultiplier = hasCurtain ? 0.60 : 1.0;

    final calculatedLux = (baseLux * distanceMultiplier * curtainMultiplier)
        .round()
        .clamp(150, 10000);

    if (calculatedLux >= 3000) {
      return LightEstimationResult(
        estimatedLux: calculatedLux,
        lightCategory: 'direct',
        descriptionAr:
            'إضاءة ساطعة قوية / شمس مباشرة مناسبة للنباتات المحبة لأشعة الشمس الطبيعية.',
        descriptionEn:
            'Bright direct light suitable for sun-loving indoor plants and succulents.',
        recommendedPlantNamesAr: [
          'نبات الصبار',
          'التين الورقي',
          'نبات اليوكا',
          'كراسولا اليشم',
          'الألوفيرا',
        ],
        recommendedPlantNamesEn: [
          'Cactus',
          'Fiddle Leaf Fig',
          'Yucca Palm',
          'Jade Plant',
          'Aloe Vera',
        ],
      );
    } else if (calculatedLux >= 1200) {
      return LightEstimationResult(
        estimatedLux: calculatedLux,
        lightCategory: 'bright_indirect',
        descriptionAr:
            'إضاءة ساطعة غير مباشرة، وهي البيئة الذهبية لأغلب النباتات الاستوائية المنزلية.',
        descriptionEn:
            'Bright indirect light, the gold standard for most tropical houseplants.',
        recommendedPlantNamesAr: [
          'مونستيرا ديليسيوسا',
          'فيلوديندرون بيركين',
          'نبات جلد النمر',
          'شفليرا',
          'دراسينا',
        ],
        recommendedPlantNamesEn: [
          'Monstera Deliciosa',
          'Philodendron Birkin',
          'Snake Plant',
          'Schefflera',
          'Dracaena',
        ],
      );
    } else if (calculatedLux >= 500) {
      return LightEstimationResult(
        estimatedLux: calculatedLux,
        lightCategory: 'medium',
        descriptionAr:
            'إضاءة متوسطة لطيفة، مثالية للنباتات المتسامحة والورقيات المظللة.',
        descriptionEn:
            'Medium ambient light, ideal for tolerant foliage plants.',
        recommendedPlantNamesAr: [
          'بوتس ذهبي',
          'زاميا (ZZ Plant)',
          'زنبق السلام',
          'نبات العنكبوت',
          'أجلونيما',
        ],
        recommendedPlantNamesEn: [
          'Golden Pothos',
          'ZZ Plant',
          'Peace Lily',
          'Spider Plant',
          'Aglaonema',
        ],
      );
    } else {
      return LightEstimationResult(
        estimatedLux: calculatedLux,
        lightCategory: 'low',
        descriptionAr:
            'إضاءة منخفضة في عمق الغرفة، لا تناسب إلا النباتات فائقة الصمود والمقاومة للعتمة.',
        descriptionEn:
            'Low light corner. Only the most durable shade-tolerant plants can thrive here.',
        recommendedPlantNamesAr: [
          'نبات الزاميا (ZZ)',
          'جلد النمر (سانسيفيريا)',
          'بوتس ماربل كوين',
          'كاست إيرون',
        ],
        recommendedPlantNamesEn: [
          'ZZ Plant',
          'Snake Plant',
          'Marble Queen Pothos',
          'Cast Iron Plant',
        ],
      );
    }
  }
}
