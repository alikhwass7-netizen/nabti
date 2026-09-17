import '../../domain/entities/plant_symptom_entity.dart';
import '../../domain/entities/quiz_question_entity.dart';

class CareToolsData {
  CareToolsData._();

  static const List<PlantSymptomEntity> symptoms = [
    PlantSymptomEntity(
      id: 'yellow_leaves',
      titleAr: 'اصفرار الأوراق وتساقطها',
      titleEn: 'Yellowing & Dropping Leaves',
      part: PlantPart.leaves,
      descriptionAr:
          'تحول لون الأوراق تدريجياً من الأخضر النضر إلى الأصفر، وغالباً ما تبدأ من الأوراق السفلية القديمة.',
      descriptionEn:
          'Leaves gradually turning pale yellow, frequently beginning with older lower foliage.',
      causesAr: [
        'الإفراط في الري وعدم جفاف سطح التربة بين كل رية.',
        'ضعف تصريف مياه الري في قاع الأصيص.',
        'نقص عنصر النيتروجين في التربة أو قلة الإضاءة الطبيعية.',
      ],
      causesEn: [
        'Overwatering without allowing the topsoil to dry.',
        'Poor drainage causing waterlogged roots.',
        'Nitrogen deficiency or insufficient light exposure.',
      ],
      treatmentsAr: [
        'توقف فوراً عن الري حتى يجف أعلى 3-4 سم من التربة تماماً.',
        'تأكد من وجود فتحات تصريف كافية في قاع الوعاء وتخلص من الماء المتجمع في الصحن.',
        'قص الأوراق الصفراء الذابلة بمقص معقم لتوجيه طاقة النبات للأوراق السليمة.',
      ],
      treatmentsEn: [
        'Stop watering immediately until the top 3-4 cm of soil dries completely.',
        'Verify drainage holes are unclogged and empty standing water in the saucer.',
        'Prune dead yellow leaves with sterilized scissors to conserve plant energy.',
      ],
      preventionAr:
          'افحص رطوبة التربة بإصبعك قبل الري دائماً، وضع النبات في مكان جيد الإضاءة غير المباشرة.',
      preventionEn:
          'Always check soil moisture with your finger before watering, and place in bright indirect light.',
      severity: 'moderate',
    ),
    PlantSymptomEntity(
      id: 'brown_tips',
      titleAr: 'جفاف واحتراق حواف الأوراق',
      titleEn: 'Brown Crispy Leaf Tips',
      part: PlantPart.leaves,
      descriptionAr:
          'تحول أطراف وحواف الأوراق إلى اللون البني الجاف المقرمش مع بقاء وسط الورقة خضراء.',
      descriptionEn:
          'Edges and tips of leaves turning dry, brown and crispy while the center remains green.',
      causesAr: [
        'انخفاض رطوبة الهواء المحيط (خاصة مع تشغيل التكييف أو التدفئة).',
        'تراكم الأملاح والمعادن الناتجة عن ماء الصنبور غير المفلتر أو الإفراط في التسميد.',
        'فترات عطش متباعدة جداً أدت لجفاف الجذور.',
      ],
      causesEn: [
        'Low ambient humidity, especially from indoor air conditioning or heating.',
        'Salt and chlorine buildup from unfiltered tap water or over-fertilization.',
        'Prolonged drought periods between irregular watering.',
      ],
      treatmentsAr: [
        'رش أوراق النبات برذاذ ماء خفيف بانتظام لرفع نسبة الرطوبة.',
        'استخدم ماء مفلتراً أو اترك ماء الصنبور 24 ساعة في وعاء مفتوح قبل الري.',
        'اغسل التربة بصب ماء وفير لمرة واحدة لطرد الأملاح المتراكمة من قاع الوعاء.',
      ],
      treatmentsEn: [
        'Mist the foliage with water regularly or use a room humidifier.',
        'Use filtered water or let tap water sit uncovered for 24 hours before use.',
        'Flush the soil thoroughly with water once to wash out accumulated mineral salts.',
      ],
      preventionAr:
          'احرص على إبعاد النبات عن مجرى هواء المكيفات المباشر واستخدم صينية حصى مبللة.',
      preventionEn:
          'Keep the plant away from direct air conditioning vents and place on a pebble humidity tray.',
      severity: 'mild',
    ),
    PlantSymptomEntity(
      id: 'wilting_drooping',
      titleAr: 'ذبول وارتخاء الساق والأوراق',
      titleEn: 'Drooping & Limp Stems',
      part: PlantPart.stems,
      descriptionAr:
          'فقدان النبتة لصلابتها وانحناء السيقان والأوراق للأسفل مع مظهر عام فاقد للحيوية.',
      descriptionEn:
          'Stems and leaves losing turgidity, bending downwards with a dull and lifeless appearance.',
      causesAr: [
        'عطش شديد وجفاف كامل لكتلة الجذور.',
        'أو العكس تماماً: تعفن الجذور الناتج عن غمرها بالماء المستمر مما منعها من امتصاص الماء.',
      ],
      causesEn: [
        'Extreme dehydration and dry rootball.',
        'Or root rot caused by stagnant water preventing roots from taking up moisture.',
      ],
      treatmentsAr: [
        'المس التربة: إذا كانت جافة كالحجر، قم بسقاية النبتة من الأسفل بوضع الأصيص في وعاء ماء لـ 30 دقيقة.',
        'إذا كانت التربة مشبعة بالماء ورطبة جداً، انزع النبتة برفق وافحص الجذور واقطع الجذور السوداء المتعفنة.',
      ],
      treatmentsEn: [
        'Check soil: if bone-dry, bottom-water the plant by soaking the pot base in water for 30 minutes.',
        'If the soil is soggy, gently unpot the plant, inspect roots, and trim away blackened, mushy roots.',
      ],
      preventionAr:
          'الالتزام بجدول ري منتظم وعدم ترك النبتة تجف لدرجة الانكماش الشديد.',
      preventionEn:
          'Maintain a consistent watering cadence and do not allow the rootball to completely desiccate.',
      severity: 'severe',
    ),
    PlantSymptomEntity(
      id: 'spider_mites',
      titleAr: 'خيوط عنكبوتية دقيقة وحشرات',
      titleEn: 'Webbing & Spider Mites',
      part: PlantPart.leaves,
      descriptionAr:
          'ظهور خيوط دقيقة تشبه نسيج العنكبوت تحت الأوراق مع نقاط صفراء مجهرية وتغير في لون الورقة.',
      descriptionEn:
          'Fine silk webbing underneath leaves accompanied by tiny yellow stippling dots.',
      causesAr: [
        'إصابة بحشرة العناكب الحمراء (Spider Mites) التي تنتشر في البيئات الجافة والدافئة.',
      ],
      causesEn: [
        'Spider mite infestation thriving in warm, dry indoor environments.',
      ],
      treatmentsAr: [
        'اعزل النبتة المصابة فوراً عن باقي النباتات منعاً لانتقال العدوى.',
        'امسح جانبي الأوراق بقطعة قماش مبللة بمحلول ماء وصابون خفيف أو زيت النيم (Neem Oil).',
        'اغسل أوراق النبتة بتيار ماء دافئ في حوض الاستحمام لإسقاط الحشرات.',
      ],
      treatmentsEn: [
        'Isolate the infested plant immediately from your other houseplants.',
        'Wipe top and underside of leaves with mild soapy water or organic neem oil spray.',
        'Shower the foliage with a lukewarm gentle spray to physically dislodge pests.',
      ],
      preventionAr:
          'تنظيف الأوراق ومسح الغبار بانتظام لأن العناكب تفضل الأوراق المتربة والجافة.',
      preventionEn:
          'Wipe leaf surfaces clean regularly, as mites thrive on dusty and dry foliage.',
      severity: 'severe',
    ),
    PlantSymptomEntity(
      id: 'powdery_mildew',
      titleAr: 'مسحوق أبيض وبقع فطرية',
      titleEn: 'White Powdery Mildew',
      part: PlantPart.leaves,
      descriptionAr:
          'طبقة تشبه الدقيق أو البودرة البيضاء تغطي سطح الأوراق والسيقان العلوية.',
      descriptionEn:
          'A talcum-powder-like white fungal coating spreading over leaf surfaces and stems.',
      causesAr: [
        'عدوى فطرية تنشأ بسبب ركود الهواء وضعف التهوية مع رطوبة عالية على الأوراق.',
      ],
      causesEn: [
        'Fungal spore infection caused by poor air circulation combined with wet foliage.',
      ],
      treatmentsAr: [
        'قص الأوراق الأكثر تضرراً وتخلص منها بعيداً عن النبات.',
        'رش الأوراق بمحلول مخفف من بيكربونات الصوديوم (ملعقة صغيرة في لتر ماء) أو مبيد فطري نباتي.',
        'انقل النبتة لمكان متجدد الهواء وتجنب سكب الماء فوق الأوراق أثناء الري.',
      ],
      treatmentsEn: [
        'Prune heavily infected leaves and safely discard them.',
        'Spray with a gentle baking soda solution (1 tsp per liter of water) or horticultural fungicide.',
        'Move to an area with improved air circulation and water the soil directly, not the foliage.',
      ],
      preventionAr:
          'الري دائماً عند قاعدة التربة وليس على الأوراق، وتوفير تيار هواء طبيعي متجدد.',
      preventionEn:
          'Always water at the base of the plant, avoiding leaf splash, and ensure good airflow.',
      severity: 'moderate',
    ),
    PlantSymptomEntity(
      id: 'root_rot',
      titleAr: 'رائحة كريهة وتعفن الجذور',
      titleEn: 'Foul Odor & Root Rot',
      part: PlantPart.rootsSoil,
      descriptionAr:
          'انبعاث رائحة رطوبة عفنة من التربة، مع تلون الجذور بالبني الداكن وسهولة تفتتها.',
      descriptionEn:
          'Foul sour smell from the soil; roots turn dark brown, mushy, and fall apart easily.',
      causesAr: [
        'بقاء التربة مشبعة بالمياه فترات طويلة مما خنق الجذور وحرمها من الأكسجين.',
        'استخدام أصيص بدون فتحات تصريف بالأسفل.',
      ],
      causesEn: [
        'Anaerobic conditions caused by prolonged waterlogging suffocating the root system.',
        'Container lacking drainage holes.',
      ],
      treatmentsAr: [
        'أخرج النبتة من الأصيص واغسل الجذور بلطف بالماء لإزالة التربة القديمة.',
        'قص جميع الجذور المتعفنة والسوداء بمقص معقم واحتفظ بالجذور البيضاء الصلبة فقط.',
        'أعد غرس النبتة في تربة جديدة تماماً خفيفة وجيدة التصريف في أصيص به فتحات تصريف.',
      ],
      treatmentsEn: [
        'Unpot the plant and gently wash away old waterlogged soil from the roots.',
        'Prune all black, mushy roots using sterilized shears, keeping only firm pale roots.',
        'Repot into fresh, well-draining potting mix in a pot with drainage holes.',
      ],
      preventionAr:
          'استخدم دائماً تربة مخلوطة بالبيرلايت لتوفير مسامات هوائية ولا تدع الماء يركد.',
      preventionEn:
          'Always blend perlite into potting soil for aeration and never let pots sit in pooled water.',
      severity: 'severe',
    ),
  ];

