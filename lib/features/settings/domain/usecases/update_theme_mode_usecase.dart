import 'package:flutter/material.dart';
import '../../../../core/utils/result.dart';
import '../repositories/settings_repository.dart';

class UpdateThemeModeUseCase {
  final SettingsRepository repository;

  const UpdateThemeModeUseCase(this.repository);

  Future<Result<void>> call(ThemeMode themeMode) {
    return repository.updateThemeMode(themeMode);
  }
}
