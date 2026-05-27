class TaskModel {

  final String id;

  final String leadId;

  final String title;

  final String assignedTo;

  final DateTime dueDate;

  final bool isCompleted;

  final DateTime createdAt;

  const TaskModel({

    required this.id,

    required this.leadId,

    required this.title,

    required this.assignedTo,

    required this.dueDate,

    required this.isCompleted,

    required this.createdAt,
  });

  TaskModel copyWith({

    bool? isCompleted,
  }) {

    return TaskModel(

      id: id,

      leadId: leadId,

      title: title,

      assignedTo: assignedTo,

      dueDate: dueDate,

      isCompleted:
          isCompleted ??
              this.isCompleted,

      createdAt: createdAt,
    );
  }
}