  static const List<QuizQuestionEntity> quizQuestions = [
    QuizQuestionEntity(
      id: 1,
      questionAr: 'ما هي طبيعة الإضاءة المتوفرة في غرفتك؟',
      questionEn: 'What is the lighting condition in your room?',
      subtitleAr: 'اختر المصدر الرئيسي للضوء في المكان الذي ستوضع فيه النبتة',
      subtitleEn:
          'Select the primary light exposure where your plant will reside',
      options: [
        QuizOption(
          labelAr: 'إضاءة منخفضة / بعيدة عن النوافذ',
          labelEn: 'Low light / Away from windows',
          value: 'low_light',
          iconName: 'light_low',
        ),
        QuizOption(
          labelAr: 'ضوء ساطع غير مباشر (قرب نافذة)',
          labelEn: 'Bright indirect light (Near window)',
          value: 'bright_indirect',
          iconName: 'light_medium',
        ),
        QuizOption(
          labelAr: 'شمس مباشرة قوية',
          labelEn: 'Direct sunny exposure',
          value: 'direct_sun',
          iconName: 'light_high',
        ),
      ],
    ),
    QuizQuestionEntity(
      id: 2,
      questionAr: 'هل يوجد في منزلك حيوانات أليفة (قطط أو كلاب)؟',
      questionEn: 'Do you have pets at home (cats or dogs)?',
      subtitleAr:
          'بعض النباتات المنزلية قد تكون سامة إذا قامت الحيوانات بمضغ أوراقها',
      subtitleEn: 'Certain indoor plants can be harmful if chewed by pets',
      options: [
        QuizOption(
          labelAr: 'نعم، أحتاج نباتات آمنة 100% للحيوانات',
          labelEn: 'Yes, I require 100% pet-friendly plants',
          value: 'pets_yes',
          iconName: 'pets',
        ),
        QuizOption(
          labelAr: 'لا، ليس لدي حيوانات أليفة',
          labelEn: 'No, I have no pets at home',
          value: 'pets_no',
          iconName: 'no_pets',
        ),
      ],
    ),
    QuizQuestionEntity(
      id: 3,
      questionAr: 'كم مرة تتذكر ري النباتات عادةً؟',
      questionEn: 'How often do you plan to water your plants?',
      subtitleAr: 'اختر ما يناسب جدولك وأسلوب حياتك اليومي',
      subtitleEn: 'Choose what matches your lifestyle and routine',
      options: [
        QuizOption(
          labelAr: 'أنسى كثيراً / مشغول وأفضل نباتات صبورة',
          labelEn: 'I forget often / Prefer drought-tolerant plants',
          value: 'forgetful',
          iconName: 'drought',
        ),
        QuizOption(
          labelAr: 'أحب العناية الأسبوعية المنتظمة',
          labelEn: 'I enjoy consistent weekly care',
          value: 'regular',
          iconName: 'weekly',
        ),
      ],
    ),
  ];

  /// Calculates seasonal watering adjustments based on baseline interval
  static int calculateSeasonalWatering({
    required int baseIntervalDays,
    required String season,
    required String potSize,
  }) {
    double factor = 1.0;

    // Season factor
    switch (season) {
      case 'summer':
        factor *= 0.7; // Dries faster
        break;
      case 'winter':
        factor *= 1.4; // Dormant & cooler
        break;
      case 'spring':
        factor *= 0.9; // Active growth
        break;
      case 'autumn':
        factor *= 1.1; // Moderate
        break;
    }

    // Pot size factor
    switch (potSize) {
      case 'small':
        factor *= 0.85; // Small soil volume dries faster
        break;
      case 'medium':
        factor *= 1.0;
        break;
      case 'large':
        factor *= 1.25; // Large soil volume retains water longer
        break;
    }

    final calculated = (baseIntervalDays * factor).round();
    return calculated < 2 ? 2 : calculated;
  }
}
