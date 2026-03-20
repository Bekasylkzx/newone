import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../models/category.dart';
import '../viewmodels/task_view_model.dart';
import 'task_form_view.dart';

class TaskDetailView extends StatelessWidget {
  final String taskId;

  const TaskDetailView({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskViewModel>(
      builder: (context, taskVm, _) {
        final task = taskVm.getById(taskId);
        if (task == null) {
          return const Scaffold(
            body: Center(
              child: Text('Task not found'),
            ),
          );
        }

        final theme = Theme.of(context);
        final matchedCategory = DefaultCategories.all
            .where((c) => c.name == task.category)
            .toList();
        final category = matchedCategory.isEmpty ? null : matchedCategory.first;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Task details'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          TaskFormView(existingTaskId: task.id),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final confirmed =
                      await _confirmDelete(context, task, taskVm);
                  if (confirmed && context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) =>
                            taskVm.toggleComplete(task.id),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          task.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      category != null
                          ? Icon(
                              IconData(
                                category.iconCodePoint,
                                fontFamily: 'MaterialIcons',
                              ),
                              size: 18,
                              color: Color(category.colorValue),
                            )
                          : const Icon(Icons.label_outline, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        task.category,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (task.dueDate != null) ...[
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _formatDate(task.dueDate!),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                  const Divider(),
                  const SizedBox(height: 12),
                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    task.description.isEmpty
                        ? 'No description'
                        : task.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.textTheme.bodyMedium?.color
                          ?.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<bool> _confirmDelete(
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
      return true;
    }
    return false;
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';
  }
}

