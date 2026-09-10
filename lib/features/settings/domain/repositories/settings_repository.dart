import 'package:flutter/material.dart';
import '../../../../core/utils/result.dart';
import '../entities/app_settings_entity.dart';

abstract class SettingsRepository {
  Future<Result<AppSettingsEntity>> getSettings();
  Future<Result<void>> updateLocale(Locale locale);
  Future<Result<void>> updateThemeMode(ThemeMode themeMode);
}
