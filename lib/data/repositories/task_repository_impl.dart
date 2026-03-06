import '../../domain/repositories/task_repository.dart';
import '../../models/task.dart';
import '../datasources/task_local_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Task>> loadTasks() {
    return localDataSource.loadTasks();
  }

  @override
  Future<void> saveTasks(List<Task> tasks) {
    return localDataSource.saveTasks(tasks);
  }
}

