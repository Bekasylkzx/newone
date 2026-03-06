import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/task.dart';

class TaskLocalDataSource {
  static const _tasksKey = 'taskflow_tasks';

  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_tasksKey);
    if (stored == null) return [];

    return stored
        .map(
          (e) => Task.fromMap(
            json.decode(e) as Map<String, dynamic>,
          ),
        )
        .toList(growable: false);
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded =
        tasks.map((task) => json.encode(task.toMap())).toList();
    await prefs.setStringList(_tasksKey, encoded);
  }
}

