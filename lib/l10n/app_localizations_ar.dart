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
}
