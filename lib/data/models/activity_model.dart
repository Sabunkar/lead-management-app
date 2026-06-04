class ActivityModel {

  final String id;

  final String leadId;

  final String action;

  final String performedBy;

  final DateTime timestamp;

  ActivityModel({

    required this.id,

    required this.leadId,

    required this.action,

    required this.performedBy,

    required this.timestamp,
  });
}