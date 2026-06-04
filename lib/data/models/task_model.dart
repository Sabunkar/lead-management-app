class TaskModel {

  final String id;

  final String leadId;

  final String title;

  /// USER ID

  final String assignedToId;

  /// USER NAME

  final String assignedTo;

  final DateTime dueDate;

  final bool isCompleted;

  final DateTime createdAt;

  const TaskModel({

    required this.id,

    required this.leadId,

    required this.title,

    required this.assignedToId,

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

      assignedToId:
          assignedToId,

      assignedTo:
          assignedTo,

      dueDate: dueDate,

      isCompleted:
          isCompleted ??
              this.isCompleted,

      createdAt:
          createdAt,
    );
  }
}