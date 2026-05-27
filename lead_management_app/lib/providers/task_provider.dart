import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/task_model.dart';

final taskProvider =
    NotifierProvider<TaskNotifier, List<TaskModel>>(
  TaskNotifier.new,
);

class TaskNotifier extends Notifier<List<TaskModel>> {
  @override
  List<TaskModel> build() => [];

  /// ADD TASK
  void addTask({
    required String leadId,
    required String title,
    required String assignedTo,
    required DateTime dueDate,
  }) {
    final task = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      leadId: leadId,
      title: title,
      assignedTo: assignedTo,
      dueDate: dueDate,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    state = [task, ...state];
  }

  /// COMPLETE TASK
  void completeTask(String taskId) {
    state = [
      for (final task in state)
        if (task.id == taskId)
          task.copyWith(isCompleted: true)
        else
          task,
    ];
  }

  /// TOTAL TASKS
  int totalTasks() => state.length;

  /// COMPLETED TASKS
  int completedTasks() {
    return state.where((task) => task.isCompleted).length;
  }

  /// PENDING TASKS
  int pendingTasks() {
    return state.where((task) => !task.isCompleted).length;
  }

  /// OVERDUE TASKS
  int overdueTasks() {
    final today = DateTime.now();
    return state
        .where((task) => !task.isCompleted && task.dueDate.isBefore(today))
        .length;
  }
}