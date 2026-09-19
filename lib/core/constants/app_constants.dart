/// Application-wide constants for Nabti
abstract class AppConstants {
  static const String appName = 'نبتي | Nabti';
  static const String plantsJsonPath = 'assets/data/plants.json';

  // Hive Box Names (High Performance Storage)
  static const String gardenBoxName = 'nabti_garden_box';
  static const String settingsBoxName = 'nabti_settings_box';
  static const String customPlantsBoxName = 'nabti_custom_plants_box';

  // Settings Keys
  static const String keyLocale = 'pref_locale';
  static const String keyThemeMode = 'pref_theme_mode';

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration pageTransitionDuration = Duration(milliseconds: 400);

  // Spacing & Radii
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 24.0;
  static const double radiusExtraLarge = 32.0;

  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
}
