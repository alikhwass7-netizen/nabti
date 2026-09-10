import 'package:flutter/material.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/app_settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  const SettingsRepositoryImpl({required this.localDataSource});

  @override
  Future<Result<AppSettingsEntity>> getSettings() async {
    try {
      final settings = await localDataSource.getSettings();
      return Success(settings);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> updateLocale(Locale locale) async {
    try {
      await localDataSource.updateLocale(locale);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> updateThemeMode(ThemeMode themeMode) async {
    try {
      await localDataSource.updateThemeMode(themeMode);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }
}
