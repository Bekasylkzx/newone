import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user_settings.dart';

class UserSettingsLocalDataSource {
  static const _settingsKey = 'taskflow_user_settings';

  Future<UserSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_settingsKey);
    if (raw == null || raw.isEmpty) {
      return const UserSettings.initial();
    }
    return UserSettings.fromJson(raw);
  }

  Future<void> saveSettings(UserSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, settings.toJson());
  }
}

