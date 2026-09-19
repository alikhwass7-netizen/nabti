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

  @override
  String get plantComparison => 'Plant Comparison';

  @override
  String get plantComparisonDesc =>
      'Compare two plants side-by-side in a detailed chart';

  @override
  String get selectPlantA => 'First Plant (A)';

  @override
  String get selectPlantB => 'Second Plant (B)';

  @override
  String get waterIntervalRow => 'Watering Cycle';

  @override
  String get lightLevelRow => 'Light Requirement';

  @override
  String get petSafeRow => 'Pet & Child Safe';

  @override
  String get difficultyRow => 'Care Difficulty';

  @override
  String get humidityRow => 'Humidity Needed';

  @override
  String get daysUnit => 'days';

  @override
  String get verdictTitle => 'Smart Comparison Verdict';

  @override
  String get soilMix => 'Soil Mix Calculator';

  @override
  String get soilMixDesc =>
      'Calculate optimal ratios of peat, perlite, and bark by plant type';

  @override
  String get plantTypeLabel => 'Plant Category';

  @override
  String get typeAroids => 'Tropical Aroids (Monstera, Philodendron)';

  @override
  String get typeSucculents => 'Succulents & Cacti';

  @override
  String get typeFerns => 'Ferns & High-Moisture Foliage';

  @override
  String get typeStandard => 'Standard Houseplants';

  @override
  String get potVolumeLabel => 'Pot Diameter';

  @override
  String get recipeTitle => 'Recommended Recipe Breakdown';

  @override
  String get peatRatio => 'Peat Moss / Coco Coir (Moisture retention)';

  @override
  String get perliteRatio => 'Perlite (Drainage & Aeration)';

  @override
  String get barkRatio => 'Orchid Bark (Anti-rot aeration pockets)';

  @override
  String get compostRatio => 'Worm Castings / Compost (Balanced nutrition)';

  @override
  String get soilTipsTitle => 'Repotting & Soil Care Tips';

  @override
  String get lightGuide => 'Light & Lux Estimator';

  @override
  String get lightGuideDesc =>
      'Simulate lux and lighting conditions by window direction & distance';

  @override
  String get windowDirection => 'Window Direction';

  @override
  String get dirNorth => 'North (Gentle, indirect ambient light)';

  @override
  String get dirSouth => 'South (Intense bright light all day)';

  @override
  String get dirEast => 'East (Mild, pleasant morning sun)';

  @override
  String get dirWest => 'West (Warm, intense afternoon sun)';

  @override
  String get distanceFromWindow => 'Distance from Window';

  @override
  String get distOnSill => 'Directly on Window Sill (0m)';

  @override
  String get dist1Meter => '1 Meter away from window';

  @override
  String get dist2Meters => '2 Meters away from window';

  @override
  String get dist3Meters => '3+ Meters away (Room interior)';

  @override
  String get curtainFilter => 'Sheer curtains filtering direct rays';

  @override
  String get estimatedLux => 'Estimated Light Intensity:';

  @override
  String get recommendedPlantsForSpot => 'Plants that thrive in this spot:';

  @override
  String get careCalendar => 'Seasonal Care Calendar';

  @override
  String get careCalendarDesc =>
      'Seasonal guide for fertilizing, repotting, and dormancy care';

  @override
  String get springSeasonTitle => 'Spring (Growth Kickoff & Repotting)';

  @override
  String get summerSeasonTitle => 'Summer (Hydration & Heat Protection)';

  @override
  String get autumnSeasonTitle => 'Autumn (Transition & Pre-Dormancy)';

  @override
  String get winterSeasonTitle => 'Winter (Rest & Dormancy)';

  @override
  String get exportReport => 'Export Garden Report';

  @override
  String get reportTitle => 'My Garden Report - Nabti';

  @override
  String get reportSummary => 'Garden Summary & Upcoming Waterings';

  @override
  String get copyReport => 'Copy Report to Clipboard';

  @override
  String get reportCopied => 'Garden report copied to clipboard successfully!';

  @override
  String get home => 'Home';

  @override
  String get homeWelcome => 'Welcome to Nabti';

  @override
  String get homeWelcomeSubtitle =>
      'Your daily companion for flourishing houseplants';

  @override
  String get plantOfTheDay => 'Plant of the Day';

  @override
  String get plantOfTheDaySubtitle => 'Featured species & golden care tips';

  @override
  String get viewPlantDetails => 'View Full Care Guide';

  @override
  String get gardenStatusCardTitle => 'Today\'s Garden Status';

  @override
  String get plantsNeedingWaterToday => 'Plants needing water today';

  @override
  String get allPlantsWatered => 'All your plants are hydrated & happy!';

  @override
  String get quickToolsTitle => 'Quick Care Tools';

  @override
  String get dailyTipTitle => 'Daily Plant Care Tip';

  @override
  String get dailyTipText =>
      'Always check the top 2-3 cm of soil with your finger before watering to prevent root rot.';

  @override
  String get beginnerFriendlyTitle => 'Best for Beginners';

  @override
  String get waterAllDue => 'Water Due Plants';

  @override
  String get allDueWateredSuccess =>
      'All due plants marked as watered successfully!';

  @override
  String get addCustomPlant => 'Add Custom Plant';

  @override
  String get customPlantName => 'Plant Name';

  @override
  String get customPlantNameHint =>
      'e.g., Living Room Monstera, Desk Pothos...';

  @override
  String get wateringDaysLabel => 'Watering Cycle (Days)';

  @override
  String everyDays(int days) {
    return 'Every $days days';
  }

  @override
  String get customPlantAddedSuccess => 'Custom plant added to your garden!';

  @override
  String get selectPlantIcon => 'Choose Plant Icon';

  @override
  String get selectLightRequirement => 'Light Requirement';

  @override
  String get lightLow => 'Low Light (Shade)';

  @override
  String get lightMedium => 'Medium Indirect Light';

  @override
  String get lightBright => 'Bright Light';

  @override
  String get saveCustomPlant => 'Save to My Garden';
}
