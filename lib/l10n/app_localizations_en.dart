// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nabti | نبتي';

  @override
  String get catalog => 'Plant Catalog';

  @override
  String get myGarden => 'My Garden';

  @override
  String get settings => 'Settings';

  @override
  String get searchPlaceholder =>
      'Search by Arabic, English or scientific name...';

  @override
  String get allCategories => 'All';

  @override
  String get catLowLight => 'Low Light';

  @override
  String get catBeginners => 'For Beginners';

  @override
  String get catPetFriendly => 'Pet Friendly';

  @override
  String get catSucculents => 'Succulents & Cacti';

  @override
  String get catAirPurifying => 'Air Purifying';

  @override
  String get emptyCatalogTitle => 'No Plants Found';

  @override
  String get emptyCatalogDesc =>
      'Try searching with different keywords or changing the filter category';

  @override
  String get wateringSchedule => 'Watering Schedule';

  @override
  String everyNDays(int days) {
    return 'Every $days days';
  }

  @override
  String get lightRequirement => 'Light Requirement';

  @override
  String get soilAndHumidity => 'Soil & Humidity';

  @override
  String get proTip => 'Pro Tip';

  @override
  String get petFriendly => 'Pet Friendly';

  @override
  String get toxicToPets => 'Toxic to Pets';

  @override
  String get addToGarden => 'Add to My Garden';

  @override
  String get removeFromGarden => 'Remove from My Garden';

  @override
  String get inYourGarden => 'In Your Garden';

  @override
  String get plantAddedSuccess => 'Plant added to your garden successfully 🌱';

  @override
  String get plantRemovedSuccess => 'Plant removed from your garden';

  @override
  String get emptyGardenTitle => 'Your Garden is Empty';

  @override
  String get emptyGardenDesc =>
      'Explore the catalog and add your indoor plants to easily track and care for them';

  @override
  String get exploreCatalog => 'Explore Catalog';

  @override
  String get needsWaterToday => 'Needs water today 💧';

  @override
  String get wateredRecently => 'Watered recently ✨';

  @override
  String get overdueWatering => 'Watering overdue! ⚠️';

  @override
  String get waterNow => 'Watered Now';

  @override
  String lastWatered(String date) {
    return 'Last watered: $date';
  }

  @override
  String nextWatering(String date) {
    return 'Next watering: $date';
  }

  @override
  String daysLeft(int days) {
    return '$days days left';
  }

  @override
  String get oneDayLeft => '1 day left';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysAgo(int days) {
    return '$days days ago';
  }

  @override
  String wateringRecorded(String name) {
    return 'Watering recorded for $name! 💧';
  }

  @override
  String get appearance => 'Appearance & Theme';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get language => 'App Language';

  @override
  String get arabic => 'Arabic (العربية)';

  @override
  String get english => 'English (الإنجليزية)';

  @override
  String get offlineStorage => 'High-Speed Offline Storage';

  @override
  String get offlineStorageDesc =>
      'Your plants and records are securely stored locally via Hive CE without internet or tracking.';

  @override
  String get aboutApp => 'About Nabti';

  @override
  String get appVersion => 'Version 1.0.0 (Production Store Ready)';

  @override
  String get privacyPolicy => 'Privacy & Security Policy';

  @override
  String get privacyDesc =>
      'Nabti fully respects your privacy; the app requires zero sensitive permissions and works 100% offline.';

  @override
  String get zeroPermissionsBadge => 'Zero Sensitive Permissions';

  @override
  String get retry => 'Retry';

  @override
  String get generalError => 'An unexpected error occurred';

  @override
  String get scientificNameLabel => 'Scientific Name';

  @override
  String get careTools => 'Smart Tools';

  @override
  String get plantDoctor => 'Plant Doctor';

  @override
  String get plantDoctorDesc =>
      'Instant diagnosis of plant symptoms with step-by-step care remedies';

  @override
  String get plantQuiz => 'Ideal Plant Finder';

  @override
  String get plantQuizDesc =>
      'Interactive quiz to discover the best plants for your home and lifestyle';

  @override
  String get waterCalculator => 'Seasonal Water Calculator';

  @override
  String get waterCalculatorDesc =>
      'Precise watering schedule adjusted by season and pot size';

  @override
  String get symptomsTitle => 'Common Symptoms';

  @override
  String get diagnosisResult => 'Diagnosis & Action Plan';

  @override
  String get possibleCauses => 'Possible Causes';

  @override
  String get howToTreat => 'Quick Treatment Steps';

  @override
  String get prevention => 'Prevention Tips';

  @override
  String get searchSymptoms => 'Search any symptom on your plant...';

  @override
  String get allParts => 'All';

  @override
  String get leavesPart => 'Leaves';

  @override
  String get stemsPart => 'Stems';

  @override
  String get rootsSoilPart => 'Roots & Soil';

  @override
  String get quizTitle => 'Find Your Ideal Plant';

  @override
  String get quizSubtitle =>
      'Answer 3 quick questions to get matched with perfect indoor plants';

  @override
  String get nextQuestion => 'Next Question';

  @override
  String get viewResults => 'View Matches';

  @override
  String get matchedPlants => 'Your Matched Plants';

  @override
  String get retakeQuiz => 'Retake Quiz';

  @override
  String get calcPotSize => 'Pot Size';

  @override
  String get calcPotSmall => 'Small (< 15 cm)';

  @override
  String get calcPotMedium => 'Medium (15-25 cm)';

  @override
  String get calcPotLarge => 'Large (> 25 cm)';

  @override
  String get calcSeason => 'Current Season';

  @override
  String get calcSummer => 'Summer (Hot & Dry)';

  @override
  String get calcWinter => 'Winter (Cool & Dormant)';

  @override
  String get calcSpring => 'Spring (Active Growth)';

  @override
  String get calcAutumn => 'Autumn (Moderate)';

  @override
  String get calcEstimatedInterval => 'Recommended Watering Interval:';

  @override
  String calcSummaryWater(int days) {
    return 'This plant needs watering every $days days under these conditions';
  }

  @override
  String get plantNotes => 'Care & Growth Log';

  @override
  String get addNotePlaceholder =>
      'Log a milestone (e.g. repotted, fertilized, new leaf emerged)...';

  @override
  String get saveNote => 'Save Note';

  @override
  String get noteSaved => 'Note saved successfully';

  @override
  String get deleteNote => 'Delete';

  @override
  String get noNotesYet => 'No notes recorded for this plant yet';
}
