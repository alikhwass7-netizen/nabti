// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'نبتي | Nabti';

  @override
  String get catalog => 'دليل النباتات';

  @override
  String get myGarden => 'حديقتي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get searchPlaceholder => 'ابحث بالاسم العربي، الإنجليزي أو العلمي...';

  @override
  String get allCategories => 'الكل';

  @override
  String get catLowLight => 'قليل الإضاءة';

  @override
  String get catBeginners => 'سهل للمبتدئين';

  @override
  String get catPetFriendly => 'آمن للحيوانات';

  @override
  String get catSucculents => 'عصاريات وصبار';

  @override
  String get catAirPurifying => 'منقي للهواء';

  @override
  String get emptyCatalogTitle => 'لم نعثر على نتائج';

  @override
  String get emptyCatalogDesc =>
      'جرّب البحث بكلمات مختلفة أو تغيير تصنيف الفلتر';

  @override
  String get wateringSchedule => 'جدول الري';

  @override
  String everyNDays(int days) {
    return 'كل $days أيام';
  }

  @override
  String get lightRequirement => 'شدة الإضاءة';

  @override
  String get soilAndHumidity => 'التربة والرطوبة';

  @override
  String get proTip => 'نصيحة الخبير';

  @override
  String get petFriendly => 'آمن للحيوانات الأليفة';

  @override
  String get toxicToPets => 'سام للحيوانات الأليفة';

  @override
  String get addToGarden => 'أضف إلى نباتاتي';

  @override
  String get removeFromGarden => 'إزالة من نباتاتي';

  @override
  String get inYourGarden => 'في حديقتك';

  @override
  String get plantAddedSuccess => 'تمت إضافة النبتة إلى حديقتك بنجاح 🌱';

  @override
  String get plantRemovedSuccess => 'تمت إزالة النبتة من حديقتك';

  @override
  String get emptyGardenTitle => 'حديقتك فارغة حالياً';

  @override
  String get emptyGardenDesc =>
      'استكشف الدليل وأضف نباتات منزلك لمتابعة ريها والاعتناء بها باحترافية';

  @override
  String get exploreCatalog => 'استكشف دليل النباتات';

  @override
  String get needsWaterToday => 'تحتاج للري اليوم 💧';

  @override
  String get wateredRecently => 'رويت مؤخراً ✨';

  @override
  String get overdueWatering => 'متأخرة عن موعد الري! ⚠️';

  @override
  String get waterNow => 'تم الري الآن';

  @override
  String lastWatered(String date) {
    return 'آخر ري: $date';
  }

  @override
  String nextWatering(String date) {
    return 'الري القادم: $date';
  }

  @override
  String daysLeft(int days) {
    return 'متبقٍ $days أيام';
  }

  @override
  String get oneDayLeft => 'متبقٍ يوم واحد';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String daysAgo(int days) {
    return 'منذ $days أيام';
  }

  @override
  String wateringRecorded(String name) {
    return 'تم تسجيل ري $name بنجاح! 💧';
  }

  @override
  String get appearance => 'المظهر والسمة';

  @override
  String get themeSystem => 'حسب نظام الجهاز';

  @override
  String get themeLight => 'المظهر النهاري (فاتح)';

  @override
  String get themeDark => 'المظهر الليلي (داكن)';

  @override
  String get language => 'لغة التطبيق';

  @override
  String get arabic => 'العربية (Arabic)';

  @override
  String get english => 'الإنجليزية (English)';

  @override
  String get offlineStorage => 'التخزين الداخلي فائق السرعة';

  @override
  String get offlineStorageDesc =>
      'بياناتك ونباتاتك مخزنة محلياً بالكامل عبر Hive CE بدون اتصال بالإنترنت مع خصوصية تامة.';

  @override
  String get aboutApp => 'عن نبتي';

  @override
  String get appVersion => 'الإصدار 1.0.0 (إنتاجي جاهز للمتاجر)';

  @override
  String get privacyPolicy => 'سياسة الخصوصية والأمان';

  @override
  String get privacyDesc =>
      'نبتي يحترم خصوصيتك كلياً؛ التطبيق لا يطلب أي أذونات حساسة (Zero Sensitive Permissions) ويعمل أوفلاين 100%.';

  @override
  String get zeroPermissionsBadge => 'صفر أذونات حساسة (Zero Permissions)';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get generalError => 'حدث خطأ غير متوقع';

  @override
  String get scientificNameLabel => 'الاسم العلمي';

  @override
  String get careTools => 'الأدوات الذكية';

  @override
  String get plantDoctor => 'طبيب النباتات';

  @override
  String get plantDoctorDesc =>
      'تشخيص فوري للأعراض والأمراض مع خطة علاج خطوة بخطوة';

  @override
  String get plantQuiz => 'مُطابق النبات المثالي';

  @override
  String get plantQuizDesc =>
      'استبيان تفاعلي ذكي لاكتشاف أفضل النباتات لبيئة منزلك';

  @override
  String get waterCalculator => 'حاسبة ري الفصول';

  @override
  String get waterCalculatorDesc =>
      'حساب دقيق لجدول الري حسب فصول السنة وحجم الأصيص';

  @override
  String get symptomsTitle => 'الأعراض الشائعة';

  @override
  String get diagnosisResult => 'التشخيص والعلاج المقترح';

  @override
  String get possibleCauses => 'الأسباب المحتملة';

  @override
  String get howToTreat => 'خطوات العلاج السريع';

  @override
  String get prevention => 'نصائح الوقاية';

  @override
  String get searchSymptoms => 'ابحث عن أي عرض يظهر على نبتتك...';

  @override
  String get allParts => 'الكل';

  @override
  String get leavesPart => 'الأوراق';

  @override
  String get stemsPart => 'السيقان';

  @override
  String get rootsSoilPart => 'الجذور والتربة';

  @override
  String get quizTitle => 'اكتشف نبتتك المثالية';

  @override
  String get quizSubtitle =>
      'أجب عن 3 أسئلة سريعة لنرشح لك أنسب النباتات لمنزلك';

  @override
  String get nextQuestion => 'السؤال التالي';

  @override
  String get viewResults => 'عرض النتائج المتطابقة';

  @override
  String get matchedPlants => 'النباتات المتوافقة معك تماماً';

  @override
  String get retakeQuiz => 'إعادة الاختبار من جديد';

  @override
  String get calcPotSize => 'حجم الأصيص (الوعاء)';

  @override
  String get calcPotSmall => 'صغير (أقل من 15 سم)';

  @override
  String get calcPotMedium => 'متوسط (15-25 سم)';

  @override
  String get calcPotLarge => 'كبير (أكثر من 25 سم)';

  @override
  String get calcSeason => 'فصل السنة الحالي';

  @override
  String get calcSummer => 'الصيف (حرارة وجفاف)';

  @override
  String get calcWinter => 'الشتاء (برودة وسكون)';

  @override
  String get calcSpring => 'الربيع (نمو نشط)';

  @override
  String get calcAutumn => 'الخريف (اعتدال)';

  @override
  String get calcEstimatedInterval => 'الفاصل الزمني الموصى به للري:';

  @override
  String calcSummaryWater(int days) {
    return 'تحتاج النبتة للري كل $days أيام في هذه الظروف';
  }

  @override
  String get plantNotes => 'سجل الملاحظات والنمو';

  @override
  String get addNotePlaceholder =>
      'سجل ملاحظة جديدة (مثل: تسميد، ظهور ورقة جديدة، نقل أصيص)...';

  @override
  String get saveNote => 'حفظ الملاحظة';

  @override
  String get noteSaved => 'تم حفظ الملاحظة بنجاح';

  @override
  String get deleteNote => 'حذف';

  @override
  String get noNotesYet => 'لا توجد ملاحظات مسجلة لهذه النبتة بعد';

  @override
  String get plantComparison => 'مقارنة النباتات';

  @override
  String get plantComparisonDesc =>
      'قارن بين نبتتين جنباً إلى جنب في جدول مفصل';

  @override
  String get selectPlantA => 'النبتة الأولى';

  @override
  String get selectPlantB => 'النبتة الثانية';

  @override
  String get waterIntervalRow => 'دورة الري';

  @override
  String get lightLevelRow => 'مستوى الإضاءة';

  @override
  String get petSafeRow => 'أمان الحيوانات والأطفال';

  @override
  String get difficultyRow => 'سهولة العناية';

  @override
  String get humidityRow => 'الرطوبة المطلوبة';

  @override
  String get daysUnit => 'أيام';

  @override
  String get verdictTitle => 'خلاصة المقارنة الذكية';

  @override
  String get soilMix => 'حاسبة خلطات التربة';

  @override
  String get soilMixDesc =>
      'احسب النسب المثالية للبيتموس والبيرلايت واللحاء حسب نوع النبتة';

  @override
  String get plantTypeLabel => 'نوع النبتة';

  @override
  String get typeAroids => 'نباتات مدارية (مونستيرا / فيلوديندرون)';

  @override
  String get typeSucculents => 'صباريات وعُصاريات';

  @override
  String get typeFerns => 'سرخسيات ونباتات محبة للرطوبة';

  @override
  String get typeStandard => 'نباتات منزلية عامة';

  @override
  String get potVolumeLabel => 'قطر حوض الزراعة';

  @override
  String get recipeTitle => 'مكونات الخلطة المقترحة';

  @override
  String get peatRatio => 'بيتموس / كوكوبيت (للاحتفاظ بالرطوبة)';

  @override
  String get perliteRatio => 'بيرلايت (لتصريف المياه وتهوية الجذور)';

  @override
  String get barkRatio => 'لحاء خشب/أوركيد (فجوات هوائية ضد العفن)';

  @override
  String get compostRatio => 'سماد عضوي خفيف (تغذية متوازنة)';

  @override
  String get soilTipsTitle => 'إرشادات الزراعة وتغيير الأصيص';

  @override
  String get lightGuide => 'دليل ومحاكي شدة الإضاءة';

  @override
  String get lightGuideDesc =>
      'حدد اتجاه النافذة والمسافة لمعرفة مستوى الإضاءة والنباتات المناسبة';

  @override
  String get windowDirection => 'اتجاه النافذة';

  @override
  String get dirNorth => 'شمالية (إضاءة هادئة غير مباشرة)';

  @override
  String get dirSouth => 'جنوبية (إضاءة ساطعة قوية طوال اليوم)';

  @override
  String get dirEast => 'شرقية (شمس صباحية لطيفة)';

  @override
  String get dirWest => 'غربية (شمس مسائية دافئة وساطعة)';

  @override
  String get distanceFromWindow => 'المسافة من النافذة';

  @override
  String get distOnSill => 'على حافة النافذة مباشرة (0 متر)';

  @override
  String get dist1Meter => 'مسافة 1 متر عن النافذة';

  @override
  String get dist2Meters => 'مسافة 2 متر عن النافذة';

  @override
  String get dist3Meters => 'أكثر من 3 أمتار (عمق الغرفة)';

  @override
  String get curtainFilter => 'وجود ستائر خفيفة مهدئة للضوء';

  @override
  String get estimatedLux => 'الشدة التقديرية للإضاءة:';

  @override
  String get recommendedPlantsForSpot => 'نباتات تزدهر في هذا الموقع:';

  @override
  String get careCalendar => 'التقويم الموسمي للعناية';

  @override
  String get careCalendarDesc =>
      'دليل موسمي وشهري للتسميد، التقليم، وتغيير الأحواض';

  @override
  String get springSeasonTitle => 'موسم الربيع (مرحلة الانطلاق والنمو)';

  @override
  String get summerSeasonTitle => 'موسم الصيف (الري المكثف والحماية)';

  @override
  String get autumnSeasonTitle => 'موسم الخريف (التهيئة والاستقرار)';

  @override
  String get winterSeasonTitle => 'موسم الشتاء (فترة السكون والراحة)';

  @override
  String get exportReport => 'تصدير تقرير الحديقة';

  @override
  String get reportTitle => 'تقرير حديقتي - نبتي';

  @override
  String get reportSummary => 'ملخص الحديقة ومواعيد الري القادمة';

  @override
  String get copyReport => 'نسخ التقرير للحافظة';

  @override
  String get reportCopied => 'تم نسخ التقرير بنجاح إلى الحافظة';

  @override
  String get home => 'الرئيسية';

  @override
  String get homeWelcome => 'مرحباً بك في نبتي';

  @override
  String get homeWelcomeSubtitle =>
      'دليلك الذكي واليومي لرعاية نباتاتك المنزلية';

  @override
  String get plantOfTheDay => 'نبتة اليوم';

  @override
  String get plantOfTheDaySubtitle => 'نبتة مميزة وإرشادات العناية الذهبية بها';

  @override
  String get viewPlantDetails => 'عرض التفاصيل الكاملة';

  @override
  String get gardenStatusCardTitle => 'متابعة ري الحديقة';

  @override
  String get plantsNeedingWaterToday => 'نباتات بحاجة للري اليوم';

  @override
  String get allPlantsWatered => 'جميع نباتاتك مروية وبصحة ممتازة!';

  @override
  String get quickToolsTitle => 'أدوات العناية السريعة';

  @override
  String get dailyTipTitle => 'نصيحة اليوم البستانية';

  @override
  String get dailyTipText =>
      'افحص جفاف أعلى 2-3 سم من التربة بإصبعك قبل الري لتفادي تعفن الجذور.';

  @override
  String get beginnerFriendlyTitle => 'نباتات موصى بها للمبتدئين';

  @override
  String get waterAllDue => 'تسجيل ري المستحق';

  @override
  String get allDueWateredSuccess =>
      'تم تسجيل ري جميع النباتات المستحقة بنجاح!';

  @override
  String get addCustomPlant => 'إضافة نبتة خاصة';

  @override
  String get customPlantName => 'اسم النبتة';

  @override
  String get customPlantNameHint => 'مثال: مونستيرا الصالة، صبار المكتب...';

  @override
  String get wateringDaysLabel => 'دورة الري بالأيام';

  @override
  String everyDays(int days) {
    return 'كل $days أيام';
  }

  @override
  String get customPlantAddedSuccess => 'تمت إضافة النبتة إلى حديقتك بنجاح!';

  @override
  String get selectPlantIcon => 'اختر أيقونة النبتة';

  @override
  String get selectLightRequirement => 'مستوى الإضاءة المطلوب';

  @override
  String get lightLow => 'منخفضة (ظل)';

  @override
  String get lightMedium => 'متوسطة غير مباشرة';

  @override
  String get lightBright => 'ساطعة';

  @override
  String get saveCustomPlant => 'حفظ النبتة في حديقتي';
}
