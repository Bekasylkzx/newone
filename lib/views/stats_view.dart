import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/task_view_model.dart';
import '../widgets/stats_card.dart';
import '../widgets/empty_state.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskViewModel>(
      builder: (context, taskVm, _) {
        if (!taskVm.isInitialized || taskVm.isLoading) {
          taskVm.initialize();
          return const Center(child: CircularProgressIndicator());
        }

        final total = taskVm.completedCount + taskVm.pendingCount;
        if (total == 0) {
          return const Scaffold(
            body: EmptyState(
              title: 'No statistics yet',
              message: 'Complete some tasks to see your progress.',
              icon: Icons.insights_outlined,
            ),
          );
        }

        final completed = taskVm.completedCount;
        final pending = taskVm.pendingCount;
        final completionRate =
            total == 0 ? 0 : (completed / total * 100).round();

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(top: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Statistics',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 8),
                StatsCard(
                  label: 'Completed tasks',
                  value: completed,
                  color: Colors.green,
                  icon: Icons.check_circle_outline,
                ),
                StatsCard(
                  label: 'Pending tasks',
                  value: pending,
                  color: Colors.orange,
                  icon: Icons.pending_actions_outlined,
                ),
                StatsCard(
                  label: 'Completion rate',
                  value: completionRate,
                  color: Colors.blue,
                  icon: Icons.insights_outlined,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

