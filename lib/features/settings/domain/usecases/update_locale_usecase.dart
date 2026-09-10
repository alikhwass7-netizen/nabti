import 'package:flutter/material.dart';
import '../../../../core/utils/result.dart';
import '../repositories/settings_repository.dart';

class UpdateLocaleUseCase {
  final SettingsRepository repository;

  const UpdateLocaleUseCase(this.repository);

  Future<Result<void>> call(Locale locale) {
    return repository.updateLocale(locale);
  }
}
