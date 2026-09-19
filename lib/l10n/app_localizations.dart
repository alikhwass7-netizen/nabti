import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'نبتي | Nabti'**
  String get appTitle;

  /// No description provided for @catalog.
  ///
  /// In ar, this message translates to:
  /// **'دليل النباتات'**
  String get catalog;

  /// No description provided for @myGarden.
  ///
  /// In ar, this message translates to:
  /// **'حديقتي'**
  String get myGarden;

  /// No description provided for @settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// No description provided for @searchPlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم العربي، الإنجليزي أو العلمي...'**
  String get searchPlaceholder;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allCategories;

  /// No description provided for @catLowLight.
  ///
  /// In ar, this message translates to:
  /// **'قليل الإضاءة'**
  String get catLowLight;

  /// No description provided for @catBeginners.
  ///
  /// In ar, this message translates to:
  /// **'سهل للمبتدئين'**
  String get catBeginners;

  /// No description provided for @catPetFriendly.
  ///
  /// In ar, this message translates to:
  /// **'آمن للحيوانات'**
  String get catPetFriendly;

  /// No description provided for @catSucculents.
  ///
  /// In ar, this message translates to:
  /// **'عصاريات وصبار'**
  String get catSucculents;

  /// No description provided for @catAirPurifying.
  ///
  /// In ar, this message translates to:
  /// **'منقي للهواء'**
  String get catAirPurifying;

  /// No description provided for @emptyCatalogTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم نعثر على نتائج'**
  String get emptyCatalogTitle;

  /// No description provided for @emptyCatalogDesc.
  ///
  /// In ar, this message translates to:
  /// **'جرّب البحث بكلمات مختلفة أو تغيير تصنيف الفلتر'**
  String get emptyCatalogDesc;

  /// No description provided for @wateringSchedule.
  ///
  /// In ar, this message translates to:
  /// **'جدول الري'**
  String get wateringSchedule;

  /// No description provided for @everyNDays.
  ///
  /// In ar, this message translates to:
  /// **'كل {days} أيام'**
  String everyNDays(int days);

  /// No description provided for @lightRequirement.
  ///
  /// In ar, this message translates to:
  /// **'شدة الإضاءة'**
  String get lightRequirement;

  /// No description provided for @soilAndHumidity.
  ///
  /// In ar, this message translates to:
  /// **'التربة والرطوبة'**
  String get soilAndHumidity;

  /// No description provided for @proTip.
  ///
  /// In ar, this message translates to:
  /// **'نصيحة الخبير'**
  String get proTip;

  /// No description provided for @petFriendly.
  ///
  /// In ar, this message translates to:
  /// **'آمن للحيوانات الأليفة'**
  String get petFriendly;

  /// No description provided for @toxicToPets.
  ///
  /// In ar, this message translates to:
  /// **'سام للحيوانات الأليفة'**
  String get toxicToPets;

  /// No description provided for @addToGarden.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى نباتاتي'**
  String get addToGarden;

  /// No description provided for @removeFromGarden.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من نباتاتي'**
  String get removeFromGarden;

  /// No description provided for @inYourGarden.
  ///
  /// In ar, this message translates to:
  /// **'في حديقتك'**
  String get inYourGarden;

  /// No description provided for @plantAddedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة النبتة إلى حديقتك بنجاح 🌱'**
  String get plantAddedSuccess;

  /// No description provided for @plantRemovedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة النبتة من حديقتك'**
  String get plantRemovedSuccess;

  /// No description provided for @emptyGardenTitle.
  ///
  /// In ar, this message translates to:
  /// **'حديقتك فارغة حالياً'**
  String get emptyGardenTitle;

  /// No description provided for @emptyGardenDesc.
  ///
  /// In ar, this message translates to:
  /// **'استكشف الدليل وأضف نباتات منزلك لمتابعة ريها والاعتناء بها باحترافية'**
  String get emptyGardenDesc;

  /// No description provided for @exploreCatalog.
  ///
  /// In ar, this message translates to:
  /// **'استكشف دليل النباتات'**
  String get exploreCatalog;

  /// No description provided for @needsWaterToday.
  ///
  /// In ar, this message translates to:
  /// **'تحتاج للري اليوم 💧'**
  String get needsWaterToday;

  /// No description provided for @wateredRecently.
  ///
  /// In ar, this message translates to:
  /// **'رويت مؤخراً ✨'**
  String get wateredRecently;

  /// No description provided for @overdueWatering.
  ///
  /// In ar, this message translates to:
  /// **'متأخرة عن موعد الري! ⚠️'**
  String get overdueWatering;

  /// No description provided for @waterNow.
  ///
  /// In ar, this message translates to:
  /// **'تم الري الآن'**
  String get waterNow;

  /// No description provided for @lastWatered.
  ///
  /// In ar, this message translates to:
  /// **'آخر ري: {date}'**
  String lastWatered(String date);

  /// No description provided for @nextWatering.
  ///
  /// In ar, this message translates to:
  /// **'الري القادم: {date}'**
  String nextWatering(String date);

  /// No description provided for @daysLeft.
  ///
  /// In ar, this message translates to:
  /// **'متبقٍ {days} أيام'**
  String daysLeft(int days);

  /// No description provided for @oneDayLeft.
  ///
  /// In ar, this message translates to:
  /// **'متبقٍ يوم واحد'**
  String get oneDayLeft;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {days} أيام'**
  String daysAgo(int days);

  /// No description provided for @wateringRecorded.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل ري {name} بنجاح! 💧'**
  String wateringRecorded(String name);

  /// No description provided for @appearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر والسمة'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In ar, this message translates to:
  /// **'حسب نظام الجهاز'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ar, this message translates to:
  /// **'المظهر النهاري (فاتح)'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ar, this message translates to:
  /// **'المظهر الليلي (داكن)'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get language;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية (Arabic)'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية (English)'**
  String get english;

  /// No description provided for @offlineStorage.
  ///
  /// In ar, this message translates to:
  /// **'التخزين الداخلي فائق السرعة'**
  String get offlineStorage;

  /// No description provided for @offlineStorageDesc.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك ونباتاتك مخزنة محلياً بالكامل عبر Hive CE بدون اتصال بالإنترنت مع خصوصية تامة.'**
  String get offlineStorageDesc;

  /// No description provided for @aboutApp.
  ///
  /// In ar, this message translates to:
  /// **'عن نبتي'**
  String get aboutApp;

  /// No description provided for @appVersion.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار 1.0.0 (إنتاجي جاهز للمتاجر)'**
  String get appVersion;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية والأمان'**
  String get privacyPolicy;

  /// No description provided for @privacyDesc.
  ///
  /// In ar, this message translates to:
  /// **'نبتي يحترم خصوصيتك كلياً؛ التطبيق لا يطلب أي أذونات حساسة (Zero Sensitive Permissions) ويعمل أوفلاين 100%.'**
  String get privacyDesc;

  /// No description provided for @zeroPermissionsBadge.
  ///
  /// In ar, this message translates to:
  /// **'صفر أذونات حساسة (Zero Permissions)'**
  String get zeroPermissionsBadge;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @generalError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع'**
  String get generalError;

  /// No description provided for @scientificNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم العلمي'**
  String get scientificNameLabel;

  /// No description provided for @careTools.
  ///
  /// In ar, this message translates to:
  /// **'الأدوات الذكية'**
  String get careTools;

  /// No description provided for @plantDoctor.
  ///
  /// In ar, this message translates to:
  /// **'طبيب النباتات'**
  String get plantDoctor;

  /// No description provided for @plantDoctorDesc.
  ///
  /// In ar, this message translates to:
  /// **'تشخيص فوري للأعراض والأمراض مع خطة علاج خطوة بخطوة'**
  String get plantDoctorDesc;

  /// No description provided for @plantQuiz.
  ///
  /// In ar, this message translates to:
  /// **'مُطابق النبات المثالي'**
  String get plantQuiz;

  /// No description provided for @plantQuizDesc.
  ///
  /// In ar, this message translates to:
  /// **'استبيان تفاعلي ذكي لاكتشاف أفضل النباتات لبيئة منزلك'**
  String get plantQuizDesc;

  /// No description provided for @waterCalculator.
  ///
  /// In ar, this message translates to:
  /// **'حاسبة ري الفصول'**
  String get waterCalculator;

  /// No description provided for @waterCalculatorDesc.
  ///
  /// In ar, this message translates to:
  /// **'حساب دقيق لجدول الري حسب فصول السنة وحجم الأصيص'**
  String get waterCalculatorDesc;

  /// No description provided for @symptomsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأعراض الشائعة'**
  String get symptomsTitle;

  /// No description provided for @diagnosisResult.
  ///
  /// In ar, this message translates to:
  /// **'التشخيص والعلاج المقترح'**
  String get diagnosisResult;

  /// No description provided for @possibleCauses.
  ///
  /// In ar, this message translates to:
  /// **'الأسباب المحتملة'**
  String get possibleCauses;

  /// No description provided for @howToTreat.
  ///
  /// In ar, this message translates to:
  /// **'خطوات العلاج السريع'**
  String get howToTreat;

  /// No description provided for @prevention.
  ///
  /// In ar, this message translates to:
  /// **'نصائح الوقاية'**
  String get prevention;

  /// No description provided for @searchSymptoms.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن أي عرض يظهر على نبتتك...'**
  String get searchSymptoms;

  /// No description provided for @allParts.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allParts;

  /// No description provided for @leavesPart.
  ///
  /// In ar, this message translates to:
  /// **'الأوراق'**
  String get leavesPart;

  /// No description provided for @stemsPart.
  ///
  /// In ar, this message translates to:
  /// **'السيقان'**
  String get stemsPart;

  /// No description provided for @rootsSoilPart.
  ///
  /// In ar, this message translates to:
  /// **'الجذور والتربة'**
  String get rootsSoilPart;

  /// No description provided for @quizTitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف نبتتك المثالية'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أجب عن 3 أسئلة سريعة لنرشح لك أنسب النباتات لمنزلك'**
  String get quizSubtitle;

  /// No description provided for @nextQuestion.
  ///
  /// In ar, this message translates to:
  /// **'السؤال التالي'**
  String get nextQuestion;

  /// No description provided for @viewResults.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتائج المتطابقة'**
  String get viewResults;

  /// No description provided for @matchedPlants.
  ///
  /// In ar, this message translates to:
  /// **'النباتات المتوافقة معك تماماً'**
  String get matchedPlants;

  /// No description provided for @retakeQuiz.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الاختبار من جديد'**
  String get retakeQuiz;

  /// No description provided for @calcPotSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الأصيص (الوعاء)'**
  String get calcPotSize;

  /// No description provided for @calcPotSmall.
  ///
  /// In ar, this message translates to:
  /// **'صغير (أقل من 15 سم)'**
  String get calcPotSmall;

  /// No description provided for @calcPotMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسط (15-25 سم)'**
  String get calcPotMedium;

  /// No description provided for @calcPotLarge.
  ///
  /// In ar, this message translates to:
  /// **'كبير (أكثر من 25 سم)'**
  String get calcPotLarge;

  /// No description provided for @calcSeason.
  ///
  /// In ar, this message translates to:
  /// **'فصل السنة الحالي'**
  String get calcSeason;

  /// No description provided for @calcSummer.
  ///
  /// In ar, this message translates to:
  /// **'الصيف (حرارة وجفاف)'**
  String get calcSummer;

  /// No description provided for @calcWinter.
  ///
  /// In ar, this message translates to:
  /// **'الشتاء (برودة وسكون)'**
  String get calcWinter;

  /// No description provided for @calcSpring.
  ///
  /// In ar, this message translates to:
  /// **'الربيع (نمو نشط)'**
  String get calcSpring;

  /// No description provided for @calcAutumn.
  ///
  /// In ar, this message translates to:
  /// **'الخريف (اعتدال)'**
  String get calcAutumn;

  /// No description provided for @calcEstimatedInterval.
  ///
  /// In ar, this message translates to:
  /// **'الفاصل الزمني الموصى به للري:'**
  String get calcEstimatedInterval;

  /// No description provided for @calcSummaryWater.
  ///
  /// In ar, this message translates to:
  /// **'تحتاج النبتة للري كل {days} أيام في هذه الظروف'**
  String calcSummaryWater(int days);

  /// No description provided for @plantNotes.
  ///
  /// In ar, this message translates to:
  /// **'سجل الملاحظات والنمو'**
  String get plantNotes;

  /// No description provided for @addNotePlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'سجل ملاحظة جديدة (مثل: تسميد، ظهور ورقة جديدة، نقل أصيص)...'**
  String get addNotePlaceholder;

  /// No description provided for @saveNote.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الملاحظة'**
  String get saveNote;

  /// No description provided for @noteSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الملاحظة بنجاح'**
  String get noteSaved;

  /// No description provided for @deleteNote.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get deleteNote;

  /// No description provided for @noNotesYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات مسجلة لهذه النبتة بعد'**
  String get noNotesYet;

  /// No description provided for @plantComparison.
  ///
  /// In ar, this message translates to:
  /// **'مقارنة النباتات'**
  String get plantComparison;

  /// No description provided for @plantComparisonDesc.
  ///
  /// In ar, this message translates to:
  /// **'قارن بين نبتتين جنباً إلى جنب في جدول مفصل'**
  String get plantComparisonDesc;

  /// No description provided for @selectPlantA.
  ///
  /// In ar, this message translates to:
  /// **'النبتة الأولى'**
  String get selectPlantA;

  /// No description provided for @selectPlantB.
  ///
  /// In ar, this message translates to:
  /// **'النبتة الثانية'**
  String get selectPlantB;

  /// No description provided for @waterIntervalRow.
  ///
  /// In ar, this message translates to:
  /// **'دورة الري'**
  String get waterIntervalRow;

  /// No description provided for @lightLevelRow.
  ///
  /// In ar, this message translates to:
  /// **'مستوى الإضاءة'**
  String get lightLevelRow;

  /// No description provided for @petSafeRow.
  ///
  /// In ar, this message translates to:
  /// **'أمان الحيوانات والأطفال'**
  String get petSafeRow;

  /// No description provided for @difficultyRow.
  ///
  /// In ar, this message translates to:
  /// **'سهولة العناية'**
  String get difficultyRow;

  /// No description provided for @humidityRow.
  ///
  /// In ar, this message translates to:
  /// **'الرطوبة المطلوبة'**
  String get humidityRow;

  /// No description provided for @daysUnit.
  ///
  /// In ar, this message translates to:
  /// **'أيام'**
  String get daysUnit;

  /// No description provided for @verdictTitle.
  ///
  /// In ar, this message translates to:
  /// **'خلاصة المقارنة الذكية'**
  String get verdictTitle;

  /// No description provided for @soilMix.
  ///
  /// In ar, this message translates to:
  /// **'حاسبة خلطات التربة'**
  String get soilMix;

  /// No description provided for @soilMixDesc.
  ///
  /// In ar, this message translates to:
  /// **'احسب النسب المثالية للبيتموس والبيرلايت واللحاء حسب نوع النبتة'**
  String get soilMixDesc;

  /// No description provided for @plantTypeLabel.
  ///
  /// In ar, this message translates to:
  /// **'نوع النبتة'**
  String get plantTypeLabel;

  /// No description provided for @typeAroids.
  ///
  /// In ar, this message translates to:
  /// **'نباتات مدارية (مونستيرا / فيلوديندرون)'**
  String get typeAroids;

  /// No description provided for @typeSucculents.
  ///
  /// In ar, this message translates to:
  /// **'صباريات وعُصاريات'**
  String get typeSucculents;

  /// No description provided for @typeFerns.
  ///
  /// In ar, this message translates to:
  /// **'سرخسيات ونباتات محبة للرطوبة'**
  String get typeFerns;

  /// No description provided for @typeStandard.
  ///
  /// In ar, this message translates to:
  /// **'نباتات منزلية عامة'**
  String get typeStandard;

  /// No description provided for @potVolumeLabel.
  ///
  /// In ar, this message translates to:
  /// **'قطر حوض الزراعة'**
  String get potVolumeLabel;

  /// No description provided for @recipeTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكونات الخلطة المقترحة'**
  String get recipeTitle;

  /// No description provided for @peatRatio.
  ///
  /// In ar, this message translates to:
  /// **'بيتموس / كوكوبيت (للاحتفاظ بالرطوبة)'**
  String get peatRatio;

  /// No description provided for @perliteRatio.
  ///
  /// In ar, this message translates to:
  /// **'بيرلايت (لتصريف المياه وتهوية الجذور)'**
  String get perliteRatio;

  /// No description provided for @barkRatio.
  ///
  /// In ar, this message translates to:
  /// **'لحاء خشب/أوركيد (فجوات هوائية ضد العفن)'**
  String get barkRatio;

  /// No description provided for @compostRatio.
  ///
  /// In ar, this message translates to:
  /// **'سماد عضوي خفيف (تغذية متوازنة)'**
  String get compostRatio;

  /// No description provided for @soilTipsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرشادات الزراعة وتغيير الأصيص'**
  String get soilTipsTitle;

  /// No description provided for @lightGuide.
  ///
  /// In ar, this message translates to:
  /// **'دليل ومحاكي شدة الإضاءة'**
  String get lightGuide;

  /// No description provided for @lightGuideDesc.
  ///
  /// In ar, this message translates to:
  /// **'حدد اتجاه النافذة والمسافة لمعرفة مستوى الإضاءة والنباتات المناسبة'**
  String get lightGuideDesc;

  /// No description provided for @windowDirection.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه النافذة'**
  String get windowDirection;

  /// No description provided for @dirNorth.
  ///
  /// In ar, this message translates to:
  /// **'شمالية (إضاءة هادئة غير مباشرة)'**
  String get dirNorth;

  /// No description provided for @dirSouth.
  ///
  /// In ar, this message translates to:
  /// **'جنوبية (إضاءة ساطعة قوية طوال اليوم)'**
  String get dirSouth;

  /// No description provided for @dirEast.
  ///
  /// In ar, this message translates to:
  /// **'شرقية (شمس صباحية لطيفة)'**
  String get dirEast;

  /// No description provided for @dirWest.
  ///
  /// In ar, this message translates to:
  /// **'غربية (شمس مسائية دافئة وساطعة)'**
  String get dirWest;

  /// No description provided for @distanceFromWindow.
  ///
  /// In ar, this message translates to:
  /// **'المسافة من النافذة'**
  String get distanceFromWindow;

  /// No description provided for @distOnSill.
  ///
  /// In ar, this message translates to:
  /// **'على حافة النافذة مباشرة (0 متر)'**
  String get distOnSill;

  /// No description provided for @dist1Meter.
  ///
  /// In ar, this message translates to:
  /// **'مسافة 1 متر عن النافذة'**
  String get dist1Meter;

  /// No description provided for @dist2Meters.
  ///
  /// In ar, this message translates to:
  /// **'مسافة 2 متر عن النافذة'**
  String get dist2Meters;

  /// No description provided for @dist3Meters.
  ///
  /// In ar, this message translates to:
  /// **'أكثر من 3 أمتار (عمق الغرفة)'**
  String get dist3Meters;

  /// No description provided for @curtainFilter.
  ///
  /// In ar, this message translates to:
  /// **'وجود ستائر خفيفة مهدئة للضوء'**
  String get curtainFilter;

  /// No description provided for @estimatedLux.
  ///
  /// In ar, this message translates to:
  /// **'الشدة التقديرية للإضاءة:'**
  String get estimatedLux;

  /// No description provided for @recommendedPlantsForSpot.
  ///
  /// In ar, this message translates to:
  /// **'نباتات تزدهر في هذا الموقع:'**
  String get recommendedPlantsForSpot;

  /// No description provided for @careCalendar.
  ///
  /// In ar, this message translates to:
  /// **'التقويم الموسمي للعناية'**
  String get careCalendar;

  /// No description provided for @careCalendarDesc.
  ///
  /// In ar, this message translates to:
  /// **'دليل موسمي وشهري للتسميد، التقليم، وتغيير الأحواض'**
  String get careCalendarDesc;

  /// No description provided for @springSeasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'موسم الربيع (مرحلة الانطلاق والنمو)'**
  String get springSeasonTitle;

  /// No description provided for @summerSeasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'موسم الصيف (الري المكثف والحماية)'**
  String get summerSeasonTitle;

  /// No description provided for @autumnSeasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'موسم الخريف (التهيئة والاستقرار)'**
  String get autumnSeasonTitle;

  /// No description provided for @winterSeasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'موسم الشتاء (فترة السكون والراحة)'**
  String get winterSeasonTitle;

  /// No description provided for @exportReport.
  ///
  /// In ar, this message translates to:
  /// **'تصدير تقرير الحديقة'**
  String get exportReport;

  /// No description provided for @reportTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقرير حديقتي - نبتي'**
  String get reportTitle;

  /// No description provided for @reportSummary.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الحديقة ومواعيد الري القادمة'**
  String get reportSummary;

  /// No description provided for @copyReport.
  ///
  /// In ar, this message translates to:
  /// **'نسخ التقرير للحافظة'**
  String get copyReport;

  /// No description provided for @reportCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ التقرير بنجاح إلى الحافظة'**
  String get reportCopied;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @homeWelcome.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في نبتي'**
  String get homeWelcome;

  /// No description provided for @homeWelcomeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'دليلك الذكي واليومي لرعاية نباتاتك المنزلية'**
  String get homeWelcomeSubtitle;

  /// No description provided for @plantOfTheDay.
  ///
  /// In ar, this message translates to:
  /// **'نبتة اليوم'**
  String get plantOfTheDay;

  /// No description provided for @plantOfTheDaySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نبتة مميزة وإرشادات العناية الذهبية بها'**
  String get plantOfTheDaySubtitle;

  /// No description provided for @viewPlantDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض التفاصيل الكاملة'**
  String get viewPlantDetails;

  /// No description provided for @gardenStatusCardTitle.
  ///
  /// In ar, this message translates to:
  /// **'متابعة ري الحديقة'**
  String get gardenStatusCardTitle;

  /// No description provided for @plantsNeedingWaterToday.
  ///
  /// In ar, this message translates to:
  /// **'نباتات بحاجة للري اليوم'**
  String get plantsNeedingWaterToday;

  /// No description provided for @allPlantsWatered.
  ///
  /// In ar, this message translates to:
  /// **'جميع نباتاتك مروية وبصحة ممتازة!'**
  String get allPlantsWatered;

  /// No description provided for @quickToolsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أدوات العناية السريعة'**
  String get quickToolsTitle;

  /// No description provided for @dailyTipTitle.
  ///
  /// In ar, this message translates to:
  /// **'نصيحة اليوم البستانية'**
  String get dailyTipTitle;

  /// No description provided for @dailyTipText.
  ///
  /// In ar, this message translates to:
  /// **'افحص جفاف أعلى 2-3 سم من التربة بإصبعك قبل الري لتفادي تعفن الجذور.'**
  String get dailyTipText;

  /// No description provided for @beginnerFriendlyTitle.
  ///
  /// In ar, this message translates to:
  /// **'نباتات موصى بها للمبتدئين'**
  String get beginnerFriendlyTitle;

  /// No description provided for @waterAllDue.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل ري المستحق'**
  String get waterAllDue;

  /// No description provided for @allDueWateredSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل ري جميع النباتات المستحقة بنجاح!'**
  String get allDueWateredSuccess;

  /// No description provided for @addCustomPlant.
  ///
  /// In ar, this message translates to:
  /// **'إضافة نبتة خاصة'**
  String get addCustomPlant;

  /// No description provided for @customPlantName.
  ///
  /// In ar, this message translates to:
  /// **'اسم النبتة'**
  String get customPlantName;

  /// No description provided for @customPlantNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: مونستيرا الصالة، صبار المكتب...'**
  String get customPlantNameHint;

  /// No description provided for @wateringDaysLabel.
  ///
  /// In ar, this message translates to:
  /// **'دورة الري بالأيام'**
  String get wateringDaysLabel;

  /// No description provided for @everyDays.
  ///
  /// In ar, this message translates to:
  /// **'كل {days} أيام'**
  String everyDays(int days);

  /// No description provided for @customPlantAddedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة النبتة إلى حديقتك بنجاح!'**
  String get customPlantAddedSuccess;

  /// No description provided for @selectPlantIcon.
  ///
  /// In ar, this message translates to:
  /// **'اختر أيقونة النبتة'**
  String get selectPlantIcon;

  /// No description provided for @selectLightRequirement.
  ///
  /// In ar, this message translates to:
  /// **'مستوى الإضاءة المطلوب'**
  String get selectLightRequirement;

  /// No description provided for @lightLow.
  ///
  /// In ar, this message translates to:
  /// **'منخفضة (ظل)'**
  String get lightLow;

  /// No description provided for @lightMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسطة غير مباشرة'**
  String get lightMedium;

  /// No description provided for @lightBright.
  ///
  /// In ar, this message translates to:
  /// **'ساطعة'**
  String get lightBright;

  /// No description provided for @saveCustomPlant.
  ///
  /// In ar, this message translates to:
  /// **'حفظ النبتة في حديقتي'**
  String get saveCustomPlant;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
