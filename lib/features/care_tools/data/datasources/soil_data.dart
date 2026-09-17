class SoilIngredient {
  final String nameKey;
  final int percentage;
  final double volumeLiters;

  const SoilIngredient({
    required this.nameKey,
    required this.percentage,
    required this.volumeLiters,
  });
}

class SoilRecipe {
  final String plantCategoryKey;
  final double totalVolumeLiters;
  final List<SoilIngredient> ingredients;
  final List<String> tipsAr;
  final List<String> tipsEn;

  const SoilRecipe({
    required this.plantCategoryKey,
    required this.totalVolumeLiters,
    required this.ingredients,
    required this.tipsAr,
    required this.tipsEn,
  });
}

class SoilData {
  /// Estimated soil volume in Liters based on pot diameter in cm
  static double estimatePotVolume(int diameterCm) {
    switch (diameterCm) {
      case 10:
        return 0.6;
      case 15:
        return 1.8;
      case 20:
        return 4.2;
      case 25:
        return 8.0;
      case 30:
        return 14.0;
      default:
        return 2.5;
    }
  }

  static SoilRecipe getRecipe({
    required String category, // 'aroids', 'succulents', 'ferns', 'standard'
    required int diameterCm,
  }) {
    final totalVolume = estimatePotVolume(diameterCm);

    switch (category) {
      case 'aroids':
        // Aroids love chunky, aerated soil (Monstera, Philodendron, Anthurium)
        return SoilRecipe(
          plantCategoryKey: 'typeAroids',
          totalVolumeLiters: totalVolume,
          ingredients: [
            SoilIngredient(
              nameKey: 'peatRatio',
              percentage: 30,
              volumeLiters: totalVolume * 0.30,
            ),
            SoilIngredient(
              nameKey: 'barkRatio',
              percentage: 35,
              volumeLiters: totalVolume * 0.35,
            ),
            SoilIngredient(
              nameKey: 'perliteRatio',
              percentage: 25,
              volumeLiters: totalVolume * 0.25,
            ),
            SoilIngredient(
              nameKey: 'compostRatio',
              percentage: 10,
              volumeLiters: totalVolume * 0.10,
            ),
          ],
          tipsAr: [
            'جذور نباتات الأرويد هوائية بطبيعتها وتحتاج فجوات أكسجين كبيرة لتفادي التعفن.',
            'لحاء الخشب (Orchid Bark) هو سر نجاح المونستيرا والفيلوديندرون.',
            'احرص دائماً على وجود ثقوب تصريف واسعة أسفل الأصيص.',
          ],
          tipsEn: [
            'Aroid roots are epiphytic and require airy oxygen pockets to prevent rot.',
            'Coarse orchid bark is the secret to thriving Monstera and Philodendron roots.',
            'Always ensure multiple large drainage holes at the bottom of the pot.',
          ],
        );

      case 'succulents':
        // Cacti & Succulents need ultra-fast draining mineral soil
        return SoilRecipe(
          plantCategoryKey: 'typeSucculents',
          totalVolumeLiters: totalVolume,
          ingredients: [
            SoilIngredient(
              nameKey: 'perliteRatio',
              percentage: 50,
              volumeLiters: totalVolume * 0.50,
            ),
            SoilIngredient(
              nameKey: 'peatRatio',
              percentage: 30,
              volumeLiters: totalVolume * 0.30,
            ),
            SoilIngredient(
              nameKey: 'barkRatio',
              percentage: 15,
              volumeLiters: totalVolume * 0.15,
            ),
            SoilIngredient(
              nameKey: 'compostRatio',
              percentage: 5,
              volumeLiters: totalVolume * 0.05,
            ),
          ],
          tipsAr: [
            'الصباريات تكره بقاء الماء حول الجذور لأكثر من 24-48 ساعة.',
            'استخدم أحواض الفخار غير المصقول (Terracotta) لأنها تمتص الرطوبة الزائدة.',
            'لا تسقِ النبتة مباشرة بعد نقل الأصيص؛ انتظر 3-5 أيام لتلتئم الجذور.',
          ],
          tipsEn: [
            'Succulents cannot tolerate water sitting around roots for more than 24-48 hours.',
            'Unsealed terracotta pots are ideal as they allow moisture to evaporate through pot walls.',
            'Wait 3-5 days before watering newly repotted succulents to let minor root tears heal.',
          ],
        );

      case 'ferns':
        // Ferns need moisture-retentive, rich, fine soil
        return SoilRecipe(
          plantCategoryKey: 'typeFerns',
          totalVolumeLiters: totalVolume,
          ingredients: [
            SoilIngredient(
              nameKey: 'peatRatio',
              percentage: 50,
              volumeLiters: totalVolume * 0.50,
            ),
            SoilIngredient(
              nameKey: 'perliteRatio',
              percentage: 25,
              volumeLiters: totalVolume * 0.25,
            ),
            SoilIngredient(
              nameKey: 'compostRatio',
              percentage: 15,
              volumeLiters: totalVolume * 0.15,
            ),
            SoilIngredient(
              nameKey: 'barkRatio',
              percentage: 10,
              volumeLiters: totalVolume * 0.10,
            ),
          ],
          tipsAr: [
            'السرخسيات تتطلب بيتموس يحتفظ بالرطوبة بالتساوي دون إغراق.',
            'أضف طبقة خفيفة من لحاء الخشب فوق سطح التربة لحبس الرطوبة الجوية.',
            'تجنب ترك التربة تجف تماماً بين الريات.',
          ],
          tipsEn: [
            'Ferns thrive in fine peat moss that retains even moisture without becoming soggy.',
            'Add a light mulch layer on top of the soil to lock in ambient humidity.',
            'Never allow fern soil to dry out completely between waterings.',
          ],
        );

      case 'standard':
      default:
        // Standard Houseplants (Pothos, Snake Plant, ZZ)
        return SoilRecipe(
          plantCategoryKey: 'typeStandard',
          totalVolumeLiters: totalVolume,
          ingredients: [
            SoilIngredient(
              nameKey: 'peatRatio',
              percentage: 50,
              volumeLiters: totalVolume * 0.50,
            ),
            SoilIngredient(
              nameKey: 'perliteRatio',
              percentage: 30,
              volumeLiters: totalVolume * 0.30,
            ),
            SoilIngredient(
              nameKey: 'compostRatio',
              percentage: 10,
              volumeLiters: totalVolume * 0.10,
            ),
            SoilIngredient(
              nameKey: 'barkRatio',
              percentage: 10,
              volumeLiters: totalVolume * 0.10,
            ),
          ],
          tipsAr: [
            'خلطة كلاسيكية ممتازة لنباتات البوتس، الزاميا، وجلد النمر.',
            'توفر توازناً مثالياً بين الاحتفاظ المعتدل بالماء والتهوية.',
            'انقل لنبتة حوضاً أكبر بمقدار 2-3 سم فقط عند امتلاء الحوض بالجذور.',
          ],
          tipsEn: [
            'A versatile all-purpose blend ideal for Pothos, ZZ plants, and Snake plants.',
            'Offers an optimal balance of moderate water retention and healthy root aeration.',
            'Only size up your pot by 2-3 cm larger than the current root ball.',
          ],
        );
    }
  }
}
