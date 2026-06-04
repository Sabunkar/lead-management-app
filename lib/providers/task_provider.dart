import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/task_model.dart';

final taskProvider =
    NotifierProvider<
        TaskNotifier,
        List<TaskModel>>(
  TaskNotifier.new,
);

class TaskNotifier
    extends Notifier<
        List<TaskModel>> {

  @override
  List<TaskModel> build() {

    return [];
  }

  /// ADD TASK

  void addTask({

    required String leadId,

    required String title,

    required String assignedToId,

    required String assignedTo,

    required DateTime dueDate,
  }) {

    final task = TaskModel(

      id:
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),

      leadId:
          leadId,

      title:
          title,

      assignedToId:
          assignedToId,

      assignedTo:
          assignedTo,

      dueDate:
          dueDate,

      isCompleted:
          false,

      createdAt:
          DateTime.now(),
    );

    state = [

      task,

      ...state,
    ];
  }

  /// COMPLETE TASK

  void completeTask(
    String taskId,
  ) {

    state = [

      for (final task
          in state)

        if (task.id ==
            taskId)

          task.copyWith(
            isCompleted: true,
          )

        else

          task,
    ];
  }

  /// TOTAL TASKS

  int totalTasks() {

    return state.length;
  }

  /// COMPLETED TASKS

  int completedTasks() {

    return state.where((task) {

      return task.isCompleted;

    }).length;
  }

  /// PENDING TASKS

  int pendingTasks() {

    return state.where((task) {

      return !task.isCompleted;

    }).length;
  }

  /// OVERDUE TASKS

  int overdueTasks() {

    final today =
        DateTime.now();

    return state.where((task) {

      return !task.isCompleted &&
          task.dueDate
              .isBefore(today);

    }).length;
  }

  /// TASKS BY USER

  List<TaskModel>
      getTasksByUser(
    String userId,
  ) {

    return state.where((task) {

      return task.assignedToId ==
          userId;

    }).toList();
  }
}