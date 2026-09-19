import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/app_settings_entity.dart';

abstract class SettingsLocalDataSource {
  Future<AppSettingsEntity> getSettings();
  Future<void> updateLocale(Locale locale);
  Future<void> updateThemeMode(ThemeMode themeMode);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final Box<dynamic> settingsBox;

  SettingsLocalDataSourceImpl({required this.settingsBox});

  @override
  Future<AppSettingsEntity> getSettings() async {
    try {
      final deviceLang =
          WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      final defaultLang = deviceLang == 'en' ? 'en' : 'ar';
      final localeCode =
          settingsBox.get(AppConstants.keyLocale, defaultValue: defaultLang)
              as String;
      final themeModeStr =
          settingsBox.get(AppConstants.keyThemeMode, defaultValue: 'system')
              as String;

      final themeMode = switch (themeModeStr) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

      return AppSettingsEntity(
        locale: Locale(localeCode),
        themeMode: themeMode,
      );
    } catch (e) {
      throw CacheException(
        'Failed to read settings from Hive: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> updateLocale(Locale locale) async {
    try {
      await settingsBox.put(AppConstants.keyLocale, locale.languageCode);
    } catch (e) {
      throw CacheException('Failed to save locale to Hive: ${e.toString()}');
    }
  }

  @override
  Future<void> updateThemeMode(ThemeMode themeMode) async {
    try {
      final modeStr = switch (themeMode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };
      await settingsBox.put(AppConstants.keyThemeMode, modeStr);
    } catch (e) {
      throw CacheException(
        'Failed to save theme mode to Hive: ${e.toString()}',
      );
    }
  }
}
