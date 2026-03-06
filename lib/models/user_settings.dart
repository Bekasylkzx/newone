import 'dart:convert';

class UserSettings {
  final bool isDarkMode;
  final bool hasSeenWelcome;

  const UserSettings({
    required this.isDarkMode,
    required this.hasSeenWelcome,
  });

  const UserSettings.initial()
      : isDarkMode = false,
        hasSeenWelcome = false;

  UserSettings copyWith({
    bool? isDarkMode,
    bool? hasSeenWelcome,
  }) {
    return UserSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      hasSeenWelcome: hasSeenWelcome ?? this.hasSeenWelcome,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isDarkMode': isDarkMode,
      'hasSeenWelcome': hasSeenWelcome,
    };
  }

  factory UserSettings.fromMap(Map<String, dynamic> map) {
    return UserSettings(
      isDarkMode: map['isDarkMode'] as bool? ?? false,
      hasSeenWelcome: map['hasSeenWelcome'] as bool? ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserSettings.fromJson(String source) =>
      UserSettings.fromMap(json.decode(source) as Map<String, dynamic>);
}

