import 'package:flutter/foundation.dart';

import '../domain/repositories/user_settings_repository.dart';
import '../models/user_settings.dart';

class SettingsViewModel extends ChangeNotifier {
  final UserSettingsRepository _repository;

  SettingsViewModel({required UserSettingsRepository repository})
      : _repository = repository;

  UserSettings _settings = const UserSettings.initial();
  bool _isInitialized = false;

  UserSettings get settings => _settings;

  bool get isDarkMode => _settings.isDarkMode;

  bool get hasSeenWelcome => _settings.hasSeenWelcome;

  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    if (_isInitialized) return;
    _settings = await _repository.loadSettings();
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> _persist() async {
    await _repository.saveSettings(_settings);
  }

  Future<void> toggleDarkMode() async {
    _settings = _settings.copyWith(isDarkMode: !_settings.isDarkMode);
    await _persist();
    notifyListeners();
  }

  Future<void> setHasSeenWelcome() async {
    if (_settings.hasSeenWelcome) return;
    _settings = _settings.copyWith(hasSeenWelcome: true);
    await _persist();
    notifyListeners();
  }
}

