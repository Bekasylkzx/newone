import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../viewmodels/task_view_model.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_card.dart';
import '../widgets/search_bar.dart';
import 'task_detail_view.dart';
import 'task_form_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskViewModel>(
      builder: (context, taskVm, _) {
        if (!taskVm.isInitialized || taskVm.isLoading) {
          taskVm.initialize();
          return const Center(child: CircularProgressIndicator());
        }

        final tasks = taskVm.tasks;

        return Scaffold(
          body: Column(
            children: [
              const SizedBox(height: 8),
              TaskSearchBar(
                value: taskVm.searchQuery,
                onChanged: taskVm.setSearchQuery,
              ),
              Expanded(
                child: tasks.isEmpty
                    ? const EmptyState(
                        title: 'No tasks yet',
                        message:
                            'Create your first task to start organizing your day.',
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return TaskCard(
                            task: task,
                            onTap: () =>
                                _openTaskDetail(context, task),
                            onToggleComplete: () =>
                                taskVm.toggleComplete(task.id),
                            onDelete: () =>
                                _confirmDelete(context, task, taskVm),
                          );
                        },
                      ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _openCreateTask(context),
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _openCreateTask(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const TaskFormView(),
      ),
    );
  }

  void _openTaskDetail(BuildContext context, Task task) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TaskDetailView(taskId: task.id),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    Task task,
    TaskViewModel taskVm,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task'),
        content: Text(
          'Are you sure you want to delete "${task.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (result == true) {
      await taskVm.deleteTask(task.id);
    }
  }
}

