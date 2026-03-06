import 'package:flutter/foundation.dart';

import '../domain/repositories/task_repository.dart';
import '../models/task.dart';

class TaskViewModel extends ChangeNotifier {
  final TaskRepository _repository;

  TaskViewModel({required TaskRepository repository})
      : _repository = repository;

  final List<Task> _tasks = [];
  String _searchQuery = '';

  bool _isInitialized = false;
  bool _isLoading = false;

  List<Task> get tasks {
    if (_searchQuery.isEmpty) {
      return List.unmodifiable(_tasks);
    }
    final query = _searchQuery.toLowerCase();
    return _tasks
        .where((task) => task.title.toLowerCase().contains(query))
        .toList(growable: false);
  }

  String get searchQuery => _searchQuery;

  bool get isInitialized => _isInitialized;

  bool get isLoading => _isLoading;

  int get completedCount =>
      _tasks.where((task) => task.isCompleted).length;

  int get pendingCount =>
      _tasks.where((task) => !task.isCompleted).length;

  Future<void> initialize() async {
    if (_isInitialized) return;
    _isLoading = true;
    notifyListeners();

    final loaded = await _repository.loadTasks();
    _tasks
      ..clear()
      ..addAll(loaded);

    _isInitialized = true;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _persist() async {
    await _repository.saveTasks(_tasks);
  }

  Task? getById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await _persist();
    notifyListeners();
  }

  Future<void> updateTask(Task updated) async {
    final index = _tasks.indexWhere((t) => t.id == updated.id);
    if (index == -1) return;
    _tasks[index] = updated;
    await _persist();
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
    await _persist();
    notifyListeners();
  }

  Future<void> toggleComplete(String id) async {
    final task = getById(id);
    if (task == null) return;
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    await updateTask(updated);
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}

