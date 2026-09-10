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
