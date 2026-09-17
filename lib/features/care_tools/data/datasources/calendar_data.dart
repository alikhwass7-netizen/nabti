class SeasonCareInfo {
  final String seasonKey;
  final String titleKey;
  final String monthsAr;
  final String monthsEn;
  final String overviewAr;
  final String overviewEn;
  final List<String> tasksAr;
  final List<String> tasksEn;

  const SeasonCareInfo({
    required this.seasonKey,
    required this.titleKey,
    required this.monthsAr,
    required this.monthsEn,
    required this.overviewAr,
    required this.overviewEn,
    required this.tasksAr,
    required this.tasksEn,
  });
}

class CalendarData {
  static const List<SeasonCareInfo> seasons = [
    SeasonCareInfo(
      seasonKey: 'spring',
      titleKey: 'springSeasonTitle',
      monthsAr: 'مارس - أبريل - مايو',
      monthsEn: 'March - April - May',
      overviewAr:
          'موسم الصحوة والانطلاق؛ تبدأ النباتات في إخراج نموات جديدة وتفتح براعمها.',
      overviewEn:
          'The awakening season; plants exit dormancy and begin vigorous new foliage growth.',
      tasksAr: [
        'البدء في التسميد المخفف شهرياً بنصف التركيز الموصى به.',
        'نقل النباتات المكتظة إلى أصص أكبر (أفضل وقت للتدوير وإعادة الغرس).',
        'قص الأوراق الجافة والصفراء القديمة لتحفيز النموات الحديثة.',
        'زيادة معدل الري تدريجياً مع ارتفاع درجات الحرارة.',
      ],
      tasksEn: [
        'Resume fertilizing at half strength once a month.',
        'Repot rootbound plants into slightly larger containers.',
        'Prune dead or yellowed leaves to channel energy into fresh shoots.',
        'Gradually increase watering intervals as daylight hours lengthen.',
      ],
    ),
    SeasonCareInfo(
      seasonKey: 'summer',
      titleKey: 'summerSeasonTitle',
      monthsAr: 'يونيو - يوليو - أغسطس',
      monthsEn: 'June - July - August',
      overviewAr:
          'ذروة النمو والحاجة للماء، مع ضرورة الحماية من أشعة الشمس الحارقة ومكيفات الهواء.',
      overviewEn:
          'Peak active growth accompanied by high water demands and heat stress.',
      tasksAr: [
        'فحص رطوبة التربة بانتظام؛ قد تحتاج بعض النباتات للري مرتين أسبوعياً.',
        'إبعاد النباتات عن تيار هواء المكيف البارد المباشر.',
        'حماية الأوراق من حرارة الشمس الحارقة خلف النوافذ الزجاجية بستائر شفافة.',
        'رش أوراق النباتات المحبة للرطوبة أو استخدام صينية رطوبة.',
      ],
      tasksEn: [
        'Check soil moisture frequently; high evaporation may require twice-weekly watering.',
        'Keep plants away from direct icy drafts of air conditioning units.',
        'Filter scorching sun rays using sheer curtains to prevent leaf sunburn.',
        'Mist high-humidity tropical foliage or use pebble moisture trays.',
      ],
    ),
    SeasonCareInfo(
      seasonKey: 'autumn',
      titleKey: 'autumnSeasonTitle',
      monthsAr: 'سبتمبر - أكتوبر - نوفمبر',
      monthsEn: 'September - October - November',
      overviewAr:
          'موسم الانتقال؛ يتباطأ معدل النمو تدريجياً وتبدأ النباتات بالاستعداد لمرحلة السكون.',
      overviewEn:
          'Transition period; growth slows down as daylight hours decline.',
      tasksAr: [
        'تقليل كميات ومعدلات التسميد والتوقف عنه تماماً بحلول نهاية نوفمبر.',
        'تقليل وتيرة الري تماشياً مع برودة الجو وانخفاض سرعة التبخر.',
        'تنظيف ومسح الأوراق من الغبار لمساعدة النبات على امتصاص الضوء المحدود.',
        'إعادة النباتات التي كانت بالخارج إلى الداخل قبل هبوط درجات الحرارة ليلاً.',
      ],
      tasksEn: [
        'Taper off fertilizing and halt it completely by late November.',
        'Reduce watering frequency as cooler temperatures slow soil drying.',
        'Wipe dust off foliage to maximize sunlight absorption.',
        'Bring outdoor balcony plants inside before chilly night drops.',
      ],
    ),
    SeasonCareInfo(
      seasonKey: 'winter',
      titleKey: 'winterSeasonTitle',
      monthsAr: 'ديسمبر - يناير - فبراير',
      monthsEn: 'December - January - February',
      overviewAr:
          'مرحلة السكون والراحة الشتوية؛ يقل استهلاك الماء إلى أدنى حد.',
      overviewEn:
          'Winter dormancy; plants rest and metabolism drops to minimum levels.',
      tasksAr: [
        'الري بحذر شديد وفقط بعد جفاف التربة بنسبة 70% إلى 100% لتجنب تعفن الجذور.',
        'التوقف التام عن استخدام السماد الكيميائي.',
        'تقريب النباتات من النوافذ الساطعة لتعويض قصر ساعات النهار.',
        'تجنب نقل الأصص أو إكثار النباتات بالعُقل في هذا الوقت.',
      ],
      tasksEn: [
        'Water sparingly; allow 70-100% of soil to dry out to prevent root rot.',
        'Completely suspend all chemical fertilization.',
        'Move plants closer to bright windows to compensate for shorter winter days.',
        'Avoid repotting or root disturbance during cold dormancy.',
      ],
    ),
  ];
}
