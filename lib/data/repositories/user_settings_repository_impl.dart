import '../../domain/repositories/user_settings_repository.dart';
import '../../models/user_settings.dart';
import '../datasources/user_settings_local_datasource.dart';

class UserSettingsRepositoryImpl implements UserSettingsRepository {
  final UserSettingsLocalDataSource localDataSource;

  UserSettingsRepositoryImpl({required this.localDataSource});

  @override
  Future<UserSettings> loadSettings() {
    return localDataSource.loadSettings();
  }

  @override
  Future<void> saveSettings(UserSettings settings) {
    return localDataSource.saveSettings(settings);
  }
}

