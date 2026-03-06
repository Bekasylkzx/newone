import '../../models/user_settings.dart';

abstract class UserSettingsRepository {
  Future<UserSettings> loadSettings();

  Future<void> saveSettings(UserSettings settings);
}

