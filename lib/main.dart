import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/datasources/task_local_datasource.dart';
import 'data/datasources/user_settings_local_datasource.dart';
import 'data/repositories/task_repository_impl.dart';
import 'data/repositories/user_settings_repository_impl.dart';
import 'domain/repositories/task_repository.dart';
import 'domain/repositories/user_settings_repository.dart';
import 'viewmodels/settings_view_model.dart';
import 'viewmodels/task_view_model.dart';
import 'views/main_shell_view.dart';
import 'views/welcome_view.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskRepository taskRepository = TaskRepositoryImpl(
      localDataSource: TaskLocalDataSource(),
    );
    final UserSettingsRepository settingsRepository =
        UserSettingsRepositoryImpl(
      localDataSource: UserSettingsLocalDataSource(),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              SettingsViewModel(repository: settingsRepository)
                ..initialize(),
        ),
        ChangeNotifierProvider(
          create: (_) => TaskViewModel(repository: taskRepository)
            ..initialize(),
        ),
      ],
      child: Consumer<SettingsViewModel>(
        builder: (context, settingsVm, _) {
          final isDark = settingsVm.isDarkMode;
          final hasSeenWelcome = settingsVm.hasSeenWelcome;

          final theme = ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness:
                  isDark ? Brightness.dark : Brightness.light,
            ),
            useMaterial3: true,
          );

          return MaterialApp(
            title: 'TaskFlow',
            debugShowCheckedModeBanner: false,
            theme: theme,
            home:
                hasSeenWelcome ? const MainShellView() : const WelcomeView(),
          );
        },
      ),
    );
  }
}

