import '../../../../core/utils/result.dart';
import '../entities/app_settings_entity.dart';
import '../repositories/settings_repository.dart';

class GetSettingsUseCase {
  final SettingsRepository repository;

  const GetSettingsUseCase(this.repository);

  Future<Result<AppSettingsEntity>> call() {
    return repository.getSettings();
  }
}
